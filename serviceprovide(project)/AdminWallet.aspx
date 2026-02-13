<%@ Page Language="C#" AutoEventWireup="true" CodeFile="AdminWallet.aspx.cs" Inherits="AdminWallet" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Admin Wallet</title>
    <style>
        body { font-family: Segoe UI; background:#f9fafb; }
        .box { max-width:500px; margin:80px auto; background:#fff; padding:30px;
               border-radius:12px; box-shadow:0 4px 14px rgba(0,0,0,0.1); }
        h2 { text-align:center; }
    </style>
</head>
<body>
<form runat="server">
    <div class="box">
        <h2>Admin Wallet</h2>
        <asp:Label ID="lblBalance" runat="server" Font-Size="18px" ForeColor="Green" Font-Bold="true"></asp:Label><br /><br />
        <asp:Label ID="lblUpdated" runat="server" CssClass="muted"></asp:Label>
    </div>
</form>
</body>
</html>
