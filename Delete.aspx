<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Delete.aspx.cs" Inherits="CRUD_for_learning.Delete" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
        <div>
        </div>
        <asp:GridView ID="gv_display_users" runat="server" Width="648px" AutoGenerateSelectButton="True" OnSelectedIndexChanged="gv_display_users_SelectedIndexChanged">
        </asp:GridView>
        <br />
        <br />
        <asp:TextBox ID="txt_selected_id" runat="server" Width="607px"></asp:TextBox>
        <br />
        <br />
        <asp:Button ID="btn_delete" runat="server" Height="34px" OnClick="btn_delete_Click" Text="Delete" Width="378px" />
    </form>
</body>
</html>
