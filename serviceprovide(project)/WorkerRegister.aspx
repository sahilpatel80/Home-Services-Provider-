<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="WorkerRegister.aspx.cs" Inherits="serviceprovide_project_.WorkerRegister" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
       <h2>Worker Registration</h2>
<asp:TextBox ID="txtUsername" runat="server" Placeholder="Username"></asp:TextBox><br />
<asp:TextBox ID="txtPassword" runat="server" TextMode="Password" Placeholder="Password"></asp:TextBox><br />
<asp:TextBox ID="txtEmail" runat="server" Placeholder="Email"></asp:TextBox><br />
<asp:TextBox ID="txtSkill" runat="server" Placeholder="Skill"></asp:TextBox><br />

<asp:Button ID="btnRegister" runat="server" Text="Register" OnClick="btnRegister_Click" />
<asp:Label ID="lblMessage" runat="server"></asp:Label>

    </form>
</body>
</html>
