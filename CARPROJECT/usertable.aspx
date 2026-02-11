<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="usertable.aspx.cs" Inherits="CARPROJECT.usertable" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">

<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600;700&display=swap" rel="stylesheet" />
<link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" rel="stylesheet" />

<style>

body {
    font-family: 'Poppins', sans-serif;
    background: url('images/userbg.jpg') no-repeat center center fixed;
    background-size: cover;
    height: 100vh;
}

/* Dark Overlay */
.user-overlay {
    position: fixed;
    top: 0; left: 0;
    width: 100%;
    height: 100%;
    background: rgba(0,0,0,0.7);
    z-index: -1;
}

/* Glass User Registration Card */
.user-container {
    width: 500px;
    margin: 70px auto;
    background: rgba(255,255,255,0.08);
    backdrop-filter: blur(18px);
    border-radius: 22px;
    padding: 40px;
    box-shadow: 0 0 40px rgba(0,0,0,0.9);
    border: 1px solid rgba(255,255,255,0.2);
    color: white;
}

/* User Icon */
.user-logo {
    text-align: center;
    font-size: 45px;
    color: gold;
    margin-bottom: 10px;
}

/* Title */
.user-title {
    text-align: center;
    font-size: 24px;
    font-weight: 700;
    color: gold;
    letter-spacing: 2px;
    margin-bottom: 25px;
}

/* Inputs */
.user-input {
    width: 100%;
    padding: 13px;
    margin-bottom: 14px;
    border-radius: 10px;
    border: none;
    background: rgba(255,255,255,0.15);
    color: white;
    font-size: 15px;
}

.user-input::placeholder {
    color: #ccc;
}

.user-input:focus {
    outline: none;
    border: 1px solid gold;
    box-shadow: 0 0 10px gold;
}

/* Register Button */
.user-btn {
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

.user-btn:hover {
    background: linear-gradient(135deg, #ff8c00, gold);
    transform: scale(1.03);
}

/* Status Label */
.user-status {
    display: block;
    text-align: center;
    margin-top: 12px;
    font-weight: 600;
    color: red;
}

</style>

</asp:Content>



<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

<div class="user-overlay"></div>

<div class="user-container">

    <!-- User Icon -->
    <div class="user-logo">
        <i class="fas fa-user"></i>
    </div>

    <div class="user-title">USER REGISTRATION</div>

    <asp:TextBox ID="TextBox1" runat="server" CssClass="user-input" Placeholder="Full Name"></asp:TextBox>

    <asp:TextBox ID="TextBox2" runat="server" CssClass="user-input" Placeholder="Phone Number"></asp:TextBox>

    <asp:TextBox ID="TextBox3" runat="server" CssClass="user-input" Placeholder="Address"></asp:TextBox>

    <asp:TextBox ID="TextBox4" runat="server" CssClass="user-input" Placeholder="Pincode"></asp:TextBox>

    <asp:TextBox ID="TextBox5" runat="server" CssClass="user-input" Placeholder="Email Address"></asp:TextBox>

    <asp:TextBox ID="TextBox6" runat="server" CssClass="user-input" TextMode="Password" Placeholder="Password"></asp:TextBox>

    <asp:Button ID="Button1" runat="server" CssClass="user-btn" Text="REGISTER USER" OnClick="Button1_Click" />

    <asp:Label ID="Label7" runat="server" CssClass="user-status"></asp:Label>

</div>

</asp:Content>
