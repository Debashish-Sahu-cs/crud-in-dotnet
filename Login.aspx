<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="CRUD_for_learning.Login" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <style type="text/css">
        .auto-style7 {
            width: 136px;
            height: 26px;
        }
        .auto-style8 {
            height: 26px;
        }
        .auto-style4 {
            height: 30px;
            width: 136px;
        }
        .auto-style2 {
            height: 30px;
        }
        .auto-style1 {
            width: 100%;
            margin-bottom: 69px;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <table class="auto-style1">
                <tr>
                    <td class="auto-style7">
                        <asp:Label ID="lbl_email" runat="server" Text="Email"></asp:Label>
                    </td>
                    <td class="auto-style8">
                        <asp:TextBox ID="txt_email" runat="server" Height="34px" TextMode="Email" Width="548px"></asp:TextBox>
                        <br />
                    </td>
                </tr>
                <tr>
                    <td class="auto-style4">
                        <asp:Label ID="lbl_password" runat="server" Text="Password"></asp:Label>
                    </td>
                    <td class="auto-style2">
                        <asp:TextBox ID="txt_password" runat="server" Height="32px" Width="546px"></asp:TextBox>
                        <br />
                    </td>
                </tr>
                <tr>
                    <td class="auto-style4">
                        <asp:Label ID="lbl_aleart" runat="server"></asp:Label>
                    </td>
                    <td class="auto-style2">
                        <asp:Button ID="btn_login" runat="server" Height="31px" OnClick="btn_login_Click" Text="Login" Width="257px" />
&nbsp;&nbsp;
                        <asp:Button ID="btn_clear" runat="server" Height="30px" OnClick="btn_clear_Click" Text="Clear" Width="285px" />
                    </td>
                </tr>
            </table>
        </div>
    </form>
</body>
</html>
