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
    
    public partial class PaymentAdmin : System.Web.UI.Page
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
            string s = "select T1.user_name,T1.address,T2.order_qty,T2.subtotal,T2.order_status,T2.order_id," +
                "T3.product_name from user_table as T1 join order_table as T2 on T1.user_id=T2.user_id join product_table as T3 on T2.product_id=T3.product_id where order_status IN ('paid','delivered')";
            DataSet ds = obj.Fn_Dataset(s);

            if (ds.Tables[0].Rows.Count > 0)
            {
                //GridView1.Visible = true;
                GridView1.DataSource = ds;
                GridView1.DataBind();
            }
            else
            {
                //GridView1.Visible = true;
                Label1.Visible = true;
                Label1.Text = "No Payment Found!!";

            }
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
            int rowIndex = e.RowIndex;

            int orderId = Convert.ToInt32(GridView1.DataKeys[rowIndex].Value);

            // Get edited text value (varchar)
            string newStatus = e.NewValues["order_status"]?.ToString();

            if (string.IsNullOrWhiteSpace(newStatus))
            {
                Response.Write("Status cannot be empty.");
                return;
            }

            // UPDATE for VARCHAR (use quotes)
            string query = "UPDATE order_table SET order_status='" + newStatus + "' WHERE order_id=" + orderId;
            obj.Fn_Nonquery(query);

            GridView1.EditIndex = -1;
            Bind_Grid();
        }
    }
    }
