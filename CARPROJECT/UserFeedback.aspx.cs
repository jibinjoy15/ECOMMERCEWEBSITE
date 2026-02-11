using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace CARPROJECT
{
    public partial class UserFeedback : System.Web.UI.Page
    {
        Conclass obj = new Conclass();
        protected void Page_Load(object sender, EventArgs e)
        
            {

            }

            protected void Button1_Click(object sender, EventArgs e)
            {
                string s = "insert into Feedback_table values(" + Session["id"] + ",'" + TextBox1.Text + "','NULL',CONVERT(date, GETDATE()),'Pending')";
                int i = obj.Fn_Nonquery(s);
                if (i == 1)
                {
                    Label1.Visible = true;
                    Label1.Text = "Succesfully Send!";
                }
            }
    }
}