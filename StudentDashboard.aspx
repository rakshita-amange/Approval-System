<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="StudentDashboard.aspx.cs" Inherits="Approval_System.StudentDashboard" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Student Dashboard</title>

    <style>
        body {
            margin: 0;
            font-family: 'Segoe UI';
            background: #f4f6f9;
        }

        .container {
            display: flex;
        }

        /* Sidebar */
        .sidebar {
            width: 230px;
            height: 100vh;
            background: #0b1a33;
            color: white;
            padding: 20px;
        }

        .sidebar h2 {
            text-align: center;
            margin-bottom: 30px;
        }

        .sidebar a {
            display: block;
            color: white;
            padding: 12px;
            text-decoration: none;
            margin: 10px 0;
            border-radius: 6px;
            transition: 0.3s;
        }

        .sidebar a:hover {
            background: #1c2b4a;
        }

        /* Main */
        .main {
            flex: 1;
            padding: 20px;
        }

        /* Header */
        .header {
            background: #0b1a33;
            color: white;
            padding: 25px 20px;
            border-radius: 10px;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .header span {
            font-weight: bold;
            font-size: 20px;
            color: #ffd700;
        }

        /* Logout Button */
        .logout-btn {
            background: #ff4d4d;
            border: none;
            padding: 8px 15px;
            color: white;
            border-radius: 6px;
            cursor: pointer;
            font-weight: bold;
        }

        .logout-btn:hover {
            background: #cc0000;
        }

        /* Cards */
        .cards {
            display: flex;
            gap: 20px;
            margin-top: 25px;
        }

        .card {
            flex: 1;
            background: white;
            padding: 25px;
            border-radius: 15px;
            box-shadow: 0px 4px 12px rgba(0,0,0,0.1);
            text-align: center;
            transition: 0.3s;
        }

        .card:hover {
            transform: translateY(-5px);
        }

        .card h3 {
            margin-bottom: 15px;
        }

        .card input[type="submit"] {
            padding: 10px 18px;
            border: none;
            background: #0b1a33;
            color: white;
            border-radius: 6px;
            cursor: pointer;
        }

        .card input[type="submit"]:hover {
            background: #1c2b4a;
        }
        .track-btn {
    background-color: #0b1a33;   /* Navy blue */
    color: white;
    padding: 10px 20px;
    border: none;
    border-radius: 6px;
    cursor: pointer;
    font-size: 14px;
    transition: 0.3s;
}

.track-btn:hover {
    background-color: #1c2b4a;   /* Slightly lighter navy on hover */
}

    </style>
</head>

<body>
<form runat="server">

<div class="container">

    <!-- Sidebar -->
    <div class="sidebar">
        <h2>Welcome</h2>

        <a href="StudentDashboard.aspx">&nbsp;&nbsp;&nbsp;&nbsp;Home</a>
        <a href="ApplyGatePass.aspx">&nbsp;&nbsp;&nbsp;Apply Pass</a>
        <a href="PassHistory.aspx">&nbsp;&nbsp;&nbsp;&nbsp;History</a>
      <asp:Button ID="Button1" runat="server" Text="Gate Pass View"
    CssClass="track-btn"
    OnClick="btntrack_Click" />
        
    </div>


    <!-- Main -->
    <div class="main">

        <!-- Header -->
        <div class="header">
            <span>
                <asp:Label ID="lblName" runat="server"></asp:Label>
            &nbsp;&nbsp;
            </span>

            <asp:Button ID="btnLogout" runat="server" Text="Logout" 
                CssClass="logout-btn"
                OnClick="btnLogout_Click"
                OnClientClick="return confirm('Are you sure you want to logout?');" Height="34px" Width="79px" />
        </div>

        <!-- Cards -->
        <div class="cards">

            <div class="card">
                <h3>Apply Gate Pass</h3>
                <asp:Button ID="btnapply" runat="server" Text="Apply Gate Pass"
                    PostBackUrl="~/ApplyGatePass.aspx" />
            </div>

            <div class="card">
                <h3>Track Requests</h3>
                <asp:Button ID="btntrack" runat="server" Text="Gate Pass View"
                    PostBackUrl="~/GatePass.aspx" />
            </div>

            <div class="card">
                <h3>View History</h3>
                <asp:Button ID="btnHistory" runat="server" Text="View History"
                    PostBackUrl="~/PassHistory.aspx" />
            </div>

        </div>

    </div>

</div>

</form>
</body>
</html>