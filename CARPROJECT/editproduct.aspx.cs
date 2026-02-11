using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;
using System.IO;

namespace CARPROJECT
{
    public partial class editproduct : System.Web.UI.Page
    {
        Conclass obj = new Conclass();
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                grid_bind();
            }
        }

        public void grid_bind()
        {
            string s = "select * from product_table";
            DataSet ds = obj.Fn_Dataset(s);
            GridView1.DataSource = ds;
            GridView1.DataBind();
        }
        protected void GridView1_RowUpdating(object sender, GridViewUpdateEventArgs e)
        {
            int i = e.RowIndex;
            int getid = Convert.ToInt32(GridView1.DataKeys[i].Value);

            TextBox txtname = (TextBox)GridView1.Rows[i].FindControl("TextBox1");
            TextBox txtprize = (TextBox)GridView1.Rows[i].FindControl("TextBox2");
            TextBox txtspec = (TextBox)GridView1.Rows[i].FindControl("TextBox3");
            FileUpload fileupld = (FileUpload)GridView1.Rows[i].FindControl("FileUpload1");

            string k = "";

            // SIMPLE CHECK
            if (fileupld.HasFile)
            {
                k = "~/images/" + fileupld.FileName;
                fileupld.SaveAs(Server.MapPath(k));
            }
            else
            {
                k = GridView1.DataKeys[i].Values["product_photo"].ToString();
            }

            DropDownList dropdwn = (DropDownList)GridView1.Rows[i].FindControl("DropDownList1");
            string m = dropdwn.SelectedItem.Text;

            DropDownList dropdwnsts = (DropDownList)GridView1.Rows[i].FindControl("DropDownList2");
            string n = dropdwnsts.SelectedItem.Text;

            string f = "update product_table set product_name='" + txtname.Text + "',product_prize=" + Convert.ToInt32(txtprize.Text) +
                       ",product_spec='" + txtspec.Text + "',product_photo='" + k +
                       "',stock_qty=" + Convert.ToInt32(m) + ",status='" + n + "' where product_id=" + getid;

            obj.Fn_Nonquery(f);

            GridView1.EditIndex = -1;
            grid_bind();
        }


        protected void GridView1_RowEditing(object sender, GridViewEditEventArgs e)
        {
            GridView1.EditIndex = e.NewEditIndex;
            grid_bind();
            GridViewRow row = GridView1.Rows[e.NewEditIndex];
            DropDownList dropdwn = (DropDownList)row.FindControl("DropDownList1");
            if (dropdwn != null)
            {
                for (int i = 0; i <= 100; i++)
                {
                    dropdwn.Items.Add(i.ToString());
                }
                string currentQty = ((DataRowView)row.DataItem)?["stock_qty"]?.ToString();
                if (currentQty != null && dropdwn.Items.FindByText(currentQty) != null)
                {
                    dropdwn.SelectedValue = currentQty;
                }
            }
        }

        protected void GridView1_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e)
        {
            GridView1.EditIndex = -1;
            grid_bind();
        }   
    }
}
    