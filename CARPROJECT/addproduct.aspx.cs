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
    public partial class addproduct : System.Web.UI.Page
    {
        Conclass ob = new Conclass();
        protected void Page_Load(object sender, EventArgs e) { 
         if (!IsPostBack)
            {
                string k = "select category_id,category_name from category_table where category_status='Available'";
        DataSet ds = ob.Fn_Dataset(k);
        DropDownList1.DataSource = ds;
                DropDownList1.DataValueField = "category_id";
                DropDownList1.DataTextField = "category_name";
                DropDownList1.DataBind();
                for(int i=1; i <= 100; i++)
                {
                    DropDownList2.Items.Add(new ListItem(i.ToString(), i.ToString()));
                }

}
        }
        protected void Button1_Click(object sender, EventArgs e)
{
    string s = "~/image/" + FileUpload1.FileName;
    FileUpload1.SaveAs(MapPath(s));
    string f = "insert into product_table values(" + Convert.ToInt32(DropDownList1.SelectedItem.Value) + ",'" + TextBox1.Text + "'," + TextBox2.Text + ",'" + TextBox3.Text + "','" + s + "'," + Convert.ToInt32(DropDownList2.SelectedItem.Value) + ",'Available')";
            int i = ob.Fn_Nonquery(f);
    if (i == 1)
    {
        Label7.Visible = true;
        Label7.Text = "inserted";
    }
}
  }
}