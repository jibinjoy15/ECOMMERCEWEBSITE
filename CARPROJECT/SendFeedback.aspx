<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="SendFeedback.aspx.cs" Inherits="CARPROJECT.SendFeedback" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        body {
            font-family: "Segoe UI", sans-serif;
            background: linear-gradient(135deg, #e3f2fd, #ffffff);
        }

        .feedback-wrapper {
            width: 100%;
            display: flex;
            justify-content: center;
            margin-top: 60px;
        }

        .feedback-card {
            width: 500px;
            background: #ffffff;
            padding: 30px 35px;
            border-radius: 18px;
            box-shadow: 0 10px 28px rgba(0,0,0,0.15);
        }

        .feedback-title {
            text-align: center;
            font-size: 24px;
            font-weight: 800;
            color: #fff;
            background: linear-gradient(90deg, #1e88e5, #42a5f5);
            padding: 12px;
            border-radius: 12px;
            margin-bottom: 25px;
        }

        .form-group {
            margin-bottom: 18px;
        }

        .form-group label {
            display: block;
            font-weight: 600;
            margin-bottom: 6px;
            color: #333;
        }

        .form-control {
            width: 100%;
            padding: 10px 12px;
            border-radius: 8px;
            border: 1px solid #cfd8dc;
            font-size: 14px;
        }

        .form-control:focus {
            outline: none;
            border-color: #1e88e5;
            box-shadow: 0 0 0 2px rgba(30,136,229,0.15);
        }

        textarea.form-control {
            resize: vertical;
            min-height: 120px;
        }

        .btn-send {
            width: 100%;
            background-color: #1e88e5;
            color: #fff;
            border: none;
            padding: 10px;
            font-size: 15px;
            font-weight: 600;
            border-radius: 8px;
            cursor: pointer;
        }

        .btn-send:hover {
            background-color: #1565c0;
        }

        .success-msg {
            text-align: center;
            margin-top: 15px;
            color: #2e7d32;
            font-weight: 600;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <div class="feedback-wrapper">
        <div class="feedback-card">

            <div class="feedback-title">SEND FEEDBACK</div>

            <div class="form-group">
                <asp:Label ID="Label1" runat="server" Text="Subject"></asp:Label>
                <asp:TextBox ID="TextBox1" runat="server" CssClass="form-control" />
            </div>

            <div class="form-group">
                <asp:Label ID="Label2" runat="server" Text="Message"></asp:Label>
                <asp:TextBox ID="TextBox2" runat="server"
                    CssClass="form-control"
                    TextMode="MultiLine" />
            </div>

            <asp:Button ID="Button1" runat="server"
                Text="Send Feedback"
                CssClass="btn-send"
                OnClick="Button1_Click" />

            <asp:Label ID="Label3" runat="server"
                CssClass="success-msg"
                Visible="false" />

        </div>
    </div>

</asp:Content>
