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
    public partial class order : System.Web.UI.Page

    {
        Conclass obj = new Conclass();
        protected void Page_Load(object sender, EventArgs e)
        {

            if (!IsPostBack)
            {
                string p = "select * from product_table join cart_table ON product_table.Product_Id=Cart_Tab.product_id where cart_table.user_id=" + Session["uid"] + "";
                DataSet ds = obj.Fn_Dataset(p);
                DataList1.DataSource = ds;
                DataList1.DataBind();

                string pid = "select product_id from cart_table where user_id=" + Session["uid"] + " And status=" + 1 + "";
                SqlDataReader dr = obj.Fn_Reader(pid);
                List<int> lstpid = new List<int>();

                while (dr.Read())

                {
                    lstpid.Add(Convert.ToInt32(dr["product_id"]));

                }
                foreach (int i in lstpid)
                {
                    string d = "select * from cart_table where product_id=" + i + " And user_id=" + Session["uid"] + " And status=" + 1 + "";
                    SqlDataReader dr2 = obj.Fn_Reader(d);
                    int qua = 0, subtotal = 0;

                    while (dr2.Read())
                    {
                        qua = Convert.ToInt32(dr2["Quantity"]);


                        subtotal = Convert.ToInt32(dr2["Subtotal"]);

                    }
                    Session["subtotal"] = subtotal;
                    string inc = "insert into order_table Values(" + Session["uid"] + "," + i + "," + qua + "," + subtotal + ",'order','" + DateTime.Now.ToString("dd-MM-yyyy") + "')";
                    obj.Fn_Nonquery(inc);
                    string udt = "update cart_table set status=" + 0 + " where product_id=" + i + " And user_id=" + Session["uid"] + " ";
                    obj.Fn_Nonquery(udt);


                }
            }

        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            Panel1.Visible = true;

        }

        protected void Button2_Click(object sender, EventArgs e)
        {
            Panel2.Visible = true;
            string gt = "select SUM(Subtotal) from cart_table where user_id=" + Session["uid"] + " ";
            string grandtotal = obj.Fn_Scalar(gt);
            Session["gtotal"] = grandtotal;
            Label10.Text = grandtotal;
            string Date = DateTime.Now.ToString();
            Label9.Text = Date;
            string inc = "insert into bill_table values(" + Session["uid"] + "," + Convert.ToInt32(grandtotal) + ",'" + Date + "')";
            obj.Fn_Nonquery(inc);

            string accid = "select account_id,Bank_Name from account_tab where user_id='" + Session["uid"] + "'";
            DataSet ds = obj.Fn_Dataset(accid);
            DropDownList1.DataSource = ds.Tables[0];
            DropDownList1.DataTextField = "Bank_Name";
            DropDownList1.DataValueField = "account_id";
            DropDownList1.DataBind();


        }

        protected void Button3_Click(object sender, EventArgs e)
        {
            string inc = "insert into account_table values(" + Session["uid"] + ",'" + TextBox1.Text + "','" + TextBox2.Text + "'," + TextBox3.Text + ")";
            int ins = obj.Fn_Nonquery(inc);
            if (ins == 1)
            {
                Label12.Text = "inserted";
            }
            else
            {
                Label12.Text = "Failed";
            }





        }

     
        //protected void Button4_Click(object sender, EventArgs e)
        //{

        //    string selid = DropDownList1.SelectedItem.Value;
        //    int accid = Convert.ToInt32(selid);

        //    ServiceReference2.ServiceClient obj = new ServiceReference2.ServiceClient();
        //    int balance = obj.AccBalance(accid);

        //    if (balance > Convert.ToInt32(Session["gtotal"]))
        //    {
        //        int sub = obj.sub(Convert.ToInt32(Session["gtotal"]), accid);
        //        Label11.Text = "Payment Successfully " + " Balance : " + sub;
        //    }
        //    else
        //    {
        //        Label11.Text = "Insufficient Balance";
        //    }

        //}



    }
}
