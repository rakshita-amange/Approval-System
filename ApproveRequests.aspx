<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ApproveRequests.aspx.cs" Inherits="Approval_System.ApproveRequests" %>
<%@ Register Src="~/Sidebar1.ascx" TagPrefix="uc" TagName="Sidebar" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Faculty Approval</title>

    <!-- Bootstrap -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" />

    <style>
        body {
            font-family: 'Segoe UI';
            background: #f4f6f9;
        }

        .main {
            margin-left: 240px;
            padding: 20px;
        }

        h2 {
            text-align: center;
            margin-bottom: 20px;
        }
    </style>
</head>

<body>
<form id="form1" runat="server">

    <uc:Sidebar runat="server" ID="Sidebar1" />

    <div class="main">
        <h2>Pending Requests</h2>

        <asp:GridView ID="gvRequests" runat="server" AutoGenerateColumns="false"
            CssClass="table table-bordered text-center">

            <Columns>
                <asp:BoundField DataField="pass_id" HeaderText="Pass ID" />
                <asp:BoundField DataField="student_name" HeaderText="Student Name" />
                <asp:BoundField DataField="reason" HeaderText="Reason" />
                <asp:BoundField DataField="status" HeaderText="Status" />

                <asp:TemplateField HeaderText="Action">
                    <ItemTemplate>

                        <asp:Button ID="btnApprove" runat="server"
                            Text="Approve"
                            CommandArgument='<%# Eval("pass_id") %>'
                            OnClick="btnApprove_Click"
                            CssClass="btn btn-success btn-sm"
                            OnClientClick="return confirm('Approve this request?');" />

                        <asp:Button ID="btnReject" runat="server"
                            Text="Reject"
                            CommandArgument='<%# Eval("pass_id") %>'
                            OnClick="btnReject_Click"
                            CssClass="btn btn-danger btn-sm"
                            OnClientClick="return confirm('Reject this request?');" />

                    </ItemTemplate>
                </asp:TemplateField>
            </Columns>

        </asp:GridView>
    </div>

</form>
</body>
</html>