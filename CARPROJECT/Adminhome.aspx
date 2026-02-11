<%@ Page Title="" Language="C#" MasterPageFile="~/Site2.Master" AutoEventWireup="true" CodeBehind="Adminhome.aspx.cs" Inherits="CARPROJECT.Adminhome" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">

<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600;700;900&display=swap" rel="stylesheet" />

<style>

body {
    font-family: 'Poppins', sans-serif;
    background: #0b0f1a;
}

/* ADMIN DASHBOARD WRAPPER */
.admin-dashboard {
    padding: 60px;
    min-height: 100vh;
    background: radial-gradient(circle, #111827, #020617);
}

/* PAGE TITLE */
.admin-title {
    font-size: 34px;
    font-weight: 800;
    color: white;
    margin-bottom: 30px;
    letter-spacing: 1.5px;
}

/* CARD GRID */
.admin-grid {
    display: grid;
    grid-template-columns: repeat(3, 1fr);
    gap: 25px;
    max-width: 1100px;
}

/* GLASS ADMIN CARD */
.admin-card {
    background: rgba(255,255,255,0.06);
    backdrop-filter: blur(18px);
    border-radius: 18px;
    padding: 28px;
    color: white;
    text-decoration: none;
    box-shadow: 0 10px 40px rgba(0,0,0,0.8);
    border: 1px solid rgba(255,255,255,0.15);
    transition: all 0.3s ease;
    display: flex;
    align-items: center;
    gap: 18px;
}

/* ICON */
.admin-icon {
    font-size: 34px;
    background: linear-gradient(135deg, #3b82f6, #06b6d4);
    color: white;
    padding: 14px;
    border-radius: 12px;
}

/* TEXT */
.admin-text {
    font-size: 18px;
    font-weight: 700;
}

/* HOVER EFFECT */
.admin-card:hover {
    transform: translateY(-8px) scale(1.03);
    box-shadow: 0 20px 70px rgba(59,130,246,0.4);
    border-color: #3b82f6;
}

/* RESPONSIVE */
@media (max-width: 900px) {
    .admin-grid {
        grid-template-columns: 1fr;
    }
}

</style>

</asp:Content>



<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

<div class="admin-dashboard">

    <!-- TITLE -->
    <div class="admin-title">ADMIN DASHBOARD</div>

    <!-- ADMIN CARDS -->
    <div class="admin-grid">

        <!-- PAYMENT DETAILS -->
        <asp:LinkButton runat="server" PostBackUrl="~/PaymentAdmin.aspx" CssClass="admin-card">
            <div class="admin-icon">💳</div>
            <div class="admin-text">View Payment Details</div>
        </asp:LinkButton>

        <!-- FEEDBACK -->
        <asp:LinkButton runat="server" PostBackUrl="~/ViewFeedback.aspx" CssClass="admin-card">
            <div class="admin-icon">💬</div>
            <div class="admin-text">View User Feedback</div>
        </asp:LinkButton>

        <!-- ACTIVE USERS -->
        <asp:LinkButton runat="server" PostBackUrl="~/ViewActiveUsers.aspx" CssClass="admin-card">
            <div class="admin-icon">👥</div>
            <div class="admin-text">View Active Users</div>
        </asp:LinkButton>

    </div>

</div>

</asp:Content>
