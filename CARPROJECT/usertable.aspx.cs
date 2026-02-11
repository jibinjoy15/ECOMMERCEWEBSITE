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
    public partial class usertable : System.Web.UI.Page
    {
        Conclass ob = new Conclass();
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            string sel = "select max(reg_id) from login_table";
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
            string ins = "insert into user_table values(" + Reg_id + ",'" + TextBox1.Text + "'," + TextBox2.Text + ",'" + TextBox3.Text + "','active'," + TextBox4.Text + ")";
            int i = ob.Fn_Nonquery(ins);
            if (i == 1)
            {
                string str = "insert into login_table values(" + Reg_id + ",'" + TextBox5.Text + "','" + TextBox6.Text + "','user','active' )";
                int j = ob.Fn_Nonquery(str);
                if (i == 1 && j == 1)
                {
                    Label7.Text = "inserted";
                }
                else
                {
                    Label7.Text = "not inserted";
                }

            }
        }
    }
}