<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Default.aspx.cs" Inherits="serviceprovide_project_.Default" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
     <link rel="stylesheet" href="css/Site.css">
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <!-- Trigger Buttons -->
<asp:Button ID="btnUserLogin" runat="server" Text="User Login" CssClass="btn" OnClientClick="openModal('userLoginModal'); return false;" />
<asp:Button ID="btnWorkerLogin" runat="server" Text="Worker Login" CssClass="btn" OnClientClick="openModal('workerLoginModal'); return false;" />

<!-- User Login Modal -->
<div id="userLoginModal" class="modal">
  <div class="modal-content">
    <span class="close" onclick="closeModal('userLoginModal')">&times;</span>
    <h2>User Login</h2>
    <asp:TextBox ID="txtUserName" runat="server" CssClass="input" Placeholder="Username"></asp:TextBox><br />
    <asp:TextBox ID="txtUserPassword" runat="server" CssClass="input" TextMode="Password" Placeholder="Password"></asp:TextBox><br />
    <asp:Button ID="btnUserSubmit" runat="server" Text="Login" CssClass="btn" />
  </div>
</div>

<!-- Worker Login Modal -->
<div id="workerLoginModal" class="modal">
  <div class="modal-content">
    <span class="close" onclick="closeModal('workerLoginModal')">&times;</span>
    <h2>Worker Login</h2>
    <asp:TextBox ID="txtWorkerName" runat="server" CssClass="input" Placeholder="Username"></asp:TextBox><br />
    <asp:TextBox ID="txtWorkerPassword" runat="server" CssClass="input" TextMode="Password" Placeholder="Password"></asp:TextBox><br />
    <asp:Button ID="btnWorkerSubmit" runat="server" Text="Login" CssClass="btn" />
  </div>
</div>

        </div>
        <script>
function openModal(id) {
    document.getElementById(id).style.display = "flex";
}

function closeModal(id) {
    document.getElementById(id).style.display = "none";
}
        </script>

    </form>
</body>
</html>
