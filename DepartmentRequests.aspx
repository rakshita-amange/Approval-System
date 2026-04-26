<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="DepartmentRequests.aspx.cs" Inherits="Approval_System.DepartmentRequests" %>
<%@ Register Src="~/Sidebar1.ascx" TagPrefix="uc" TagName="Sidebar" %>

<!DOCTYPE html>
<html>
<head>
    <title>Department Requests</title>

    <!-- Bootstrap -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

    <style>
        /* SHIFT CONTENT (IMPORTANT) */
        .main {
            margin-left: 240px;
            padding: 20px;
        }

        h2 {
            text-align: center;
            font-weight: 600;
        }

        /* CARD */
        .card-container {
            width: 90%;
            margin: 20px auto 20px 18px;
            background: #ffffff;
            padding: 15px;
            border-radius: 12px;
            box-shadow: 0 6px 16px rgba(0,0,0,0.1);
        }

        /* GRID */
         body {
            font-family: 'Segoe UI';
            background: #f4f6f9;
            margin: 0;
        }

        /* Sidebar + Main Layout */
        .main {
            margin-left: 240px; /* space for sidebar */
            padding: 20px;
            min-height: 100vh;
        }

        h2 {
            text-align: center;
            margin-bottom: 20px;
            font-weight: 600;
        }

        .modern-grid {
            border-collapse: collapse;
            background: #fff;
            border-radius: 10px;
            overflow: hidden;
            margin-left: 18px;
        }

        .modern-grid th {
            background: #1f2937;
            color: white;
            padding: 12px;
            text-align: center;
        }

        .modern-grid td {
            padding: 12px;
            text-align: center;
        }
    </style>
</head>

<body>
<form id="form1" runat="server">

    <!-- ✅ SIDEBAR -->
    <uc:Sidebar runat="server" ID="Sidebar1" />

    <!-- ✅ MAIN CONTENT -->
    <div class="main">

        <h2>Department Requests</h2>

        <div class="card-container">

            <asp:GridView ID="gvDept" runat="server"
                CssClass="modern-grid"
                AutoGenerateColumns="False"
                DataKeyNames="pass_id"
                DataSourceID="SqlDataSource1">

                <HeaderStyle CssClass="grid-header" />
                <AlternatingRowStyle CssClass="grid-alt-row" />

                <Columns>
                    <asp:BoundField DataField="pass_id" HeaderText="Pass ID" />
                    <asp:BoundField DataField="user_id" HeaderText="User ID" />
                    <asp:BoundField DataField="reason" HeaderText="Reason" />
                    <asp:BoundField DataField="from_time" HeaderText="From Time" />
                    <asp:BoundField DataField="to_time" HeaderText="To Time" />
                    <asp:BoundField DataField="status" HeaderText="Status" />
                    <asp:BoundField DataField="Department" HeaderText="Department" />
                </Columns>

            </asp:GridView>

           <asp:SqlDataSource ID="SqlDataSource1" runat="server"
    ConnectionString="<%$ ConnectionStrings:conn %>"
    SelectCommand="SELECT [pass_id], [user_id], [reason], [from_time], [to_time], [status], [Department] FROM [Gate_pass]">
</asp:SqlDataSource>

        </div>

    </div>

</form>
</body>
</html>