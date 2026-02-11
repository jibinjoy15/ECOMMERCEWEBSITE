<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="PaymentAdmin.aspx.cs" Inherits="CARPROJECT.PaymentAdmin" %>


<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">

    <style>
        body {
            font-family: 'Segoe UI', sans-serif;
        }

        /* Page Container */
        .page-container {
            width: 90%;
            margin: 40px auto;
        }

        /* Title */
        .title {
            font-size: 24px;
            font-weight: bold;
            margin-bottom: 20px;
            color: #333;
        }

        /* GridView */
        .gridstyle {
            width: 100%;
            border-collapse: collapse;
            border-radius: 10px;
            overflow: hidden;
            margin-bottom: 30px; /* <-- SPACE ADDED HERE */
            box-shadow: 0px 3px 10px rgba(0,0,0,0.1);
        }

        .gridstyle th {
            background-color: #4CAF50;
            color: white;
            padding: 12px;
            text-align: center;
            font-size: 16px;
        }

        .gridstyle td {
            padding: 10px;
            text-align: center;
            background-color: #fafafa;
            border-bottom: 1px solid #ddd;
        }

        .gridstyle tr:hover td {
            background-color: #f1f1f1;
        }

        /* Buttons */
        .gridstyle a {
            padding: 6px 12px;
            background-color: #2196F3;
            color: white;
            border-radius: 5px;
            text-decoration: none;
        }

        .gridstyle a:hover {
            background-color: #0b7dda;
        }

        .gridstyle input[type="submit"] {
            padding: 6px 10px;
            border: none;
            border-radius: 5px;
            background-color: #4CAF50;
            color: #fff;
            cursor: pointer;
        }

        .gridstyle input[type="submit"]:hover {
            background-color: #45a049;
        }

        /* Label section */
        .label-container {
            margin-top: 10px;
            font-size: 18px;
            color: #444;
        }
    </style>

</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <div class="page-container">

        <div class="title">View Payment Details</div>

        <asp:GridView 
            ID="GridView1" 
            runat="server" 
            AutoGenerateColumns="False"
            CssClass="gridstyle"
            OnRowCancelingEdit="GridView1_RowCancelingEdit" 
            OnRowEditing="GridView1_RowEditing" 
            OnRowUpdating="GridView1_RowUpdating"
            DataKeyNames="order_id">

            <Columns>
                <asp:CommandField ShowEditButton="True" />
                <asp:BoundField DataField="user_name" HeaderText="Name" />
                <asp:BoundField DataField="address" HeaderText="Address" />
               
                <asp:BoundField DataField="product_name" HeaderText="Product" />
                <asp:BoundField DataField="order_qty" HeaderText="Quantity" />
                <asp:BoundField DataField="subtotal" HeaderText="Sub Total" />
                <asp:BoundField DataField="order_status" HeaderText="Order Status" ReadOnly="False" />
            </Columns>

        </asp:GridView>

        <!-- SPACE + LABEL AREA -->
        <div class="label-container">
            <asp:Label ID="Label1" runat="server" ForeColor="#000333" Visible="False"></asp:Label>
        </div>

    </div>

</asp:Content>
