<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Registration.aspx.cs" Inherits="CRUD_for_learning.Registration" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <style type="text/css">
        .auto-style1 {
            width: 100%;
            margin-bottom: 69px;
        }
        .auto-style2 {
            height: 30px;
        }
        .auto-style3 {
            width: 136px;
        }
        .auto-style4 {
            height: 30px;
            width: 136px;
        }
        .auto-style5 {
            width: 136px;
            height: 82px;
        }
        .auto-style6 {
            height: 82px;
        }
        .auto-style7 {
            width: 136px;
            height: 26px;
        }
        .auto-style8 {
            height: 26px;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div>
        </div>
        <table class="auto-style1">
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
                    <asp:CheckBox ID="chk_drawing" runat="server" Text="Drawing" />
                    <asp:CheckBox ID="chk_painting" runat="server" OnCheckedChanged="CheckBox2_CheckedChanged" Text="Painting" />
                    <asp:CheckBox ID="chk_coding" runat="server" Text="Coding" />
                    <asp:CheckBox ID="chk_singing" runat="server" Text="Singing" />
                    <asp:CheckBox ID="chk_swimming" runat="server" Text="Swimming" />
                </td>
            </tr>
            <tr>
                <td class="auto-style3">
                    <asp:Label ID="lbl_cource" runat="server" Text="Cource"></asp:Label>
                </td>
                <td>
                    <asp:DropDownList ID="ddl_cource" runat="server" AutoPostBack="True" Height="16px"  Width="553px">
                        <asp:ListItem>Select Cource</asp:ListItem>
                    </asp:DropDownList>
                    <br />
                </td>
            </tr>
            <tr>
                <td class="auto-style5"></td>
                <td class="auto-style6">
                    <asp:Button ID="btn_submit" runat="server" Height="32px" OnClick="Button1_Click" Text="Submit" Width="257px" />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                    <asp:Button ID="btn_clear" runat="server" Height="31px" OnClick="Button2_Click" style="margin-top: 0px" Text="Clear Form" Width="285px" />
                </td>
            </tr>
        </table>
    </form>
</body>
</html>
