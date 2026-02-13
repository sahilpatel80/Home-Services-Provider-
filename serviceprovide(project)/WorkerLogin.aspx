<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="WorkerLogin.aspx.cs" Inherits="serviceprovide_project_.WorkerLogin" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
        <h2>Worker Login</h2>
<asp:TextBox ID="txtUsername" runat="server" Placeholder="Username"></asp:TextBox><br />
<asp:TextBox ID="txtPassword" runat="server" TextMode="Password" Placeholder="Password"></asp:TextBox><br />

<asp:Button ID="btnLogin" runat="server" Text="Login" OnClick="btnLogin_Click" />
<asp:Label ID="lblMessage" runat="server"></asp:Label>

    </form>
</body>
</html>
