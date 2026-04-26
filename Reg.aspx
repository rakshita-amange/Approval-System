<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Reg.aspx.cs" Inherits="Approval_System.Reg" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Registration</title>

    <!-- SweetAlert -->
    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Segoe UI', Arial;
        }

        body {
            min-height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            background: url('img/signup.png') no-repeat center center;
            background-size:cover;
            position: relative;
        }

        body::before {
            content: "";
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: rgba(10, 20, 60, 0.6);
        }

        .registration-card {
            position: relative;
            width: 850px;
            background: rgba(255, 255, 255, 0.92);
            backdrop-filter: blur(10px);
            border-radius: 18px;
            padding: 35px;
            box-shadow: 0 20px 50px rgba(0,0,0,0.3);
            z-index: 2;
        }

        h2 {
            text-align: center;
            color: #2d46b9;
            margin-bottom: 25px;
            font-size: 28px;
        }

        .form-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 15px 20px;
        }

        .full-width {
            grid-column: span 2;
        }

        label {
            font-size: 13px;
            font-weight: 600;
            margin-bottom: 5px;
            display: block;
        }

        .input-box {
            width: 100%;
            padding: 10px;
            border: 1px solid #ddd;
            border-radius: 8px;
            background: #f8fafc;
        }

        .btn-register {
            width: 100%;
            padding: 12px;
            background: #2d46b9;
            color: white;
            border: none;
            border-radius: 8px;
            font-weight: bold;
        }

        .btn-register:hover {
            background: #1e2f8a;
        }

        /* 🔥 NEW LOGIN LINK STYLE */
        .login-link {
            display: block;
            text-align: center;
            margin-top: 12px;
            font-size: 14px;
            color: #333;
            text-decoration: none;
        }

        .login-link span {
            color: #2d46b9;
            font-weight: bold;
        }
    </style>
</head>

<body>

<form id="form1" runat="server">

<div class="registration-card">
    <h2>Registration</h2>

    <div class="form-grid">

        <div class="full-width">
            <label>Name</label>
            <asp:TextBox ID="txtName" runat="server" CssClass="input-box" />
        </div>

        <div>
            <label>Email</label>
            <asp:TextBox ID="txtEmail" runat="server" CssClass="input-box" />
        </div>

        <div>
            <label>Roll No</label>
            <asp:TextBox ID="txtRoll" runat="server" CssClass="input-box" />
        </div>

        <div>
            <label>Password</label>
            <asp:TextBox ID="txtPassword" runat="server" TextMode="Password" CssClass="input-box" />
        </div>

        <div>
            <label>Confirm Password</label>
            <asp:TextBox ID="txtConfirmPassword" runat="server" TextMode="Password" CssClass="input-box" />
        </div>

        <div>
            <label>Role</label>
            <asp:DropDownList ID="ddlRole" runat="server" CssClass="input-box">
                <asp:ListItem Text="Select Role" Value="" />
                <asp:ListItem Text="Student" Value="Student" />
                <asp:ListItem Text="Faculty" Value="Faculty" />
                <asp:ListItem Text="HOD" Value="HOD" />
            </asp:DropDownList>
        </div>

        <div>
            <label>Department</label>
           <asp:DropDownList ID="ddlDept" runat="server" CssClass="input-box">
    <asp:ListItem Text="Select Department" Value="" />
    <asp:ListItem Text="Mechanical" Value="1" />
    <asp:ListItem Text="CSE" Value="2" />
    <asp:ListItem Text="BCA" Value="3" />
    <asp:ListItem Text="MBA" Value="4" />
    <asp:ListItem Text="B.Tech" Value="5" />
    <asp:ListItem Text="MCA" Value="6" />
</asp:DropDownList>
        </div>

        <div class="full-width">
            <label>Department ID</label>
            <asp:TextBox ID="txtDeptId" runat="server" CssClass="input-box" />
        </div>

        <div class="full-width">
            <asp:Button ID="btnRegister" runat="server"
                Text="Register"
                CssClass="btn-register"
                OnClick="btnRegister_Click" />

            <!-- 🔥 LOGIN LINK ADDED -->
            <asp:HyperLink ID="lnkLogin" runat="server"
                NavigateUrl="~/LoginPage.aspx"
                CssClass="login-link">
                Already have an account? <span>Login</span>
            </asp:HyperLink>
        </div>

    </div>
</div>

</form>

</body>
</html>