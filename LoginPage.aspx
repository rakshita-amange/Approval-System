<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="LoginPage.aspx.cs" Inherits="Approval_System.LoginPage" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Login</title>

    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>

    <style>
        body {
            margin: 0;
            font-family: 'Segoe UI', sans-serif;
            background: linear-gradient(rgba(0,0,0,0.6), rgba(0,0,0,0.6)),
                        url('img/login.jpeg') no-repeat center center fixed;
            background-size: cover;
        }

        /* Center container */
        .main-container {
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
        }

        /* Login box */
        .login-box {
            display: flex;
            width: 850px;
            border-radius: 12px;
            overflow: hidden;
            background: #ffffff;
            box-shadow: 0px 12px 40px rgba(0,0,0,0.35);
            transition: transform 0.3s ease;
        }

        .login-box:hover {
            transform: translateY(-5px);
        }

        /* LEFT PANEL */
        .left-panel {
            width: 50%;
            padding: 50px 40px;
            background: #f9f9f9;
        }

        .left-panel h2 {
            margin-bottom: 25px;
            font-size: 26px;
            color: #0b1a33;
            font-weight: 600;
        }

        .left-panel input,
        .left-panel select {
            width: 100%;
            padding: 12px;
            margin: 12px 0;
            border-radius: 8px;
            border: 1px solid #ccc;
            font-size: 14px;
        }

        .left-panel input:focus,
        .left-panel select:focus {
            border-color: #4e73df;
            outline: none;
        }

        .left-panel button,
        .left-panel input[type="submit"] {
            width: 100%;
            padding: 12px;
            background: #4e73df;
            color: white;
            border: none;
            border-radius: 8px;
            font-size: 15px;
            font-weight: 600;
            cursor: pointer;
        }

        .left-panel button:hover,
        .left-panel input[type="submit"]:hover {
            background: #2e59d9;
        }

        .link {
            display: block;
            margin-top: 15px;
            text-align: center;
            font-size: 13px;
            color: #4e73df;
            text-decoration: none;
        }

        .link:hover {
            text-decoration: underline;
        }

        /* RIGHT PANEL (IMAGE) */
        .right-panel {
            width: 50%;
            padding: 0;
            overflow: hidden;
            position: relative;
        }

        .right-panel img {
            width: 100%;
            height: 100%;
            object-fit: cover;
        }

        /* Optional overlay */
        .right-panel::after {
            content: "";
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: rgba(0,0,0,0.2);
        }

        /* Message */
        #lblMsg {
            display: block;
            margin-top: 15px;
            text-align: center;
            font-size: 14px;
            color: red;
            font-weight: bold;
        }
    </style>
</head>

<body>
<form id="form1" runat="server">

<div class="main-container">

    <div class="login-box">

        <!-- LEFT SIDE (FORM) -->
        <div class="left-panel">
            <h2>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; Gate Pass System</h2>

            <asp:TextBox ID="txtEmail" runat="server" placeholder="Enter Username"></asp:TextBox>

            <asp:TextBox ID="txtPassword" runat="server" TextMode="Password" Placeholder="Password"></asp:TextBox>

            <asp:DropDownList ID="ddlRole" runat="server">
                <asp:ListItem Text="Select Role" Value="" />
                <asp:ListItem Text="Student" Value="Student" />
                <asp:ListItem Text="Faculty" Value="Faculty" />
                <asp:ListItem Text="HOD" Value="HOD" />
            </asp:DropDownList>

            <asp:Button ID="btnLogin" runat="server" Text="Login" OnClick="btnLogin_Click" />

            <asp:HyperLink ID="lnkSignup" runat="server" NavigateUrl="~/Reg.aspx" CssClass="link">
                Don't have an account? Register
            </asp:HyperLink>
            <asp:HyperLink ID="lnkForgot" runat="server" NavigateUrl="~/ForgotPassword.aspx" CssClass="link">
    Forgot Password?
</asp:HyperLink>

            <asp:Label ID="lblMsg" runat="server"></asp:Label>
        </div>

        <!-- RIGHT SIDE (IMAGE ONLY) -->
        <div class="right-panel">
            <img src="img/LOGIN1.jpg" alt="Login Image" />
        </div>

    </div>

</div>

</form>
</body>
</html>