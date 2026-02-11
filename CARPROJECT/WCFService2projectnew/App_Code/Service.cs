using System;
using System.Collections.Generic;
using System.Linq;
using System.Runtime.Serialization;
using System.ServiceModel;
using System.ServiceModel.Web;
using System.Text;
using System.Data;
using System.Data.SqlClient;

// NOTE: You can use the "Rename" command on the "Refactor" menu to change the class name "Service" in code, svc and config file together.
public class Service : IService
{
	SqlConnection con = new SqlConnection(@"data source=LAPTOP-CM6CA5IE\SQLEXPRESS;initial catalog=ASPPROJECT;integrated security=true");
	public string PayBill(int accno, int userid)
	{
		string balQuery = "Select acc_balance from account_table where acc_no=" + accno + "";
		SqlCommand cmd1 = new SqlCommand(balQuery, con);
		con.Open();
		string balStr = cmd1.ExecuteScalar().ToString();
		con.Close();
		if (string.IsNullOrEmpty(balStr))
		{
			return "Account not found";
		}
		decimal balance = Convert.ToDecimal(balStr);

		string totalQuery = "Select MAX(grand_total) from bill_table where user_id=" + userid + "";
		SqlCommand cmd2 = new SqlCommand(totalQuery, con);
		con.Open();
		string totalStr = cmd2.ExecuteScalar().ToString();
		con.Close();
		decimal grandTotal = Convert.ToDecimal(totalStr);

		if (balance >= grandTotal)
		{
			string updateBal = "update account_table set acc_balance= acc_balance- " + grandTotal + " where acc_no=" + accno + "";
			SqlCommand cmd3 = new SqlCommand(updateBal, con);
			con.Open();
			cmd3.ExecuteNonQuery();
			con.Close();
			return "payment Successfull";
		}

		else
		{
			return "Insufficient balance";
		}
	}
	public string GetData(int value)
	{
		return string.Format("You entered: {0}", value);
	}

	public CompositeType GetDataUsingDataContract(CompositeType composite)
	{
		if (composite == null)
		{
			throw new ArgumentNullException("composite");
		}
		if (composite.BoolValue)
		{
			composite.StringValue += "Suffix";
		}
		return composite;
	}
}
