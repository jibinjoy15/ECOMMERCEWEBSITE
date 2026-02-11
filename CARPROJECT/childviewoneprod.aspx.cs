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
    public partial class childviewoneprod : System.Web.UI.Page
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
                string str = "SELECT * FROM product_table WHERE status='Available' and  product_id=" + Session["proid"] + "";
                SqlDataReader dr = ob.Fn_Reader(str);
                while (dr.Read())
                {
                    Image1.ImageUrl = dr["product_photo"].ToString();
                    Label1.Text = dr["product_name"].ToString();
                    Label2.Text = dr["product_spec"].ToString();
                    Label3.Text = dr["product_prize"].ToString();
                }
                string p = "select stock_qty from product_table where status='Available' and product_id= " + Session["proid"] + "";
                string cid = ob.Fn_Scalar(p);
                int id = Convert.ToInt32(cid);
                DropDownList1.Items.Insert(0, new ListItem("--Select--", "0"));
                for (int i = 1; i <= id; i++)
                {
                    DropDownList1.Items.Add(i.ToString());
                }

            }
        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            if (Session["quantity"] == null)
            {
                Label4.Visible = true;
                Label4.Text = "please select quantity";
                return;
            }
            string sel = "select product_prize from product_table where status='Available' and product_id='" + Session["proid"] + "'";
            string pr1 = ob.Fn_Scalar(sel);
            int pr = Convert.ToInt32(pr1);
            Session["price"] = pr;

            int sub_total = Convert.ToInt32(Session["price"]) * Convert.ToInt32(Session["quantity"]);
            string c = "insert into cart_table values('" + Session["id"] + "','" + Session["proid"] + "','" + Session["quantity"] + "'," + sub_total + ",1)";
            int i = ob.Fn_Nonquery(c);
            if (i == 1)
            {
                Label4.Visible = true;
                Label4.Text = "Sucessfully Added to Cart";
            }
            else
            {
                Label4.Text = "Failed to Add to Cart";
            }
        }

        protected void DropDownList1_SelectedIndexChanged(object sender, EventArgs e)
        {
            if (DropDownList1.SelectedValue != "0")
            {
                int total_qua = Convert.ToInt32(DropDownList1.SelectedValue);
                Session["quantity"] = total_qua;
            }
        }

        protected void Button2_Click(object sender, EventArgs e)
        {
            Response.Redirect("userhome.aspx");
        }

        protected void Button3_Click(object sender, EventArgs e)
        {
            Response.Redirect("view_cart.aspx");
        }

    }
    }
        
        
     
           
    
