<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="PassHistory.aspx.cs" Inherits="Approval_System.PassHistory" %>
<%@ Register Src="~/Sidebar.ascx" TagPrefix="uc" TagName="Sidebar" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Pass History</title>
     <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>

    <style>
               /* RESET */
body {
    font-family: 'Segoe UI', Tahoma, sans-serif;
    background-color: #f4f6f9;
    margin: 0;
}

/* Layout */
.container {
    display: flex;
}

/* Sidebar (your user control should use this class) */
.sidebar {
    width: 220px;
    background: #0b1f3a;
    color: white;
    height: 100vh;
    padding: 20px;
}

/* Main Content */
.main-content {
    flex: 1;
    padding: 40px;
}

/* Title */
.main-content h2 {
    text-align: center;
    margin-bottom: 25px;
}

/* Table Styling */
.history-table {
    width: 100%;
    max-width: 900px;
    margin: auto;
    border-collapse: collapse;
    background: #fff;
    border-radius: 10px;
    overflow: hidden;
    box-shadow: 0 4px 12px rgba(0,0,0,0.08);
}

/* Header */
.history-table th {
    background-color: #5f7ea3;
    color: white;
    padding: 12px;
    text-align: left;
}

/* Rows */
.history-table td {
    padding: 12px;
    border-bottom: 1px solid #eee;
}

.history-table tr:hover {
    background-color: #f9fbfd;
}

/* Status badges */
.approved {
    background: #e6f4ea;
    color: #2e7d32;
    padding: 5px 12px;
    border-radius: 20px;
    font-weight: 600;
}

.pending {
    background: #fff4e5;
    color: #e65100;
    padding: 5px 12px;
    border-radius: 20px;
    font-weight: 600;
}

.rejected {
    background: #fdecea;
    color: #c62828;
    padding: 5px 12px;
    border-radius: 20px;
    font-weight: 600;
}
    </style>
</head>

<body>
<form runat="server">

    <div class="container">

        <!-- SIDEBAR -->
        <uc:Sidebar runat="server" />

        <!-- MAIN CONTENT -->
        <div class="main-content">

            <h2>&nbsp;&nbsp;&nbsp;Gate Pass History</h2>

            <asp:GridView ID="gvPassHistory" runat="server"
                AutoGenerateColumns="False"
                CssClass="history-table"
                GridLines="None" CellPadding="4" ForeColor="#333333">

                <AlternatingRowStyle BackColor="White" ForeColor="#284775" />

                <Columns>

                    <asp:BoundField DataField="pass_id" HeaderText="Pass ID" />
                    <asp:BoundField DataField="reason" HeaderText="Reason" />
                    <asp:BoundField DataField="from_time" HeaderText="From" />
                    <asp:BoundField DataField="to_time" HeaderText="To" />

                    <asp:TemplateField HeaderText="Status">
                        <ItemTemplate>
                            <asp:Label runat="server"
                                Text='<%# Eval("status") %>'
                                CssClass='<%# Eval("status").ToString()=="Approved" ? "approved" : "pending" %>'>
                            </asp:Label>
                        </ItemTemplate>
                    </asp:TemplateField>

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

        </div>

    </div>

</form>
</body>
</html>