<%@ Page Title="" Language="C#" MasterPageFile="~/usermaster.Master"
    AutoEventWireup="true" CodeBehind="childviewallprod.aspx.cs"
    Inherits="CARPROJECT.childviewallprod" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">

<style>

/* PREMIUM FONT */
@import url('https://fonts.googleapis.com/css2?family=Poppins:wght@400;600;700;900&display=swap');

body {
    font-family: 'Poppins', sans-serif;
    background: black;
}

/* PAGE WRAPPER */
/* 🔽 reduced top padding */
.product-wrapper {
    padding: 30px 60px 50px; /* top | sides | bottom */
    background: radial-gradient(circle, #111, #000);
    min-height: 100vh;
    text-align: center;
}

/* GRID TABLE FIX */
.product-table {
    width: 100%;
}
.product-table td {
    padding: 20px; /* 🔽 reduced gap between cards */
    text-align: center;
}

/* GLASS PRODUCT CARD */
.product-card {
    width: 340px;
    background: rgba(255,255,255,0.07);
    backdrop-filter: blur(15px);
    border-radius: 22px;
    overflow: hidden;
    box-shadow: 0 15px 50px rgba(0,0,0,0.8);
    padding: 18px;
    transition: 0.35s;
    border: 1px solid rgba(255,215,0,0.15);
}

/* HOVER EFFECT */
.product-card:hover {
    transform: translateY(-10px) scale(1.04); /* 🔽 slightly softer */
    box-shadow: 0 25px 80px rgba(255,215,0,0.35);
}

/* PRODUCT IMAGE */
.product-image {
    width: 100%;
    height: 220px; /* 🔽 slightly shorter */
    object-fit: contain;
    background: black;
    padding: 10px;
    border-radius: 14px;
}

/* PRODUCT NAME */
.product-name {
    font-size: 22px;
    font-weight: 800;
    color: gold !important;
    text-decoration: none;
    display: block;
    margin-top: 10px; /* 🔽 reduced */
}

/* PRICE */
.product-price {
    font-size: 20px;
    font-weight: 700;
    color: white;
    margin-top: 4px; /* 🔽 reduced */
}

/* SPECIFICATION */
.product-spec {
    font-size: 14px;
    color: #ccc;
    margin-top: 8px; /* 🔽 reduced */
    line-height: 1.6;
}

/* PAGE TITLE */
/* 🔽 reduced top & bottom margin */
.page-title {
    font-size: 38px;
    font-weight: 900;
    color: white;
    margin: 10px 0 22px; /* top | bottom */
    letter-spacing: 2px;
}

</style>

</asp:Content>


<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

<div class="product-wrapper">

    <!-- BIG HEADING (LESS GAP ABOVE & BELOW) -->
    <div class="page-title">AVAILABLE CARS</div>

    <asp:DataList ID="DataList1" runat="server"
        RepeatDirection="Horizontal"
        RepeatColumns="3"
        CssClass="product-table">

        <ItemTemplate>

            <div class="product-card">

                <!-- PRODUCT IMAGE -->
                <asp:ImageButton ID="ImageButton1" runat="server"
                    CssClass="product-image"
                    ImageUrl='<%# Eval("product_photo") %>'
                    CommandArgument='<%# Eval("product_id") %>'
                    OnCommand="ImageButton1_Command" />

                <!-- PRODUCT NAME -->
                <asp:LinkButton ID="LinkButton1" runat="server"
                    CssClass="product-name"
                    Text='<%# Eval("product_name") %>'
                    CommandArgument='<%# Eval("product_id") %>'
                    OnCommand="LinkButton1_Command">
                </asp:LinkButton>

                <!-- PRICE -->
                <div class="product-price">
                    ₹ <%# Eval("product_prize") %>
                </div>

                <!-- SPEC -->
                <div class="product-spec">
                    <%# Eval("product_spec") %>
                </div>

            </div>

        </ItemTemplate>

    </asp:DataList>

</div>

</asp:Content>
