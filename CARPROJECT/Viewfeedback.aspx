<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="Viewfeedback.aspx.cs" Inherits="CARPROJECT.Viewfeedback" %>


<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">

        body {
            font-family: "Segoe UI", sans-serif;
            background: linear-gradient(135deg, #e3f2fd, #ffffff);
            margin: 0;
            padding: 0;
        }

        .feedback-container {
            width: 85%;
            margin: 50px auto;
            background: #ffffff;
            border-radius: 16px;
            box-shadow: 0 8px 20px rgba(0,0,0,0.1);
            padding: 35px;
        }

        .feedback-title {
            text-align: center;
            font-size: 26px;
            font-weight: 800;
            color: #fff;
            background: linear-gradient(90deg, #2196f3, #42a5f5);
            padding: 15px;
            border-radius: 12px;
            margin-bottom: 30px;
            letter-spacing: 1px;
        }

        /* TABLE FIX */
        #GridView1 {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
        }

        #GridView1 th {
            background: #1e88e5;
            color: #ffffff;
            padding: 14px;
            font-size: 14px;
            font-weight: 700;
            text-align: center;
            border: 1px solid #ddd;
        }

        #GridView1 td {
            padding: 14px;
            font-size: 14px;
            font-weight: 600;
            text-align: center;
            border: 1px solid #ddd;
            background-color: #ffffff;
        }

        #GridView1 tr:nth-child(even) td {
            background-color: #f5faff;
        }

        #GridView1 tr:hover td {
            background-color: #e3f2fd;
        }

        /* BUTTON */
        .aspNetButton {
            background: linear-gradient(135deg, #00bcd4, #1976d2);
            color: #fff;
            border: none;
            border-radius: 18px;
            padding: 6px 16px;
            font-size: 13px;
            font-weight: bold;
            cursor: pointer;
        }

        .aspNetButton:disabled {
            background: #9e9e9e;
            cursor: not-allowed;
        }

    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="feedback-container">

        <div class="feedback-title">USER FEEDBACK DETAILS</div>

        <asp:GridView ID="GridView1" runat="server"
            AutoGenerateColumns="False"
            DataKeyNames="fb_id"
            GridLines="None"
            OnRowCommand="GridView1_RowCommand"
            OnRowDataBound="GridView1_RowDataBound">

            <Columns>
                <asp:BoundField DataField="user_name"
                    HeaderText="User Name"
                    ItemStyle-Width="20%" />

                <asp:BoundField DataField="fb_msg"
                    HeaderText="Feedback Message"
                    ItemStyle-Width="60%" />

                <asp:TemplateField HeaderText="Action"
                    ItemStyle-Width="20%">
                    <ItemTemplate>
                        <asp:Button ID="btnReply"
                            runat="server"
                            Text="Reply"
                            CommandName="Reply"
                            CommandArgument='<%# Container.DataItemIndex %>'
                            CssClass="aspNetButton" />
                    </ItemTemplate>
                </asp:TemplateField>
            </Columns>

        </asp:GridView>

        <asp:Label ID="Label1" runat="server" Visible="False"></asp:Label>

    </div>
</asp:Content>