<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="loginpage.aspx.cs" Inherits="CARPROJECT.loginpage" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">

<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600;700&display=swap" rel="stylesheet" />

<style>

body {
    font-family: 'Poppins', sans-serif;
    background: url('images/luxurycarbg.jpg') no-repeat center center fixed;
    background-size: cover;
    height: 100vh;
}

/* Dark overlay */
.overlay {
    position: fixed;
    top: 0; left: 0;
    width: 100%;
    height: 100%;
    background: rgba(0,0,0,0.7);
    z-index: -1;
}

/* Glass Login Box */
.login-container {
    width: 420px;
    margin: 100px auto;
    background: rgba(255,255,255,0.08);
    backdrop-filter: blur(15px);
    border-radius: 20px;
    padding: 45px;
    box-shadow: 0 0 40px rgba(0,0,0,0.8);
    border: 1px solid rgba(255,255,255,0.2);
    color: white;
}

/* Title */
.login-container h2 {
    font-size: 28px;
    font-weight: 700;
    text-align: center;
    margin-bottom: 30px;
    color: gold;
    letter-spacing: 2px;
}

/* Inputs */
.login-input {
    width: 100%;
    padding: 14px;
    margin-bottom: 18px;
    border-radius: 10px;
    border: none;
    background: rgba(255,255,255,0.15);
    color: white;
    font-size: 15px;
}

.login-input::placeholder {
    color: #ddd;
}

.login-input:focus {
    outline: none;
    border: 1px solid gold;
    box-shadow: 0 0 12px gold;
}

/* Button */
.login-button {
    width: 100%;
    padding: 14px;
    border: none;
    border-radius: 10px;
    background: linear-gradient(135deg, gold, #ff8c00);
    color: black;
    font-weight: 700;
    font-size: 16px;
    cursor: pointer;
    transition: 0.3s;
}

.login-button:hover {
    background: linear-gradient(135deg, #ff8c00, gold);
    transform: scale(1.03);
}

/* Links */
.login-links a {
    color: gold;
    font-size: 14px;
    text-decoration: none;
    font-weight: 500;
}

.login-links a:hover {
    text-decoration: underline;
}

/* Error label */
.status-label {
    margin-top: 10px;
    color: red;
    font-weight: 600;
    text-align: center;
}

</style>

</asp:Content>


<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

<div class="overlay"></div>

<div class="login-container">
    
    <h2>LOGIN</h2>

    <asp:Label runat="server" Text="Email"></asp:Label>
    <asp:TextBox ID="TextBox1" runat="server" CssClass="login-input" Placeholder="Enter Email"></asp:TextBox>

    <asp:Label runat="server" Text="Password"></asp:Label>
    <asp:TextBox ID="TextBox2" runat="server" CssClass="login-input" TextMode="Password" Placeholder="Enter Password"></asp:TextBox>

    <asp:Button ID="Button1" runat="server" CssClass="login-button" Text="LOGIN" OnClick="Button1_Click" />

    <asp:Label ID="Label3" runat="server" CssClass="status-label"></asp:Label>

    <div class="login-links">
        <br />
        <asp:LinkButton ID="LinkButton2" runat="server" OnClick="LinkButton2_Click">Register as Admin</asp:LinkButton>
        <br /><br />
        <asp:LinkButton ID="LinkButton1" runat="server" OnClick="LinkButton1_Click">Register as User</asp:LinkButton>
    </div>

</div>

</asp:Content>
