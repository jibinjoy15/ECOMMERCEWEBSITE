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
    public partial class editcategory : System.Web.UI.Page
    {
        Conclass ob = new Conclass();
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                Bind_Grid();
            }
        }

        public void Bind_Grid()
        {
            string sel = "select * from category_table";
            DataSet ds = ob.Fn_Dataset(sel);
            GridView1.DataSource = ds;
            GridView1.DataBind();
        }

        protected void GridView1_RowEditing(object sender, GridViewEditEventArgs e)
        {
            GridView1.EditIndex = e.NewEditIndex;
            Bind_Grid();
        }

        protected void GridView1_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e)
        {
            GridView1.EditIndex = -1;
            Bind_Grid();
        }

        protected void GridView1_RowUpdating(object sender, GridViewUpdateEventArgs e)
        {
            int i = e.RowIndex;
            int getid = Convert.ToInt32(GridView1.DataKeys[i].Value);
            GridViewRow row = GridView1.Rows[e.RowIndex];
        TextBox txtcat = (TextBox)GridView1.Rows[i].FindControl("TextBox1");
        TextBox txtdesc = (TextBox)GridView1.Rows[i].FindControl("TextBox2");
        DropDownList dropdwn = (DropDownList)GridView1.Rows[i].FindControl("DropDownList1");
        FileUpload fileupld = (FileUpload)GridView1.Rows[i].FindControl("FileUpload1");
        string k = "~/image/" + fileupld.FileName;
        fileupld.SaveAs(MapPath(k));
            string n = dropdwn.SelectedItem.Text;
        string f = "update category_table set category_name='" + txtcat.Text + "',description='" + txtdesc.Text + "',photo='" + k + "',category_status='" + n + "' where category_id=" + getid + "";
        int m = ob.Fn_Nonquery(f);
        GridView1.EditIndex = -1;
            Bind_Grid();
    }
}
    }

    