<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="GatePass.aspx.cs" Inherits="Approval_System.GatePass" %>
<%@ Register Src="~/Sidebar.ascx" TagPrefix="uc" TagName="Sidebar" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Gate Pass</title>

    <style>
        body {
            margin: 0;
            font-family: 'Segoe UI', sans-serif;
            background: #f4f6f9;
        }

        /* Layout */
        .container {
            display: flex;
        }

        .main {
            flex: 1;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
        }

        /* Card */
        .card {
            width: 420px;
            background: #fff;
            border-radius: 12px;
            box-shadow: 0 10px 25px rgba(0,0,0,0.2);
            overflow: hidden;
            animation: fadeIn 0.4s ease-in-out;
        }

        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(10px); }
            to { opacity: 1; transform: translateY(0); }
        }

        .header {
            background: #0b1a33;
            color: white;
            padding: 18px;
            text-align: center;
            font-size: 20px;
            font-weight: bold;
        }

        .content {
            padding: 20px;
        }

        .row {
            display: flex;
            justify-content: space-between;
            padding: 10px 0;
            border-bottom: 1px solid #eee;
        }

        .label {
            font-weight: 600;
            color: #555;
        }

        .value {
            color: #222;
            text-align: right;
            max-width: 60%;
            word-wrap: break-word;
        }

        /* Status styles */
        .status {
            padding: 5px 12px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: bold;
        }

        .approved {
            background: #d4edda;
            color: #155724;
        }

        .rejected {
            background: #f8d7da;
            color: #721c24;
        }

        .pending {
            background: #fff3cd;
            color: #856404;
        }

        .section-title {
            margin-top: 15px;
            font-weight: bold;
            color: #0b1a33;
        }

        .btn-print {
            width: 100%;
            margin-top: 20px;
            padding: 12px;
            border: none;
            background: #0b1a33;
            color: white;
            border-radius: 6px;
            cursor: pointer;
        }

        .btn-print:hover {
            background: #1c2b4a;
        }

        /* Print */
        @media print {
            .btn-print {
                display: none;
            }

            .card {
                box-shadow: none;
                border: 1px solid #000;
            }
        }
    </style>
</head>

<body>
    <form runat="server">

        <div class="container">

            <!-- Sidebar -->
            <uc:Sidebar runat="server" />

            <!-- Main Content -->
            <div class="main">

                <div class="card">

                    <div class="header">
                        🎫 Gate Pass
                    </div>

                    <div class="content">

                        <div class="row">
                            <span class="label">Requested By</span>
                            <span class="value"><asp:Label ID="lblName" runat="server" /></span>
                        </div>

                        <div class="row">
                            <span class="label">Department</span>
                            <span class="value"><asp:Label ID="lblDept" runat="server" /></span>
                        </div>

                        <div class="row">
                            <span class="label">From</span>
                            <span class="value"><asp:Label ID="lblFrom" runat="server" /></span>
                        </div>

                        <div class="row">
                            <span class="label">To</span>
                            <span class="value"><asp:Label ID="lblTo" runat="server" /></span>
                        </div>

                        <div class="row">
                            <span class="label">Reason</span>
                            <span class="value"><asp:Label ID="lblReason" runat="server" /></span>
                        </div>

                        <div class="row">
                            <span class="label">Status</span>
                            <span>
                                <asp:Label ID="lblStatus" runat="server" CssClass="status" />
                            </span>
                        </div>

                        <div class="section-title">Approval Details</div>

                        <div class="row">
                            <span class="label">Approved By</span>
                            <span class="value"><asp:Label ID="lblApprovedBy" runat="server" /></span>
                        </div>

                        <div class="row">
                            <span class="label">Remarks</span>
                            <span class="value"><asp:Label ID="lblRemarks" runat="server" /></span>
                        </div>

                        <div class="row">
                            <span class="label">Action Time</span>
                            <span class="value"><asp:Label ID="lblActionTime" runat="server" /></span>
                        </div>

                        <asp:Button ID="btnPrint" runat="server"
                            Text="🖨 Print Gate Pass"
                            CssClass="btn-print"
                            OnClientClick="window.print(); return false;" />

                    </div>
                </div>

            </div>
        </div>

    </form>
</body>
</html>