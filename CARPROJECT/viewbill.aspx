<%@ Page Title="" Language="C#" MasterPageFile="~/usermaster.Master" AutoEventWireup="true" CodeBehind="viewbill.aspx.cs" Inherits="CARPROJECT.viewbill" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        body {
            font-family: "Segoe UI", sans-serif;
            background-color: #f4f9f4;
        }

        .bill-container {
            width: 80%;
            margin: 40px auto;
            background-color: #ffffff;
            padding: 30px 40px;
            border-radius: 12px;
            box-shadow: 0 6px 15px rgba(0, 0, 0, 0.1);
        }

        h2 {
            color: #155724;
            text-align: center;
            font-size: 30px;
            margin-bottom: 25px;
        }

        hr {
            width: 60%;
            margin: 0 auto 25px auto;
            border: 1px solid #c3e6cb;
        }

        table {
            width: 100%;
            border-collapse: collapse;
        }

        td {
            padding: 10px 8px;
            vertical-align: top;
        }

        .label-title {
            font-weight: 600;
            color: #155724;
            font-size: 16px;
        }

        .label-value {
            color: #333;
            font-size: 16px;
        }

        .grid-style {
            width: 100%;
            border: 1px solid #d6e9c6;
            border-radius: 8px;
            overflow: hidden;
            margin-top: 25px;
            background-color: #fff;
            box-shadow: 0 3px 10px rgba(0, 0, 0, 0.05);
        }

        .grid-style th {
            background-color: #28a745;
            color: white;
            text-align: left;
            padding: 12px;
            font-size: 15px;
        }

        .grid-style td {
            padding: 10px;
            border-bottom: 1px solid #eaf3ea;
        }

        .grid-style tr:hover {
            background-color: #e6f5e8;
            transition: 0.2s;
        }

        .checkout-btn {
            display: inline-block;
            background-color: #28a745;
            color: white;
            padding: 12px 28px;
            border-radius: 6px;
            text-decoration: none;
            font-size: 16px;
            margin-top: 25px;
            border: none;
            cursor: pointer;
            transition: all 0.2s ease;
        }

        .checkout-btn:hover {
            background-color: #218838;
            transform: scale(1.05);
        }

        .total-amount {
            text-align: right;
            color: #155724;
            font-weight: bold;
            font-size: 18px;
            margin-top: 15px;
        }

        .center {
            text-align: center;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="bill-container">
        <h2>🧾 Order Bill</h2>
        <hr />

        <table>
            <tr>
                <td class="label-title">Bill ID:</td>
                <td class="label-value"><asp:Label ID="Label5" runat="server" Text="-"></asp:Label></td>
                <td class="label-title">Date:</td>
                <td class="label-value"><asp:Label ID="Label7" runat="server" Text="-"></asp:Label></td>
            </tr>
            <tr>
                <td class="label-title">Address:</td>
                <td class="label-value" colspan="3"><asp:Label ID="Label3" runat="server" Text="-"></asp:Label></td>
            </tr>
        </table>

        <br />

        <asp:GridView ID="GridView1" runat="server" CssClass="grid-style" AutoGenerateColumns="True"></asp:GridView>

        <div class="total-amount">
            Grand Total: ₹<asp:Label ID="Label6" runat="server" Text="0"></asp:Label>
        </div>

        <div class="center">
            <asp:Button ID="Button1" runat="server" Text="Proceed to Payment" CssClass="checkout-btn" OnClick="Button1_Click" />
        </div>
    </div>
</asp:Content>
