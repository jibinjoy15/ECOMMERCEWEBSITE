<%@ Page Title="" Language="C#" MasterPageFile="~/usermaster.Master"
    AutoEventWireup="true" CodeBehind="View_cart.aspx.cs"
    Inherits="CARPROJECT.View_cart" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        body {
            background: #0f1115;
            font-family: 'Segoe UI', sans-serif;
            color: #fff;
        }

        .cart-wrapper {
            max-width: 1100px;
            margin: 40px auto;
        }

        .cart-title {
            text-align: center;
            font-size: 30px;
            font-weight: 700;
            margin-bottom: 25px;
            letter-spacing: 1px;
        }

        /* GRID RESET */
        .cart-grid {
            width: 100%;
            border-collapse: separate;
            border-spacing: 0 18px;
        }

        .cart-grid th {
            display: none; /* HIDE HEADER FOR CARD LOOK */
        }

        /* ROW AS CARD */
        .cart-grid tr {
            background: linear-gradient(135deg, #1b1f27, #141820);
            border-radius: 18px;
            box-shadow: 0 20px 45px rgba(0,0,0,0.6);
        }

        .cart-grid td {
            padding: 18px;
            vertical-align: middle;
            border: none;
        }

        /* IMAGE */
        .cart-grid img {
            width: 120px;
            height: 90px;
            object-fit: contain;
            background: #0b0e13;
            border-radius: 12px;
            padding: 6px;
        }

        /* TEXT */
        .cart-grid td:nth-child(1) {
            font-size: 17px;
            font-weight: 600;
        }

        .cart-grid td:nth-child(2),
        .cart-grid td:nth-child(5) {
            font-size: 15px;
            font-weight: 600;
            color: #00e0ff;
        }

        /* INPUT */
        .cart-grid input[type="text"] {
            width: 70px;
            padding: 6px;
            background: #0f1320;
            border: 1px solid #2a2f45;
            border-radius: 6px;
            color: #fff;
            text-align: center;
        }

        /* BUTTONS */
        .cart-grid a,
        .cart-grid input[type="submit"] {
            background: transparent;
            border: 1px solid #00e0ff;
            color: #00e0ff !important;
            padding: 6px 14px;
            border-radius: 20px;
            cursor: pointer;
            font-size: 13px;
            transition: 0.3s;
        }

        .cart-grid a:hover,
        .cart-grid input[type="submit"]:hover {
            background: #00e0ff;
            color: #000 !important;
        }

        .cart-grid a[commandname="Delete"] {
            border-color: #ff4d4d;
            color: #ff4d4d !important;
        }

        .cart-grid a[commandname="Delete"]:hover {
            background: #ff4d4d;
            color: #000 !important;
        }

        /* FOOTER */
        .cart-footer {
            display: flex;
            justify-content: flex-end;
            margin-top: 30px;
        }

        .checkout-btn {
            background: linear-gradient(135deg, #00e0ff, #007bff);
            border: none;
            padding: 14px 34px;
            border-radius: 40px;
            font-size: 16px;
            font-weight: 700;
            color: #000;
            cursor: pointer;
            transition: 0.3s;
        }

        .checkout-btn:hover {
            transform: translateY(-3px);
            box-shadow: 0 15px 40px rgba(0,224,255,0.5);
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <div class="cart-wrapper">

        <div class="cart-title">YOUR SHOPPING CART</div>

        <asp:GridView ID="GridView1" runat="server"
            AutoGenerateColumns="False"
            CssClass="cart-grid"
            DataKeyNames="cart_id"
            OnRowCancelingEdit="GridView1_RowCancelingEdit"
            OnRowDeleting="GridView1_RowDeleting"
            OnRowEditing="GridView1_RowEditing"
            OnRowUpdating="GridView1_RowUpdating">

            <Columns>
                <asp:BoundField DataField="product_name" />
                <asp:BoundField DataField="product_prize" />
                <asp:ImageField DataImageUrlField="product_photo">
                    <ControlStyle Width="120px" Height="90px" />
                </asp:ImageField>
                <asp:BoundField DataField="quantity" />
                <asp:BoundField DataField="subtotal" />
                <asp:CommandField ShowEditButton="True" />
                <asp:CommandField ShowDeleteButton="True" />
            </Columns>

        </asp:GridView>

        <div class="cart-footer">
            <asp:Button ID="Button1" runat="server"
                Text="CONFIRM ORDER"
                CssClass="checkout-btn"
                OnClick="Button1_Click" />
        </div>

    </div>

</asp:Content>
