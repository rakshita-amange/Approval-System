<%@ Control Language="C#" AutoEventWireup="true" CodeBehind="Sidebar1.ascx.cs" Inherits="Approval_System.Sidebar1" %>

<style>
            /* ===== BODY ===== */
body {
    margin: 0;
    font-family: "Segoe UI", sans-serif;
    background: #f4f6f9;
}

/* ===== LAYOUT ===== */
.container {
    display: flex;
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
    transition: 0.3s;
}

.sidebar a:hover {
    background: #374151;
    color: white;
}

/* ===== MAIN ===== */
.main {
    margin-left: 240px;
    padding: 20px;
    width: calc(100% - 240px);
}

/* ===== TOPBAR ===== */
.topbar {
    background: #ffffff;
    padding: 15px;
    border-radius: 8px;
    display: flex;
    justify-content: space-between;
    align-items: center;
    box-shadow: 0 2px 6px rgba(0,0,0,0.1);
    margin-bottom: 20px;
}

.topbar h2 {
    margin: 0;
}


</style>
    <div class="sidebar">
        <h2>Faculty</h2>
        <a href="FacultyDashboard.aspx">Dashboard</a>
        <a href="ApproveRequests.aspx">Studnet Rquest Approve</a>
        <a href="DepartmentRequests.aspx"> View Deaprtment Requests</a>
        <a href="LoginPage.aspx">Logout</a>
    </div>