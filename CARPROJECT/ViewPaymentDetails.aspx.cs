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
    public partial class ViewPaymentDetails : System.Web.UI.Page
    {
        Conclass ob = new Conclass();
        protected void Page_Load(object sender, EventArgs e)
        {
            MultiView1.SetActiveView(View1);
        }

        protected void LinkButton1_Click(object sender, EventArgs e)
        {
            MultiView1.SetActiveView(View1);
        }

        protected void LinkButton2_Click(object sender, EventArgs e)
        {
            MultiView1.SetActiveView(View2);
        }


        protected void Button1_Click(object sender, EventArgs e)
        {
            string ins = "insert into Account_table values('" + Session["id"] + "','" + TextBox1.Text + "','" + TextBox2.Text + "','" + TextBox3.Text + "','" + TextBox4.Text + "')";
            int ins1 = ob.Fn_Nonquery(ins);
            Label6.Visible = true;
            if (ins1 == 1)
            {
                Label6.Text = "successfully added";
            }
            else
            {
                Label6.Text = "Failed to add account. Please try again.";
            }
        }

        protected void TextBox3_TextChanged(object sender, EventArgs e)
        {
            string sel = "select count(acc_no) from account_table where acc_no='" + TextBox3.Text + "'";
            string prc = ob.Fn_Scalar(sel);
            int pr = Convert.ToInt32(prc);
            if (pr > 0)
            {
                Label6.Visible = true;
                Label7.Text = "Account already existing";
            }
        }

        protected void Button2_Click(object sender, EventArgs e)
        {
            string accCheck = "select count(*) from account_table where acc_no='" + TextBox5.Text + "'";
            int count = Convert.ToInt32(ob.Fn_Scalar(accCheck));

            if (count == 0)
            {
                ScriptManager.RegisterStartupScript(this, GetType(), "alert",
                    "alert('This account number does not exist');", true);
                return;
            }
            ServiceReference1.ServiceClient obj = new ServiceReference1.ServiceClient();
            string result = obj.PayBill(TextBox5.Text, Convert.ToInt32(Session["id"]));

            if (result == "payment Successfull")
            {
                int userId = Convert.ToInt32(Session["id"]);

                // 1. Get product_id and quantity from order_table
                string s = "select product_id, order_qty from order_table where user_id=" + userId + " and order_status='ordered'";
                SqlDataReader dr = ob.Fn_Reader(s);

                List<int> productList = new List<int>();
                List<int> qtyList = new List<int>();

                while (dr.Read())
                {
                    productList.Add(Convert.ToInt32(dr["product_id"]));
                    qtyList.Add(Convert.ToInt32(dr["order_qty"]));
                }
                dr.Close();

                // 2. Update order status and reduce stock
                for (int j = 0; j < productList.Count; j++)
                {
                    int pid = productList[j];
                    int qty = qtyList[j];

                    // Update order status
                    string upd = "update order_table set order_status='paid' where user_id=" + userId + " and product_id=" + pid + " and order_status='ordered'";
                    ob.Fn_Nonquery(upd);

                    // Reduce stock in product_table
                    string stockUpdate = "update product_table set stock_qty = stock_qty - " + qty + " where product_id=" + pid;
                    ob.Fn_Nonquery(stockUpdate);
                    //change status when stock becomes 0
                    string statusUpdate = "update product_table set status='Unavailable' where stock_qty=0 and product_id=" + pid;
                    ob.Fn_Nonquery(statusUpdate);

                }

                // 3. Clear cart
                string del = "delete from cart_table where user_id=" + userId;
                ob.Fn_Nonquery(del);

                Label9.Visible = true;
                Label9.Text = "Payment done successfully";
                Label9.ForeColor = System.Drawing.Color.Green;
            }
            else
            {
                Label9.Visible = true;
                Label9.Text = result;
                Label9.ForeColor = System.Drawing.Color.Red;
            }
        }


    }
}




    





