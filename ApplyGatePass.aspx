<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ApplyGatePass.aspx.cs" Inherits="Approval_System.ApplyGatePass" %>

<%@ Register Src="~/Sidebar.ascx" TagPrefix="uc" TagName="Sidebar" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">

<head runat="server">
    <title>Apply Gate Pass</title>

    <style>
        body {
            margin: 0;
            font-family: 'Segoe UI';
            background: #f4f6f9;
        }

        /* WRAPPER */
        .wrapper {
            display: flex;
            min-height: 100vh;
        }

        /* SIDEBAR */
        .sidebar {
            width: 230px;
            background: #0b1a33;
            color: white;
            padding: 20px;
        }

        .sidebar a {
            display: block;
            color: white;
            text-decoration: none;
            margin: 10px 0;
            padding: 8px;
            border-radius: 5px;
        }

        .sidebar a:hover {
            background: #1c2b4a;
        }

        /* MAIN AREA */
        .main-content {
            flex: 1;
            padding: 30px;
            display: flex;
            justify-content: center;
            align-items: flex-start;
        }

        /* FORM CARD */
        .form-box {
            background: white;
            padding: 25px;
            border-radius: 12px;
            width: 400px;
            box-shadow: 0px 4px 12px rgba(0,0,0,0.1);
            height: 366px;
        }

        .input-box {
            width: 100%;
            padding: 10px;
            margin: 8px 0;
            border: 1px solid #ccc;
            border-radius: 6px;
        }

        .btn-submit {
            width: 100%;
            padding: 10px;
            background: #0b1a33;
            color: white;
            border: none;
            border-radius: 6px;
            cursor: pointer;
        }

        .btn-submit:hover {
            background: #1c2b4a;
        }

        h2 {
            text-align: center;
        }
    </style>

</head>

<body>

<form id="form1" runat="server">

<div class="wrapper">

    <!-- SIDEBAR -->

    <uc:Sidebar runat="server" />

    <!-- MAIN CONTENT -->
    <div class="main-content">

        <div>

            <h2>Apply Gate Pass</h2>

            <div class="form-box">

                <label>Reason</label>
                <asp:TextBox ID="txtReason" runat="server" CssClass="input-box" />

                <label>Date</label>
                <asp:TextBox ID="txtDate" runat="server" TextMode="Date" CssClass="input-box" />

                <label>From Time</label>
                <asp:TextBox ID="txtOutTime" runat="server" TextMode="Time" CssClass="input-box" />

                <label>To Time</label>
                <asp:TextBox ID="txtToTime" runat="server" TextMode="Time" CssClass="input-box" />

                <asp:Button ID="btnSubmit" runat="server"
                    Text="Submit Request"
                    CssClass="btn-submit"
                    OnClick="btnSubmit_Click" />

            </div>

        </div>

    </div>

</div>

</form>

</body>
</html>