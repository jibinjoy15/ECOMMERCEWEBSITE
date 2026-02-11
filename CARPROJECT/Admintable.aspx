<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="Admintable.aspx.cs" Inherits="CARPROJECT.mainmaster" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">

<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600;700&display=swap" rel="stylesheet" />
<link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" rel="stylesheet" />

<style>

body {
    font-family: 'Poppins', sans-serif;
    background: url('images/adminbg.jpg') no-repeat center center fixed;
    background-size: cover;
    height: 100vh;
}

/* Dark overlay */
.admin-overlay {
    position: fixed;
    top: 0; left: 0;
    width: 100%;
    height: 100%;
    background: rgba(0,0,0,0.75);
    z-index: -1;
}

/* Glass Admin Card */
.admin-container {
    width: 480px;
    margin: 80px auto;
    background: rgba(255,255,255,0.08);
    backdrop-filter: blur(18px);
    border-radius: 22px;
    padding: 40px;
    box-shadow: 0 0 40px rgba(0,0,0,0.9);
    border: 1px solid rgba(255,255,255,0.2);
    color: white;
}

/* Admin Logo */
.admin-logo {
    text-align: center;
    font-size: 45px;
    color: gold;
    margin-bottom: 10px;
}

/* Title */
.admin-title {
    text-align: center;
    font-size: 24px;
    font-weight: 700;
    color: gold;
    letter-spacing: 2px;
    margin-bottom: 25px;
}

/* Inputs */
.admin-input {
    width: 100%;
    padding: 13px;
    margin-bottom: 14px;
    border-radius: 10px;
    border: none;
    background: rgba(255,255,255,0.15);
    color: white;
    font-size: 15px;
}

.admin-input::placeholder {
    color: #ccc;
}

.admin-input:focus {
    outline: none;
    border: 1px solid gold;
    box-shadow: 0 0 10px gold;
}

/* Register Button */
.admin-btn {
    width: 100%;
    padding: 14px;
    border-radius: 10px;
    border: none;
    background: linear-gradient(135deg, gold, #ff8c00);
    color: black;
    font-weight: 700;
    font-size: 16px;
    cursor: pointer;
    transition: 0.3s;
}

.admin-btn:hover {
    background: linear-gradient(135deg, #ff8c00, gold);
    transform: scale(1.03);
}

/* Status Label */
.admin-status {
    display: block;
    text-align: center;
    margin-top: 12px;
    font-weight: 600;
    color: red;
}

</style>

</asp:Content>



<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

<div class="admin-overlay"></div>

<div class="admin-container">

    <!-- Admin Icon -->
    <div class="admin-logo">
        <i class="fas fa-user-shield"></i>
    </div>

    <div class="admin-title">ADMIN REGISTRATION</div>

    <asp:TextBox ID="TextBox1" runat="server" CssClass="admin-input" Placeholder="Full Name"></asp:TextBox>

    <asp:TextBox ID="TextBox2" runat="server" CssClass="admin-input" Placeholder="Phone Number"></asp:TextBox>

    <asp:TextBox ID="TextBox3" runat="server" CssClass="admin-input" TextMode="MultiLine" Placeholder="Address"></asp:TextBox>

    <asp:TextBox ID="TextBox4" runat="server" CssClass="admin-input" Placeholder="Email Address"></asp:TextBox>

    <asp:TextBox ID="TextBox5" runat="server" CssClass="admin-input" TextMode="Password" Placeholder="Password"></asp:TextBox>

    <asp:Button ID="Button1" runat="server" CssClass="admin-btn" Text="REGISTER ADMIN" OnClick="Button1_Click" />

    <asp:Label ID="Label6" runat="server" CssClass="admin-status" Visible="False"></asp:Label>

</div>

</asp:Content>
