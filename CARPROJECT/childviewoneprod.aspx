<%@ Page Title="" Language="C#" MasterPageFile="~/usermaster.Master"
    AutoEventWireup="true" CodeBehind="childviewoneprod.aspx.cs"
    Inherits="CARPROJECT.childviewoneprod" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">

<style>
@import url('https://fonts.googleapis.com/css2?family=Poppins:wght@400;600;700;900&display=swap');

body {
    background: radial-gradient(circle at top, #111, #000);
    font-family: 'Poppins', sans-serif;
}

/* MAIN WRAPPER */
.car-wrapper {
    max-width: 1100px; /* ⬅️ reduced */
    margin: 40px auto;
    background: rgba(255,255,255,0.05);
    backdrop-filter: blur(22px);
    border-radius: 26px;
    box-shadow: 0 30px 90px rgba(0,0,0,0.9);
    overflow: hidden;
    border: 1px solid rgba(255,215,0,0.18);
}

/* IMAGE SECTION */
.car-hero {
    padding: 22px; /* ⬅️ reduced */
    background: linear-gradient(135deg, #0f0f0f, #1b1b1b);
    display: flex;
    justify-content: center;
}

/* IMAGE FRAME */
.hero-frame {
    width: 100%;
    max-width: 720px;   /* ⬅️ reduced from 900 */
    padding: 18px;      /* ⬅️ reduced */
    border-radius: 24px;
    background: radial-gradient(circle at top, #2a2a2a, #0c0c0c);
    border: 1px solid rgba(255,215,0,0.25);
    box-shadow:
        inset 0 0 35px rgba(0,0,0,0.75),
        0 25px 55px rgba(0,0,0,0.8);
}

/* IMAGE ITSELF */
.hero-frame img {
    width: 100%;
    max-height: 300px;   /* ⬅️ KEY FIX */
    object-fit: contain;
    border-radius: 18px;
    background: linear-gradient(180deg, #111, #000);
    padding: 14px;       /* ⬅️ reduced */
    box-shadow:
        0 15px 40px rgba(0,0,0,0.8),
        0 0 20px rgba(255,215,0,0.12);
}

/* CONTENT GRID */
.car-content {
    display: grid;
    grid-template-columns: 2fr 1fr;
    gap: 32px;
    padding: 32px;
}

/* CAR INFO */
.car-info h2 {
    font-size: 30px;
    font-weight: 900;
    color: gold;
    margin-bottom: 12px;
}

.car-info p {
    font-size: 15px;
    color: #d0d0d0;
    line-height: 1.75;
    margin-bottom: 16px;
}

.car-price {
    font-size: 26px;
    font-weight: 900;
    color: white;
}

/* ACTION PANEL */
.car-actions {
    background: rgba(255,255,255,0.06);
    backdrop-filter: blur(18px);
    border-radius: 18px;
    padding: 22px;
    border: 1px solid rgba(255,255,255,0.15);
}

/* DROPDOWN */
.dropdown-select {
    width: 100%;
    padding: 12px;
    border-radius: 12px;
    border: none;
    background: #000;
    color: white;
    font-size: 14px;
    margin-bottom: 20px;
}

/* BUTTONS */
.btn {
    width: 100%;
    padding: 14px;
    border-radius: 40px;
    border: none;
    font-size: 15px;
    font-weight: 800;
    cursor: pointer;
    margin-bottom: 14px;
    transition: 0.3s;
}

/* ADD TO CART */
.btn-add {
    background: linear-gradient(135deg, gold, orange);
    color: black;
}
.btn-add:hover {
    transform: translateY(-2px) scale(1.04);
}

/* CONTINUE SHOPPING */
.btn-continue {
    background: black;
    color: white;
    border: 1px solid white;
}
.btn-continue:hover {
    background: white;
    color: black;
}

/* VIEW CART */
.btn-viewcart {
    background: linear-gradient(135deg, #0d6efd, #00b4d8);
    color: white;
}
.btn-viewcart:hover {
    transform: translateY(-2px) scale(1.04);
}

/* RESPONSIVE */
@media (max-width: 900px) {
    .car-content {
        grid-template-columns: 1fr;
    }
    .hero-frame img {
        max-height: 240px;
    }
}
</style>

</asp:Content>


<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

<div class="car-wrapper">

    <!-- IMAGE -->
    <div class="car-hero">
        <div class="hero-frame">
            <asp:Image ID="Image1" runat="server" />
        </div>
    </div>

    <!-- CONTENT -->
    <div class="car-content">

        <!-- LEFT INFO -->
        <div class="car-info">
            <h2><asp:Label ID="Label1" runat="server"></asp:Label></h2>
            <p><asp:Label ID="Label2" runat="server"></asp:Label></p>
            <div class="car-price">₹ <asp:Label ID="Label3" runat="server"></asp:Label></div>
        </div>

        <!-- RIGHT ACTIONS -->
        <div class="car-actions">

            <asp:DropDownList ID="DropDownList1" runat="server"
                CssClass="dropdown-select"
                OnSelectedIndexChanged="DropDownList1_SelectedIndexChanged">
            </asp:DropDownList>

            <asp:Button ID="Button1" runat="server"
                CssClass="btn btn-add"
                Text="ADD TO CART"
                OnClick="Button1_Click" />

            <asp:Button ID="Button2" runat="server"
                CssClass="btn btn-continue"
                Text="CONTINUE SHOPPING"
                OnClick="Button2_Click" />

            <asp:Button ID="Button3" runat="server"
                CssClass="btn btn-viewcart"
                Text="VIEW CART"
                OnClick="Button3_Click" />

            <asp:Label ID="Label4" runat="server" Visible="false"></asp:Label>

        </div>

    </div>

</div>

</asp:Content>
