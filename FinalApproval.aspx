<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="FinalApproval.aspx.cs" Inherits="Approval_System.FinalApproval" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Final Approval</title>
     <style>
        body {
            font-family: Arial;
            margin: 0;
            background-color: #f4f6f9;
        }

        .header {
            background: #2c3e50;
            color: white;
            padding: 15px;
            text-align: center;
        }

        .sidebar {
            width: 200px;
            height: 100vh;
            background: #34495e;
            float: left;
            color: white;
            padding-top: 20px;
        }

        .sidebar a {
            display: block;
            padding: 10px;
            color: white;
            text-decoration: none;
        }

        .sidebar a:hover {
            background: #1abc9c;
        }

        .main {
            margin-left: 210px;
            padding: 20px;
        }

        .card {
            display: inline-block;
            width: 200px;
            padding: 20px;
            margin: 10px;
            background: white;
            border-radius: 10px;
            box-shadow: 0px 2px 5px gray;
            text-align: center;
        }

        .table {
            width: 100%;
            margin-top: 20px;
            background: white;
            border-collapse: collapse;
        }

        .table th, .table td {
            padding: 10px;
            border: 1px solid #ddd;
        }

        .table th {
            background: #2c3e50;
            color: white;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">

        <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" CssClass="table" CellPadding="4" ForeColor="#333333" GridLines="None">
            <AlternatingRowStyle BackColor="White" ForeColor="#284775" />
            <Columns>

                <asp:BoundField DataField="pass_id" HeaderText="Pass ID" />
                <asp:BoundField DataField="reason" HeaderText="Reason" />
                <asp:BoundField DataField="from_time" HeaderText="From Time" />
                <asp:BoundField DataField="to_time" HeaderText="To Time" />
                <asp:BoundField DataField="status" HeaderText="Status" />
                

            </Columns>
            <EditRowStyle BackColor="#999999" />
            <FooterStyle BackColor="#5D7B9D" Font-Bold="True" ForeColor="White" />
            <HeaderStyle BackColor="#5D7B9D" Font-Bold="True" ForeColor="White" />
            <PagerStyle BackColor="#284775" ForeColor="White" HorizontalAlign="Center" />
            <RowStyle BackColor="#F7F6F3" ForeColor="#333333" />
            <SelectedRowStyle BackColor="#E2DED6" Font-Bold="True" ForeColor="#333333" />
            <SortedAscendingCellStyle BackColor="#E9E7E2" />
            <SortedAscendingHeaderStyle BackColor="#506C8C" />
            <SortedDescendingCellStyle BackColor="#FFFDF8" />
            <SortedDescendingHeaderStyle BackColor="#6F8DAE" />
        </asp:GridView>

    </form>
</body>
</html>