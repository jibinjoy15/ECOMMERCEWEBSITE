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
    public partial class ViewActiveUsers : System.Web.UI.Page
    {
        Conclass obj = new Conclass();
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                Bind_Grid();
            }
        }
        public void Bind_Grid()
        {
            string s = "SELECT * FROM user_table WHERE user_Status = 'active'";
            DataSet ds = obj.Fn_Dataset(s);

            if (ds.Tables[0].Rows.Count > 0)
            {
                GridView1.Visible = true;
                GridView1.DataSource = ds;
                GridView1.DataBind();
            }
            else
            {
                GridView1.Visible = false;
                Label1.Visible = true;
                Label1.Text = "No Active Users Found!!";
            }
        }

        //protected void GridView1_RowEditing(object sender, GridViewEditEventArgs e)
        //{
        //    GridView1.EditIndex = e.NewEditIndex;
        //    Bind_Grid();
        //}

        protected void GridView1_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e)
        {
            GridView1.EditIndex = -1;
            Bind_Grid();
        }

        protected void GridView1_RowUpdating(object sender, GridViewUpdateEventArgs e)
        {
            int i = e.RowIndex;
            int getid = Convert.ToInt32(GridView1.DataKeys[i].Value);
            TextBox txtusersts = (TextBox)GridView1.Rows[i].Cells[5].Controls[0];
            string newsts = txtusersts.Text;

            string s = "UPDATE user_table SET user_status='" + newsts +
                       "' WHERE user_id=" + getid;


            obj.Fn_Nonquery(s);
         
            GridView1.EditIndex = -1;
            Bind_Grid();
        }
    }
    }
