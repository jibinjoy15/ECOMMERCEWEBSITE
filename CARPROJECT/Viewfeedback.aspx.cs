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
    public partial class Viewfeedback : System.Web.UI.Page
    {
        Conclass obj = new Conclass();
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            { //
                string s = "select T1.fb_id,T1.fb_msg,T1.fb_status,T2.user_name from Feedback_table as T1 join User_table as T2 on T1.user_id=T2.user_id order by fb_status desc";
                DataSet ds = obj.Fn_Dataset(s);
                GridView1.DataSource = ds;
                GridView1.DataBind();
            }
        }

        protected void GridView1_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "Reply")
            {
                int index = Convert.ToInt32(e.CommandArgument);
                string fbId = GridView1.DataKeys[index].Value.ToString();
                Session["fid"] = fbId;
                Response.Redirect("SendFeedback.aspx");
            }
        }

        protected void GridView1_RowDataBound(object sender, GridViewRowEventArgs e)
        {
            if (e.Row.RowType == DataControlRowType.DataRow)
            {
                string fbStatus = DataBinder.Eval(e.Row.DataItem, "fb_status").ToString();
                Button replyButton = (Button)e.Row.FindControl("btnReply");

                if (fbStatus == "Replied")
                {
                    replyButton.Enabled = false;
                    replyButton.Text = "Replied";
                }
                else
                {
                    replyButton.Enabled = true;
                    replyButton.Text = "Reply";
                }
            }
        }
    }
}