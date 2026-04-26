<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="HODDashboard.aspx.cs" Inherits="Approval_System.HODDashboard" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>HOD Dashboard</title>
    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>

    <!-- ❌ CSS NOT CHANGED (as you said) -->
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: 'Segoe UI', sans-serif; background: #f1f5f9; }

        .header {
            height: 55px; background: #0f172a; color: white;
            display: flex; justify-content: space-between; align-items: center;
            padding: 0 15px; position: fixed; width: 100%; top: 0; z-index: 1000;
        }

        .sidebar {
            width: 200px; height: 100vh; background: #020617;
            position: fixed; top: 55px; left: 0; padding: 15px;
        }

        .sidebar .link {
            display: block; padding: 12px; margin-bottom: 12px;
            color: #cbd5e1; text-decoration: none; border-radius: 5px;
        }

        .sidebar .link:hover { background: #1e293b; color: white; }

        .main {
            margin-left: 200px; margin-top: 65px; padding: 20px;
            height: calc(100vh - 65px); overflow-y: auto;
        }

        .table { width: 100%; border-collapse: collapse; background: white; margin-top: 20px; }
        .table th { background: #0f172a; color: white; padding: 12px; text-align: left; }
        .table td { padding: 12px; border-bottom: 1px solid #eee; }

        .btn-approve { background: green; color: white; padding: 6px 12px; border-radius: 4px; margin-right: 6px; }
        .btn-reject { background: red; color: white; padding: 6px 12px; border-radius: 4px; }

        .chart-container { display: grid; grid-template-columns: 1fr 1fr; gap: 20px; margin-top: 20px; }
        .chart-box { background: white; padding: 20px; border-radius: 8px; height: 280px; }
        canvas { width: 100% !important; height: 220px !important; }
    </style>
</head>

<body>
<form id="form1" runat="server">

    <!-- HEADER -->
    <div class="header">
        <asp:Label ID="lblHODName" runat="server" Font-Size="22px" Font-Bold="true" ForeColor="White" />
        <asp:Button ID="btnLogout" runat="server" Text="Logout"
            OnClick="btnLogout_Click"
            Style="background:#ef4444;color:white;border:none;padding:8px 14px;border-radius:6px;" />
    </div>

    <!-- SIDEBAR -->
    <div class="sidebar">
        <asp:LinkButton runat="server" CssClass="link" OnClick="btnTotal_Click" Text="Dashboard" />
        <asp:LinkButton runat="server" CssClass="link" OnClick="btnFaculty_Click" Text="Faculty" />
        <asp:LinkButton runat="server" CssClass="link" OnClick="btnStudents_Click" Text="Students" />
        <asp:LinkButton runat="server" CssClass="link" OnClick="btnPending_Click" Text="Pending" />
        <asp:LinkButton runat="server" CssClass="link" OnClick="btnApproved_Click" Text="Approved" />
        <asp:LinkButton runat="server" CssClass="link" OnClick="btnRejected_Click" Text="Rejected" />
    </div>

    <!-- MAIN -->
    <div class="main">

        <!-- FACULTY GRID -->
        <asp:GridView ID="gvFaculty" runat="server" AutoGenerateColumns="false" CssClass="table">
            <Columns>
                <asp:BoundField DataField="Name" HeaderText="Faculty Name" />
                <asp:BoundField DataField="Department" HeaderText="Department" />
                <asp:BoundField DataField="DeptID" HeaderText="Dept ID" />
                <asp:BoundField DataField="UserID" HeaderText="User ID" />
            </Columns>
        </asp:GridView>

        <!-- STUDENT GRID -->
        <asp:GridView ID="gvStudents" runat="server"
            AutoGenerateColumns="false"
            CssClass="table"
            OnRowCommand="gvStudents_RowCommand">

            <Columns>
                <asp:BoundField DataField="Name" HeaderText="Student Name" />
                <asp:BoundField DataField="Department" HeaderText="Department" />
                <asp:BoundField DataField="DeptID" HeaderText="Dept ID" />
                <asp:BoundField DataField="pass_id" HeaderText="Pass ID" />
                <asp:BoundField DataField="Date" HeaderText="Date" />
                <asp:BoundField DataField="Status" HeaderText="Status" />
                <asp:BoundField DataField="Remarks" HeaderText="Remarks" />

                <asp:TemplateField HeaderText="Actions">
                    <ItemTemplate>
                        <asp:LinkButton ID="btnApprove" runat="server"
                            Text="Approve"
                            CommandName="Approve"
                            CommandArgument='<%# Eval("pass_id") %>'
                            CssClass="btn-approve" />

                        <asp:LinkButton ID="btnReject" runat="server"
                            Text="Reject"
                            CommandName="Reject"
                            CommandArgument='<%# Eval("pass_id") %>'
                            CssClass="btn-reject" />
                    </ItemTemplate>
                </asp:TemplateField>

            </Columns>
        </asp:GridView>

        <!-- Hidden Fields -->
        <asp:HiddenField ID="hfPending" runat="server" />
        <asp:HiddenField ID="hfApproved" runat="server" />
        <asp:HiddenField ID="hfRejected" runat="server" />

        <!-- CHART -->
        <div class="chart-container">
            <div class="chart-box">
                <canvas id="statusPieChart"></canvas>
            </div>

            <div class="chart-box">
                <canvas id="statusBarChart"></canvas>
            </div>
        </div>

    </div>

    <!-- CHART SCRIPT -->
    <script>
        var pending = parseInt(document.getElementById('<%=hfPending.ClientID%>').value);
        var approved = parseInt(document.getElementById('<%=hfApproved.ClientID%>').value);
        var rejected = parseInt(document.getElementById('<%=hfRejected.ClientID%>').value);

        new Chart(document.getElementById('statusPieChart'), {
            type: 'pie',
            data: {
                labels: ['Pending', 'Approved', 'Rejected'],
                datasets: [{
                    data: [pending, approved, rejected],
                    backgroundColor: ['yellow', 'green', 'red']
                }]
            }
        });

        new Chart(document.getElementById('statusBarChart'), {
            type: 'bar',
            data: {
                labels: ['Pending', 'Approved', 'Rejected'],
                datasets: [{
                    data: [pending, approved, rejected],
                    backgroundColor: ['blue', 'green', 'red']
                }]
            }
        });
    </script>

</form>
</body>
</html>