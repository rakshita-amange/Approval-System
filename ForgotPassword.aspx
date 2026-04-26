<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ForgotPassword.aspx.cs" Inherits="Approval_System.ForgotPassword" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Forgot Password</title>

    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>

    <style>
        body {
            font-family: 'Segoe UI';
            background: #f4f6f9;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
        }

        .box {
            width: 400px;
            background: white;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.2);
        }

        h2 {
            text-align: center;
            margin-bottom: 20px;
        }

        input {
            width: 100%;
            padding: 10px;
            margin: 10px 0;
            border-radius: 6px;
            border: 1px solid #ccc;
        }

        button, input[type="submit"] {
            width: 100%;
            padding: 10px;
            background: #4e73df;
            color: white;
            border: none;
            border-radius: 6px;
            cursor: pointer;
        }

        button:hover {
            background: #2e59d9;
        }
    </style>
</head>

<body>
<form id="form1" runat="server">
    <div class="box">
        <h2>Forgot Password</h2>

        <asp:TextBox ID="txtEmail" runat="server" placeholder="Enter your Email"></asp:TextBox>

        <asp:Button ID="btnCheck" runat="server" Text="Verify Email" OnClick="btnCheck_Click" />

        <asp:Panel ID="pnlReset" runat="server" Visible="false">
            <asp:TextBox ID="txtNewPassword" runat="server" TextMode="Password" Placeholder="New Password"></asp:TextBox>

            <asp:Button ID="btnReset" runat="server" Text="Reset Password" OnClick="btnReset_Click" />
        </asp:Panel>

    </div>
</form>
</body>
</html>
