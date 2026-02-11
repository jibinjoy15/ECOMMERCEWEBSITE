using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;
namespace CARPROJECT
{
    public partial class View_cart : System.Web.UI.Page
    {
        Conclass ob = new Conclass();
        protected void Page_Load(object sender, EventArgs e)
            {

            Label lbl = (Label)Master.FindControl("lblCategories");
            if (lbl != null)
            {                                                             //code for  hiding catgories in navbar
                lbl.Visible = false;
            }

            if (!IsPostBack)
                {
                    Bind_Grid();
                }
            }

            public void Bind_Grid()
            {
                int user_id = Convert.ToInt32(Session["id"]);
            string s = "select T1.product_name,T1.product_prize,T1.product_photo," +
                       "T2.cart_id,T2.quantity,T2.subtotal " +
                       "from product_table T1 join cart_table T2 " +
                       "on T1.product_id=T2.product_id " +
                       "where T2.user_id=" + user_id;

            DataSet ds = ob.Fn_Dataset(s);
                GridView1.DataSource = ds;
                GridView1.DataBind();


            }


            protected void GridView1_RowEditing(object sender, GridViewEditEventArgs e)
            {
                GridView1.EditIndex = e.NewEditIndex;
                Bind_Grid();
            }

            protected void GridView1_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e)
            {
                GridView1.EditIndex = -1;
                Bind_Grid();
            }

        protected void GridView1_RowUpdating(object sender, GridViewUpdateEventArgs e)
        {
            int i = e.RowIndex;
            int cartId = Convert.ToInt32(GridView1.DataKeys[i].Value);
            TextBox txtqty = (TextBox)GridView1.Rows[i].Cells[3].Controls[0];
            int qty = Convert.ToInt32(txtqty.Text);

            // Get product_id from cart
            string pidQuery = "select product_id from cart_table where cart_id=" + cartId;
            int productId = Convert.ToInt32(ob.Fn_Scalar(pidQuery));

            // Get available stock
            string stockQuery = "select stock_qty from product_table where product_id=" + productId;
            int stock = Convert.ToInt32(ob.Fn_Scalar(stockQuery));

            // Validate stock
            if (qty > stock)
            {
                ScriptManager.RegisterStartupScript(this, GetType(), "alert",
                    "alert('Only " + stock + " cars available!');", true);
                GridView1.EditIndex = -1;
                Bind_Grid();
                return;
            }

            // Get price
            string priceQuery = "select product_prize from product_table where product_id=" + productId;
            int price = Convert.ToInt32(ob.Fn_Scalar(priceQuery));

            int total = qty * price;

            // Update cart
            string up = "update cart_table set quantity=" + qty + ", subtotal=" + total + " where cart_id=" + cartId;
            ob.Fn_Nonquery(up);

            GridView1.EditIndex = -1;
            Bind_Grid();
        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            // 1️⃣ CHECK CART EMPTY
            string checkCart = "select count(*) from cart_table where user_id=" + Session["id"] + " and status=1";
            int cartCount = Convert.ToInt32(ob.Fn_Scalar(checkCart));

            if (cartCount == 0)
            {
                ScriptManager.RegisterStartupScript(this, GetType(), "alert",
                    "alert('Your cart is empty! Add cars before confirming order.');", true);
                return;
            }

            // 2️⃣ GET CART PRODUCTS
            string s = "select product_id from cart_table where user_id=" + Session["id"] + " and status=1";
            SqlDataReader dr = ob.Fn_Reader(s);

            List<int> productList = new List<int>();
            while (dr.Read())
            {
                productList.Add(Convert.ToInt32(dr["product_id"]));
            }
            dr.Close();

            // 3️⃣ INSERT INTO ORDER TABLE & CLEAR CART
            foreach (int pid in productList)
            {
                string p = "select quantity, subtotal from cart_table where product_id=" + pid +
                           " and user_id=" + Session["id"] + " and status=1";

                SqlDataReader dr1 = ob.Fn_Reader(p);
                int qty = 0, subtotal = 0;

                while (dr1.Read())
                {
                    qty = Convert.ToInt32(dr1["quantity"]);
                    subtotal = Convert.ToInt32(dr1["subtotal"]);
                }
                dr1.Close();

                string insOrder =
                    "insert into order_table values(" + Session["id"] + "," + pid + "," +
                    qty + "," + subtotal + ",'ordered', CAST(GETDATE() AS date))";

                ob.Fn_Nonquery(insOrder);

                string clearCart =
                    "update cart_table set status=0 where product_id=" + pid +
                    " and user_id=" + Session["id"];

                ob.Fn_Nonquery(clearCart);
            }

            // 4️⃣ CALCULATE GRAND TOTAL FOR THIS CHECKOUT
            string gt =
                "select SUM(subtotal) from order_table where order_status='ordered' and user_id=" +
                Session["id"] + " and date=CAST(GETDATE() AS date)";

            string gtVal = ob.Fn_Scalar(gt);

            int grandTotal = 0;
            if (!string.IsNullOrEmpty(gtVal))
            {
                grandTotal = Convert.ToInt32(gtVal);
            }

            // 5️⃣ ALWAYS INSERT A NEW BILL (NO CHECK, NO REUSE)
            if (grandTotal > 0)
            {
                string insertBill =
                    "insert into bill_table values(" + Session["id"] + "," +
                    grandTotal + ", CAST(GETDATE() AS date))";

                ob.Fn_Nonquery(insertBill);
            }

            // 6️⃣ REDIRECT TO BILL PAGE
            Response.Redirect("Viewbill.aspx");
        }


        protected void GridView1_RowDeleting(object sender, GridViewDeleteEventArgs e)
        {
            int rowIndex = e.RowIndex;
            int cartId = Convert.ToInt32(GridView1.DataKeys[rowIndex].Value);

            // Get product_id and user_id from cart_table
            string q = "select product_id, user_id from cart_table where cart_id=" + cartId;
            SqlDataReader dr = ob.Fn_Reader(q);

            int productId = 0;
            int userId = 0;

            if (dr.Read())
            {
                productId = Convert.ToInt32(dr["product_id"]);
                userId = Convert.ToInt32(dr["user_id"]);
            }
            dr.Close();

            // Delete from order_table
            string delOrder = "delete from order_table where product_id=" + productId + " and user_id=" + userId;
            ob.Fn_Nonquery(delOrder);

            // OPTIONAL: delete bill only if no orders remain
            string chk = "select count(*) from order_table where user_id=" + userId;
            string cnt = ob.Fn_Scalar(chk);

            if (cnt == "0")
            {
                string delBill = "delete from bill_table where user_id=" + userId;
                ob.Fn_Nonquery(delBill);
            }

            // Delete from cart_table
            string delCart = "delete from cart_table where cart_id=" + cartId;
            ob.Fn_Nonquery(delCart);

            Bind_Grid();
        }

    }
}
