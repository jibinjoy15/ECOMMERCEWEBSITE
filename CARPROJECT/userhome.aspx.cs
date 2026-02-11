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
    public partial class userhome : System.Web.UI.Page
    {
        Conclass obj = new Conclass();
        protected void Page_Load(object sender, EventArgs e)
        {
           
            if (!IsPostBack)
            {
                datalist_bind();
            }
        }
            public void datalist_bind()
            {
                string s = "select * from category_table where category_status='Available'";
                DataSet ds = obj.Fn_Dataset(s);
                DataList1.DataSource = ds;
                DataList1.DataBind();
            }
        protected void ImageButton1_Command1(object sender, CommandEventArgs e)
        {
            int id = Convert.ToInt32(e.CommandArgument);
            Session["catid"] = id;
            Response.Redirect("childviewallprod.aspx");
        }

        protected void LinkButton1_Command(object sender, CommandEventArgs e)
        {
            int id = Convert.ToInt32(e.CommandArgument);
            Session["catid"] = id;
            Response.Redirect("childviewallprod.aspx");
        }

        protected void LinkButton2_Command(object sender, CommandEventArgs e)
        {

            int id = Convert.ToInt32(e.CommandArgument);
            Session["catid"] = id;
            Response.Redirect("childviewallprod.aspx");
        }

    }
    }




      
        
 