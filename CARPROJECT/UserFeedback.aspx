<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="UserFeedback.aspx.cs" Inherits="CARPROJECT.UserFeedback" %>


<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        body {
            background: #f5f7fa;
            font-family: 'Segoe UI', sans-serif;
        }

        .feedback-wrapper {
            max-width: 600px;
            margin: 50px auto;
            padding: 0 20px;
        }

        .feedback-card {
            background: #ffffff;
            padding: 30px;
            border-radius: 16px;
            box-shadow: 0 8px 25px rgba(0, 0, 0, 0.08);
            animation: fadeIn 0.5s ease-out;
        }

        .feedback-title {
            text-align: center;
            font-size: 28px;
            font-weight: 700;
            margin-bottom: 10px;
            color: #333;
        }

        .feedback-subtitle {
            text-align: center;
            font-size: 15px;
            color: #777;
            margin-bottom: 25px;
        }

        .feedback-card textarea {
            width: 100% !important;
            height: 150px !important;
            padding: 15px;
            font-size: 15px;
            border-radius: 10px;
            border: 1px solid #ccc;
            resize: none;
            outline: none;
            transition: 0.3s;
        }

        .feedback-card textarea:focus {
            border-color: #3f51b5;
            box-shadow: 0 0 0 3px rgba(63, 81, 181, 0.15);
        }

        .feedback-btn {
            width: 100%;
            background: linear-gradient(135deg, #4A90E2, #357ABD);
            color: white;
            padding: 12px;
            font-size: 16px;
            border: none;
            border-radius: 10px;
            cursor: pointer;
            transition: 0.3s;
            font-weight: 600;
        }

        .feedback-btn:hover {
            background: linear-gradient(135deg, #357ABD, #2c63a1);
            transform: translateY(-2px);
        }

        .msg-label {
            margin-top: 15px;
            display: block;
            text-align: center;
            font-size: 14px;
            font-weight: 600;
        }

        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(20px); }
            to { opacity: 1; transform: translateY(0); }
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <div class="feedback-wrapper">
        <div class="feedback-card">

            <div class="feedback-title">Share Your Feedback</div>
            <div class="feedback-subtitle">
                We value your experience. Help us improve!
            </div>

            <asp:TextBox ID="TextBox1" runat="server"
                TextMode="MultiLine"></asp:TextBox>

            <br /><br />

            <asp:Button ID="Button1" runat="server"
                CssClass="feedback-btn"
                Text="Send Feedback"
                OnClick="Button1_Click" />

            <asp:Label ID="Label1" runat="server"
                CssClass="msg-label"
                Visible="false"></asp:Label>

        </div>
    </div>

</asp:Content>
