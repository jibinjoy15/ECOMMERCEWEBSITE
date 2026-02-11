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
    public partial class childviewallprod : System.Web.UI.Page
    {
        Conclass ob = new Conclass();
        protected void Page_Load(object sender, EventArgs e)
        {
            Label lbl = (Label)Master.FindControl("lblCategories");
            if (lbl != null)
            {
                lbl.Visible = false;
            }
            if (!IsPostBack)
            {
                datalistbind();

            }
        }
        public void datalistbind()
        {
            string s = "select * from product_table where status='Available' and category_id=" + Session["catid"] + "";
            DataSet ds = ob.Fn_Dataset(s);
            DataList1.DataSource = ds;
            DataList1.DataBind();
        }

        protected void ImageButton1_Command(object sender, CommandEventArgs e)
        {
            int id = Convert.ToInt32(e.CommandArgument);
            Session["proid"] = id;
            Response.Redirect("childviewoneprod.aspx");
        }


        protected void LinkButton1_Command(object sender, CommandEventArgs e)
        {
            int id = Convert.ToInt32(e.CommandArgument);
            Session["proid"] = id;
            Response.Redirect("childviewoneprod.aspx");
        }
    }
    }





 