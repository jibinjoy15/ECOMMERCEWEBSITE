using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace CARPROJECT
{
    public partial class mainmaster : System.Web.UI.Page
    {
        Conclass ob = new Conclass();
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void Button1_Click(object sender, EventArgs e)
        {


            string sel = "select max(reg_id) from login_table ";
            string maxregid = ob.Fn_Scalar(sel);
            int Reg_id = 0;
            if (maxregid == "")
            {
                Reg_id = 1;
            }
            else
            {
                int newregid = Convert.ToInt32(maxregid);
                Reg_id = newregid + 1;
            }
            string ins = "insert into admin_table values(" + Reg_id + ",'" + TextBox1.Text + "'," + TextBox2.Text + ",'" + TextBox3.Text + "')";
            int i = ob.Fn_Nonquery(ins);
            if (i == 1)
            {
                string str = "INSERT INTO login_table values(" + Reg_id + ", '" + TextBox4.Text + "', '" + TextBox5.Text + "', 'admin','active')";
                int j = ob.Fn_Nonquery(str);


               
                if (i == 1 && j == 1)
                {
                    Label6.Visible = true;
                    Label6.Text = "inserted";
                }
                else
                {
                    Label6.Text = "not inserted";
                }
            }
        }
    }
}