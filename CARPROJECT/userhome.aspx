<%@ Page Title="User Home" Language="C#" MasterPageFile="~/usermaster.Master"
    AutoEventWireup="true" CodeBehind="userhome.aspx.cs"
    Inherits="CARPROJECT.userhome" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">

<style>
@import url('https://fonts.googleapis.com/css2?family=Montserrat:wght@600;700&display=swap');

body {
    font-family: 'Montserrat', sans-serif;
    background: linear-gradient(135deg, #1c1c1c, #2a2a2a);
}

/* PAGE WRAPPER */
.category-wrapper {
    padding: 40px 30px;
    min-height: 100vh;
}

/* FEEDBACK BUTTON */
.feedback-btn {
    background: linear-gradient(135deg, #d4af37, #b8962e);
    color: #111;
    padding: 12px 36px;
    border-radius: 30px;
    font-size: 15px;
    font-weight: 700;
    text-decoration: none;
    box-shadow: 0 10px 25px rgba(212,175,55,0.45);
}

/* CATEGORY CARD */
.category-card {
    width: 360px;
    background: linear-gradient(145deg, #1f1f1f, #292929);
    border-radius: 22px;
    padding: 18px;
    box-shadow: 0 20px 45px rgba(0,0,0,0.75);
}

/* IMAGE FRAME */
.image-frame {
    background: radial-gradient(circle at top, #2c2c2c, #0f0f0f);
    border-radius: 18px;
    padding: 14px;
}

/* IMAGE */
.category-image {
    width: 100%;
    height: 210px;
    object-fit: contain;
    border-radius: 14px;
    background: #111;
}

/* CONTENT */
.card-body {
    padding: 14px 10px 6px;
    text-align: center;
}

/* 🚨 FINAL CATEGORY TITLE FIX (FORCED GOLD) */
.category-title,
.category-title:link,
.category-title:visited {
    font-size: 22px;
    font-weight: 800;
    color: #f5c542 !important;   /* ✅ GOLD – ALWAYS VISIBLE */
    text-decoration: none !important;
    display: block;
    margin-top: 14px;
    letter-spacing: 0.8px;
    text-align: center;
}

/* HOVER */
.category-title:hover {
    color: #ffd966 !important;
}

/* REMOVE BROWSER DEFAULTS */
.category-title:active,
.category-title:focus {
    color: #f5c542 !important;
    outline: none;
}

/* DESCRIPTION */
.category-desc {
    font-size: 14px;
    color: #e6e6e6;
    margin-top: 10px;
    line-height: 1.6;
}
</style>

</asp:Content>


<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

<div class="category-wrapper">

    <!-- FEEDBACK BUTTON -->
    <div class="text-center mb-3">
        <asp:LinkButton ID="LinkButton2" runat="server"
            CssClass="feedback-btn"
            PostBackUrl="~/UserFeedback.aspx">
            USER FEEDBACK
        </asp:LinkButton>
    </div>

    <!-- CATEGORY LIST -->
    <asp:DataList ID="DataList1" runat="server"
        RepeatColumns="3"
        RepeatDirection="Horizontal"
        RepeatLayout="Table"
        CellPadding="16"
        CellSpacing="16"
        HorizontalAlign="Center">

        <ItemTemplate>

            <div class="category-card">

                <div class="image-frame">
                    <asp:ImageButton ID="ImageButton1" runat="server"
                        CssClass="category-image"
                        ImageUrl='<%# Eval("photo") %>'
                        CommandArgument='<%# Eval("category_id") %>'
                        OnCommand="ImageButton1_Command1" />
                </div>

                <div class="card-body">

                    <!-- ✅ ALWAYS VISIBLE GOLD TEXT -->
                    <asp:LinkButton ID="LinkButton1" runat="server"
                        CssClass="category-title"
                        Text='<%# Eval("category_name") %>'
                        CommandArgument='<%# Eval("category_id") %>'
                        OnCommand="LinkButton1_Command">
                    </asp:LinkButton>

                    <div class="category-desc">
                        <%# Eval("description") %>
                    </div>

                </div>

            </div>

        </ItemTemplate>

    </asp:DataList>

</div>

</asp:Content>
