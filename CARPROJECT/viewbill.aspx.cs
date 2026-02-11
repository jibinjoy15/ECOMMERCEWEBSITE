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
    public partial class viewbill : System.Web.UI.Page
    {
        Conclass ob = new Conclass();
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadBillDetails();
                LoadGrid();
            }
        }

        void LoadBillDetails()
        {
            string q = @"
        SELECT TOP 1
            B.bill_id,
            B.date,
            U.address
        FROM bill_table B
        INNER JOIN user_table U 
            ON B.user_id = U.user_id
        WHERE B.user_id = " + Session["id"] + @"
        ORDER BY B.bill_id DESC";

            SqlDataReader dr = ob.Fn_Reader(q);
            if (dr.Read())
            {
                Label5.Text = dr["bill_id"].ToString();   // Bill ID
                Label7.Text = Convert.ToDateTime(dr["date"]).ToString("dd-MM-yyyy");
                Label3.Text = dr["address"].ToString();
            }
            dr.Close();
        }


        void LoadGrid()
        {
            string q = @"
                SELECT 
                    P.product_name AS [Item Name],
                    P.product_prize AS [Price],
                    O.quantity,
                    O.subtotal
                FROM cart_table O
                INNER JOIN product_table P 
                    ON O.product_id = P.Product_id
                WHERE O.user_id = " + Session["id"];

            DataSet ds = ob.Fn_Dataset(q);
            GridView1.DataSource = ds;
            GridView1.DataBind();

            int total = 0;
            foreach (DataRow row in ds.Tables[0].Rows)
            {
                total += Convert.ToInt32(row["subtotal"]);
            }

            Label6.Text = total.ToString();
        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            Response.Redirect("ViewPaymentDetails.aspx");
        }


    }
    }
