<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="RequestStatus.aspx.cs" Inherits="Approval_System.RequestStatus" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
      <link rel="stylesheet" href="StyleSheet1.css" />
</head>
<body>
    <div class="container">
    <h2 class="title">Request Status</h2>

    <form runat="server">
        <asp:GridView ID="gvStatus" runat="server" CssClass="grid" AutoGenerateColumns="False">
            
            <Columns>
                <asp:BoundField DataField="ID" HeaderText="Request ID" />
                <asp:BoundField DataField="Date" HeaderText="Date" />
                <asp:BoundField DataField="Reason" HeaderText="Reason" />
                
                <asp:TemplateField HeaderText="Status">
                    <ItemTemplate>
                        <asp:Label ID="lblStatus" runat="server"
                            Text='<%# Eval("Status") %>'>
                        </asp:Label>
                    </ItemTemplate>
                </asp:TemplateField>

            </Columns>

        </asp:GridView>
    </form>
</div>
</body>
</html>
