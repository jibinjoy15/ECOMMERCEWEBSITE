<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="ViewActiveUsers.aspx.cs" Inherits="CARPROJECT.ViewActiveUsers" %>


<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        table.w-100 {
            width: 100%;
            border-collapse: collapse;
        }

        .modern-grid {
            width: 90%;
            margin: 30px auto;
            border-collapse: separate;
            border-spacing: 0;
            border-radius: 12px;
            overflow: hidden;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
            font-family: 'Segoe UI', sans-serif;
        }

        .modern-grid th {
            background: linear-gradient(135deg, #007bff, #0056d2);
            color: white;
            font-weight: bold;
            text-align: center;
            padding: 12px;
            font-size: 15px;
        }

        .modern-grid td {
            text-align: center;
            padding: 12px;
            font-weight: 600;
        }

        .modern-grid tr:nth-child(even) {
            background-color: #f8faff;
        }

        .modern-grid tr:nth-child(odd) {
            background-color: #ffffff;
        }

        .modern-grid tr:hover {
            background-color: #e7f0ff;
            transition: background-color 0.3s ease;
        }

        .modern-grid a,
        .modern-grid input[type="submit"],
        .modern-grid input[type="button"] {
            background: linear-gradient(135deg, #007bff, #00a8ff);
            color: #fff !important;
            border: none;
            padding: 6px 14px;
            border-radius: 6px;
            font-weight: 600;
            cursor: pointer;
            text-decoration: none;
            transition: all 0.3s ease;
            display: inline-block;
        }

        .modern-grid a:hover,
        .modern-grid input[type="submit"]:hover,
        .modern-grid input[type="button"]:hover {
            background: linear-gradient(135deg, #0056d2, #007bff);
            transform: translateY(-2px);
            box-shadow: 0 3px 8px rgba(0, 123, 255, 0.3);
        }

        .error-label {
            display: block;
            width: fit-content;
            margin: 20px auto;
            padding: 12px 25px;
            background-color: #ffecec;
            color: #d8000c;
            border: 1px solid #f5c2c2;
            border-radius: 8px;
            font-weight: 600;
            text-align: center;
            box-shadow: 0 2px 6px rgba(0,0,0,0.05);
        }

        @media (max-width: 768px) {
            .modern-grid {
                width: 100%;
                font-size: 14px;
            }

            .modern-grid th,
            .modern-grid td {
                padding: 10px;
            }
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <table class="w-100">
        <tr>
            <td style="text-align:center;">

                <!-- Message Label -->
                <asp:Label ID="Label1" runat="server"
                    CssClass="error-label"
                    Visible="False">
                </asp:Label>

                <!-- GridView -->
                <asp:GridView ID="GridView1" runat="server"
                    CssClass="modern-grid"
                    AutoGenerateColumns="False"
                    DataKeyNames="user_id"
                    OnRowUpdating="GridView1_RowUpdating"
                    OnRowCancelingEdit="GridView1_RowCancelingEdit"
                    CellPadding="10">

                    <Columns>
                        <asp:CommandField ShowEditButton="False" />

                        <asp:BoundField DataField="user_name" HeaderText="User Name" />
                        <asp:BoundField DataField="phone" HeaderText="Phone" />
                        <asp:BoundField DataField="address" HeaderText="Address" />
                        <asp:BoundField DataField="pincode" HeaderText="Pincode" />
                        <asp:BoundField DataField="user_status" HeaderText="Status" />
                    </Columns>

                </asp:GridView>

            </td>
        </tr>
    </table>

</asp:Content>
