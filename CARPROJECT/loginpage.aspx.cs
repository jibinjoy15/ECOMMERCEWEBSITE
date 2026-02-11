using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace CARPROJECT
{
    public partial class loginpage : System.Web.UI.Page
    {
        Conclass ob = new Conclass();
        protected void Page_Load(object sender, EventArgs e)
        {

        }
        protected void Button1_Click(object sender, EventArgs e)
        {
            string s = "select COUNT(Reg_id) from login_table where Email='" + TextBox1.Text + "' and Password='" + TextBox2.Text + "'";
            int c = Convert.ToInt32(ob.Fn_Scalar(s));
            if (c == 1)
            {
                string s1 = "select Reg_id from login_table where Email='" + TextBox1.Text + "' and Password='" + TextBox2.Text + "'";
                int id = Convert.ToInt32(ob.Fn_Scalar(s1));
                Session["id"] = id;

                string s2 = "select log_type from login_table where Reg_id=" + Session["id"] + "";
                string type = ob.Fn_Scalar(s2);
                if (type == "admin")
                {
                    Response.Redirect("Adminhome.aspx");
                }
                else if (type == "user")
                {
                    Response.Redirect("Userhome.aspx");
                }
            }
            else
            {
                Label3.Visible = true;
                Label3.Text = "Invalid Email or Password";
            }
        }
   protected void LinkButton1_Click(object sender, EventArgs e)
        {
            Response.Redirect("usertable.aspx");
        }

        protected void LinkButton2_Click(object sender, EventArgs e)
        {
            Response.Redirect("admintable.aspx");
        }
    }
}