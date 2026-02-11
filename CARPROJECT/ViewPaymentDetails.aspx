<%@ Page Title="Payment" Language="C#" MasterPageFile="~/usermaster.Master" AutoEventWireup="true" CodeBehind="ViewPaymentDetails.aspx.cs" Inherits="CARPROJECT.ViewPaymentDetails" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" />
    <style>
        body {
            background: #f8f9fa;
            font-family: 'Segoe UI', sans-serif;
        }
        .card {
            border-radius: 15px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.1);
        }
        .nav-btn {
            width: 180px;
        }
        .form-label {
            font-weight: 600;
        }
        .form-control {
            border-radius: 8px;
        }
        .btn-primary {
            border-radius: 8px;
            padding: 10px 20px;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="container mt-5 mb-5">
        <div class="d-flex justify-content-center mb-4">
            <asp:LinkButton ID="LinkButton1" runat="server" CssClass="btn btn-outline-primary me-3 nav-btn" OnClick="LinkButton1_Click">
                <i class="bi bi-person-lines-fill me-2"></i>Add Account Details
            </asp:LinkButton>
            <asp:LinkButton ID="LinkButton2" runat="server" CssClass="btn btn-outline-success nav-btn" OnClick="LinkButton2_Click">
                <i class="bi bi-credit-card-fill me-2"></i>Make Payment
            </asp:LinkButton>
        </div>

        <asp:MultiView ID="MultiView1" runat="server" ActiveViewIndex="0">
            <!-- View 1: Add Account Details -->
            <asp:View ID="View1" runat="server">
                <div class="card p-4 mx-auto" style="max-width: 600px;">
                    <h4 class="text-center mb-4 text-primary">Add Account Details</h4>
                    <div class="mb-3">
                        <label for="TextBox1" class="form-label">Account Type</label>
                        <asp:TextBox ID="TextBox1" runat="server" CssClass="form-control" placeholder="e.g., Savings / Current"></asp:TextBox>
                    </div>
                    <div class="mb-3">
                        <label for="TextBox2" class="form-label">Bank Name</label>
                        <asp:TextBox ID="TextBox2" runat="server" CssClass="form-control" placeholder="Enter bank name"></asp:TextBox>
                    </div>
                    <div class="mb-3">
                        <label for="TextBox3" class="form-label">Account Number</label>
                        <asp:TextBox ID="TextBox3" runat="server" CssClass="form-control" placeholder="Enter account number" AutoPostBack="True" OnTextChanged="TextBox3_TextChanged"></asp:TextBox>
                    </div>
                    <div class="mb-3">
                        <label for="TextBox4" class="form-label">Balance Amount</label>
                        <asp:TextBox ID="TextBox4" runat="server" CssClass="form-control" placeholder="Enter balance amount"></asp:TextBox>
                    </div>
                    <div class="text-center mt-4">
                        <asp:Button ID="Button1" runat="server" Text="Confirm" CssClass="btn btn-primary px-4" OnClick="Button1_Click" />
                    </div>
                    <div class="mt-3 text-center">
                        <asp:Label ID="Label6" runat="server" CssClass="text-success fw-bold" Visible="False"></asp:Label>
                        <asp:Label ID="Label7" runat="server" CssClass="text-muted small d-block mt-1"></asp:Label>
                    </div>
                </div>
            </asp:View>

            <!-- View 2: Payment -->
            <asp:View ID="View2" runat="server">
                <div class="card p-4 mx-auto" style="max-width: 600px;">
                    <h4 class="text-center mb-4 text-success">Payment</h4>
                    <p class="text-center text-muted">
                        <asp:Label ID="Label8" runat="server" Text="Account Number"></asp:Label>
                        &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                        <asp:TextBox ID="TextBox5" runat="server"></asp:TextBox>
                        &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; </p>
                    <p class="text-center text-muted">
                        <asp:Button ID="Button2" runat="server" OnClick="Button2_Click" Text="Pay" />
                        &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                    </p>
                    <hr />
                    <div class="text-center">
                        <asp:Label ID="Label9" runat="server" Text="Label"></asp:Label>
                    </div>
                </div>
            </asp:View>
        </asp:MultiView>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.js"></script>
</asp:Content>