using System;
using System.Collections.Generic;
using System.Linq;
using System.Net.Mail;//eth venm
using System.Text;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace CARPROJECT
{
    public partial class SendFeedback : System.Web.UI.Page
    {
        Conclass obj = new Conclass();
        protected void Page_Load(object sender, EventArgs e)
        {
            

            }

            protected void Button1_Click(object sender, EventArgs e)
            {//            from,                 fromgmail          ,app password       ,to,       togmail                ,subject,       body
                SendEmail2("Jibin", "jibinjoy1515@gmail.com", "ysbk frsw kjfk lbqg", "Jibin", "jibinjoy1515@gmail.com", TextBox1.Text, TextBox2.Text);
                string s = "update Feedback_table set reply_msg='" + TextBox2.Text + "',fb_status='Replied' where fb_id=" + Session["fid"] + "";
                int i = obj.Fn_Nonquery(s);
                if (i == 1)
                {
                    Label3.Visible = true;
                    Label3.Text = "successfully Send!";
                }
            }
            public static void SendEmail2(string yourName, string yourGmailUserName, string yourGmailPassword, string toName, string toEmail, string subject, string body)

            {
                string to = toEmail; //To address    
                string from = yourGmailUserName; //From address    
                MailMessage message = new MailMessage(from, to);

                message.Subject = subject;
                message.Body = body;
                message.BodyEncoding = Encoding.UTF8;
                message.IsBodyHtml = true;
                SmtpClient client = new SmtpClient("smtp.gmail.com", 587); //Gmail smtp    

                client.EnableSsl = true;
                client.UseDefaultCredentials = true;
                client.Credentials = new System.Net.NetworkCredential(yourGmailUserName, yourGmailPassword);
                try
                {
                    client.Send(message);
                }

                catch (Exception ex)
                {
                    throw new Exception("Email send failed:" + ex.Message, ex);
                }
            }

        }
    }
