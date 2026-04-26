<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="FacultyDashboard.aspx.cs" Inherits="Approval_System.FacultyDashboard" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Faculty Dashboard</title>

    <!-- Bootstrap -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" />

    <style>
        body {
            font-family: 'Segoe UI';
            background: #f4f6f9;
            margin: 0;
        }

        /* ===== SIDEBAR ===== */
        .sidebar {
            width: 220px;
            height: 100vh;
            background: #1f2937;
            position: fixed;
            top: 0;
            left: 0;
            padding: 20px;
        }

        .sidebar h2 {
            color: white;
            margin-bottom: 20px;
        }

        .sidebar a {
            display: block;
            padding: 12px;
            margin-top: 10px;
            color: #ccc;
            text-decoration: none;
            border-radius: 6px;
        }

        .sidebar a:hover {
            background: #374151;
            color: white;
        }

        /* ===== MAIN ===== */
        .main {
            margin-left: 220px;
            padding: 20px;
        }

        /* ===== HEADER ===== */
        .header {
            background: #0b1a33;
            color: white;
            padding: 20px;
            border-radius: 10px;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .header span {
            font-size: 18px;
            font-weight: bold;
            color: #ffd700;
        }

        /* Logout */
        .logout-btn {
            background: #ff4d4d;
            border: none;
            padding: 8px 15px;
            color: white;
            border-radius: 6px;
            cursor: pointer;
        }

        .logout-btn:hover {
            background: #cc0000;
        }

        /* ===== CARDS ===== */
        .cards {
            display: flex;
            gap: 20px;
            margin-top: 20px;
            flex-wrap: wrap;
        }

        .card {
            flex: 1;
            min-width: 220px;
            background: white;
            padding: 20px;
            border-radius: 10px;
            text-align: center;
            box-shadow: 0 2px 8px rgba(0,0,0,0.1);
            cursor: pointer;
            text-decoration: none;
        }

        .card:hover {
            transform: translateY(-5px);
        }

        .card.total { border-left: 5px solid #3b82f6; }
        .card.pending { border-left: 5px solid #f59e0b; }
        .card.approved { border-left: 5px solid #22c55e; }

        /* ===== GRID BOX ===== */
        .box {
            margin-top: 20px;
            background: white;
            padding: 20px;
            border-radius: 10px;
            box-shadow: 0 2px 8px rgba(0,0,0,0.1);
            overflow-x: auto;
        }

        /* FIXED GRIDVIEW STYLE ✅ */
        #GridView1 {
            width: 100%;
            border-collapse: collapse;
        }

        #GridView1 th {
            background: #5D7B9D;
            color: white;
            padding: 10px;
        }

        #GridView1 td {
            padding: 10px;
            border-bottom: 1px solid #ddd;
        }
    </style>
</head>

<body>
<form runat="server">

    <!-- SIDEBAR -->
    <div class="sidebar">
        <h2>Faculty</h2>
        <a href="FacultyDashboard.aspx">Dashboard</a>
        <a href="ApproveRequests.aspx">Student Request Approve</a>
        <a href="DepartmentRequests.aspx">View Department Requests</a>
        <a href="LoginPage.aspx">Logout</a>
    </div>

    <!-- MAIN -->
    <div class="main">

        <!-- HEADER -->
        <div class="header">
            <span>
                <asp:Label ID="lblName" runat="server"></asp:Label>
            </span>

            <asp:Button ID="btnLogout" runat="server" Text="Logout"
                CssClass="logout-btn"
                OnClick="btnLogout_Click"
                OnClientClick="return confirm('Are you sure you want to logout?');" />
        </div>

        <!-- CARDS -->
        <div class="cards">

            <asp:LinkButton runat="server" CssClass="card total" OnClick="ShowTotal">
                <h3>Total Requests</h3>
                <asp:Label ID="lblTotal" runat="server" Text="0"></asp:Label>
            </asp:LinkButton>

            <asp:LinkButton runat="server" CssClass="card pending" OnClick="ShowPending">
                <h3>Pending Requests</h3>
                <asp:Label ID="lblPending" runat="server" Text="0"></asp:Label>
            </asp:LinkButton>

            <asp:LinkButton runat="server" CssClass="card approved" OnClick="ShowApproved">
                <h3>Approved Requests</h3>
                <asp:Label ID="lblApproved" runat="server" Text="0"></asp:Label>
            </asp:LinkButton>

        </div>

        <!-- GRID -->
        <div class="box">
            <asp:GridView ID="GridView1" runat="server" Width="100%" AutoGenerateColumns="true"
                CellPadding="5" GridLines="None">
            </asp:GridView>
        </div>

    </div>

</form>
</body>
</html>