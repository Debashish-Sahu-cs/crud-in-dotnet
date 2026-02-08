<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Update.aspx.cs" Inherits="CRUD_for_learning.Update" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <style type="text/css">
        .auto-style1 {
            width: 100%;
            margin-bottom: 69px;
        }
        .auto-style3 {
            width: 136px;
        }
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
        .auto-style5 {
            width: 136px;
            height: 82px;
        }
        .auto-style6 {
            height: 82px;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <asp:GridView ID="gv_user_details" runat="server" AutoGenerateSelectButton="True" Width="810px" OnSelectedIndexChanged="gv_user_details_SelectedIndexChanged">
            </asp:GridView>
        </div>
        <div>
            <br />
            <br />
            <asp:Label ID="lbl_updatestatus" runat="server"></asp:Label>
            <br />
        </div>
        <table class="auto-style1">
            <tr>
                <td class="auto-style3">
                    <asp:Label ID="lbl_id" runat="server" Text="ID"></asp:Label>
                </td>
                <td>
                    <asp:TextBox ID="txt_id" runat="server" Height="28px" ReadOnly="True" Width="547px"></asp:TextBox>
                    <br />
                </td>
            </tr>
            <tr>
                <td class="auto-style3">
                    <asp:Label ID="lbl_username" runat="server" Text="Username"></asp:Label>
                </td>
                <td>
                    <asp:TextBox ID="txt_username" runat="server" Height="37px" Width="548px"></asp:TextBox>
                    <br />
                </td>
            </tr>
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
                <td class="auto-style3">
                    <asp:Label ID="lbl_gender" runat="server" Text="Gender"></asp:Label>
                </td>
                <td>
                    <asp:RadioButton ID="rdt_man" runat="server" Text="Man" ValidationGroup="rdt_gender" />
                    <asp:RadioButton ID="rdt_woman" runat="server" Text="woman" ValidationGroup="rdt_gender" />
                </td>
            </tr>
            <tr>
                <td class="auto-style3">
                    <asp:Label ID="lbl_hobbies" runat="server" Text="Hobbies"></asp:Label>
                </td>
                <td>
                    <asp:CheckBox ID="chk_drawing" runat="server" Text="Drawing" ValidationGroup="chk_hobbies" />
                    <asp:CheckBox ID="chk_painting" runat="server"  Text="Painting" ValidationGroup="chk_hobbies" />
                    <asp:CheckBox ID="chk_coding" runat="server" Text="Coding" ValidationGroup="chk_hobbies" />
                    <asp:CheckBox ID="chk_singing" runat="server" Text="Singing" ValidationGroup="chk_hobbies" />
                    <asp:CheckBox ID="chk_swimming" runat="server" Text="Swimming" ValidationGroup="chk_hobbies" />
                </td>
            </tr>
            <tr>
                <td class="auto-style3">
                    <asp:Label ID="lbl_cource" runat="server" Text="Cource"></asp:Label>
                </td>
                <td>
                    <asp:DropDownList ID="ddl_cource" runat="server" AutoPostBack="True" Height="16px"  Width="553px" Enabled="False">
                        <asp:ListItem>Select Cource</asp:ListItem>
                    </asp:DropDownList>
                    <br />
                </td>
            </tr>
            <tr>
                <td class="auto-style5"></td>
                <td class="auto-style6">
                    <asp:Button ID="btn_update" runat="server" Height="32px" OnClick="Button1_Click" Text="Update" Width="257px" />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                    <asp:Button ID="btn_clear" runat="server" Height="31px" OnClick="Button2_Click" style="margin-top: 0px" Text="Clear Form" Width="285px" />
                </td>
            </tr>
        </table>
    </form>
</body>
</html>
