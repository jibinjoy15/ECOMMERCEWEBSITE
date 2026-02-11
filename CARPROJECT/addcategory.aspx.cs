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
    public partial class addcategory : System.Web.UI.Page
    {
        Conclass ob = new Conclass();
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void Button1_Click(object sender, EventArgs e)
        {
          
                string p = "~/image/" + FileUpload1.FileName;
                FileUpload1.SaveAs(MapPath(p));

                string ins = "insert into Category_table values('" + TextBox1.Text + "','" + TextBox2.Text + "','" + p + "','availbale')";
            int i = ob.Fn_Nonquery(ins); 
                if (i == 1)
                {
                    Label4.Text = "inserted";
                }
                else
                {
                    Label4.Text = "not";
                }

            }
        }
    }

    
