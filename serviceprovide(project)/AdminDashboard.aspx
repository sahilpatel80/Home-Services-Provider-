<%@ Page Language="C#" AutoEventWireup="true" CodeFile="AdminDashboard.aspx.cs" Inherits="serviceprovide_project_.AdminDashboard" %>
<!DOCTYPE html>
<html lang="en">
<head runat="server">
  <meta charset="utf-8" />
  <title>Admin Dashboard | Home Services</title>
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <link rel="stylesheet" href="css/style.css" />
    <link rel="stylesheet" href="css/admin-dashboard.css" />

  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet" />
  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
  
  <script>
      function confirmAction(msg) { return confirm(msg); }
  </script>
</head>

<body>
<form id="form1" runat="server">
    <!-- ScriptManager is required for RegisterStartupScript to show the modal -->
    <asp:ScriptManager ID="sm1" runat="server" />

    <!-- Navbar -->
    <nav class="d-flex justify-content-between align-items-center">
        <div class="logo d-flex align-items-center gap-2">
            <img src="images/logo.png" alt="Logo" style="height:32px" />
            Home Services
        </div>
        <div>
            <a href="Logout.aspx" class="btn btn-outline-danger">Logout</a>
        </div>
    </nav>

    <!-- Sidebar -->
    <div class="sidebar">
        <a href="#dashboard">🏠 Dashboard</a>
        <a href="#users">👥 Users</a>
        <a href="#workers">🔧 Workers</a>
        <a href="#wallets">💰 Wallets</a>
        <a href="#bookings">📦 Bookings</a>
        <a href="#payments">💳 Payments</a>
    </div>

    <!-- Main Content -->
    <div class="content">

        <!-- Dashboard -->
        <section id="dashboard" class="mb-5">
            <h3>Dashboard Overview</h3>
            <div class="row g-4 mt-2">
                <div class="col-md-3"><div class="card text-center p-3"><h6>Total Users</h6><h3><asp:Literal ID="lUsers" runat="server" /></h3></div></div>
                <div class="col-md-3"><div class="card text-center p-3"><h6>Total Workers</h6><h3><asp:Literal ID="lWorkers" runat="server" /></h3></div></div>
                <div class="col-md-3"><div class="card text-center p-3"><h6>Total Bookings</h6><h3><asp:Literal ID="lBookings" runat="server" /></h3></div></div>
                <div class="col-md-3"><div class="card text-center p-3"><h6>Total Revenue (₹)</h6><h3><asp:Literal ID="lRevenue" runat="server" /></h3></div></div>
            </div>
        </section>

        <!-- USERS -->
        <section id="users" class="mb-5">
            <h4>Manage Users</h4>
            <asp:GridView ID="gvUsers" runat="server" CssClass="table table-bordered table-hover mt-3"
                AutoGenerateColumns="false" OnRowCommand="GridView_RowCommand">
                <Columns>
                    <asp:BoundField DataField="UserID" HeaderText="UserID" />
                    <asp:BoundField DataField="Username" HeaderText="Username" />
                    <asp:BoundField DataField="Email" HeaderText="Email" />
                    <asp:BoundField DataField="PhoneNumber" HeaderText="Phone" />
                    <asp:TemplateField HeaderText="Action">
                        <ItemTemplate>
                            <asp:LinkButton ID="btnEditUser" runat="server"
                                CommandName="EditUser" CommandArgument='<%# Eval("UserID") %>'
                                CssClass="btn btn-sm btn-info me-2">Edit</asp:LinkButton>

                            <a href='?blockUser=<%# Eval("UserID") %>' onclick="return confirmAction('Block this user?');" class="btn btn-sm btn-warning me-2">Block</a>
                            <a href='?unblockUser=<%# Eval("UserID") %>' onclick="return confirmAction('Unblock this user?');" class="btn btn-sm btn-success me-2">Unblock</a>
                            <a href='?deleteUser=<%# Eval("UserID") %>' onclick="return confirmAction('Delete this user permanently?');" class="btn btn-sm btn-danger">Delete</a>
                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>
            </asp:GridView>
        </section>

        <!-- WORKERS -->
        <section id="workers" class="mb-5">
            <h4>Manage Workers</h4>
            <asp:GridView ID="gvWorkers" runat="server" CssClass="table table-bordered table-striped mt-3"
                AutoGenerateColumns="false" OnRowCommand="GridView_RowCommand">
                <Columns>
                    <asp:BoundField DataField="WorkerID" HeaderText="WorkerID" />
                    <asp:BoundField DataField="FullName" HeaderText="Name" />
                    <asp:BoundField DataField="Email" HeaderText="Email" />
                    <asp:BoundField DataField="Skills" HeaderText="Skills" />
                    <asp:BoundField DataField="IsActive" HeaderText="IsActive" />
                    <asp:TemplateField HeaderText="Action">
                        <ItemTemplate>
                            <asp:LinkButton ID="btnEditWorker" runat="server"
                                CommandName="EditWorker" CommandArgument='<%# Eval("WorkerID") %>'
                                CssClass="btn btn-sm btn-info me-2">Edit</asp:LinkButton>

                            <a href='?blockWorker=<%# Eval("WorkerID") %>' onclick="return confirmAction('Block this worker?');" class="btn btn-sm btn-warning me-2">Block</a>
                            <a href='?unblockWorker=<%# Eval("WorkerID") %>' onclick="return confirmAction('Unblock this worker?');" class="btn btn-sm btn-success me-2">Unblock</a>
                            <a href='?deleteWorker=<%# Eval("WorkerID") %>' onclick="return confirmAction('Delete this worker permanently?');" class="btn btn-sm btn-danger">Delete</a>
                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>
            </asp:GridView>
        </section>

       

        <!-- BOOKINGS -->
        <section id="bookings" class="mb-5">
            <h4>Bookings</h4>
            <asp:GridView ID="gvBookings" runat="server" CssClass="table table-bordered table-striped mt-3"
                AutoGenerateColumns="false" OnRowCommand="GridView_RowCommand">
                <Columns>
                    <asp:BoundField DataField="BookingID" HeaderText="BookingID" />
                    <asp:BoundField DataField="UserName" HeaderText="User" />
                    <asp:BoundField DataField="ServiceName" HeaderText="Service" />
                    <asp:BoundField DataField="WorkerName" HeaderText="Worker" />
                    <asp:BoundField DataField="TotalAmount" HeaderText="Amount" />
                    <asp:BoundField DataField="ServiceStatus" HeaderText="Status" />
                    <asp:TemplateField HeaderText="Action">
                        <ItemTemplate>
                            <asp:LinkButton ID="btnEditBooking" runat="server"
                                CommandName="EditBooking" CommandArgument='<%# Eval("BookingID") %>'
                                CssClass="btn btn-sm btn-info me-2">Edit</asp:LinkButton>

                            <a href='?blockBooking=<%# Eval("BookingID") %>' class="btn btn-sm btn-warning me-2">Block</a>
                            <a href='?unblockBooking=<%# Eval("BookingID") %>' class="btn btn-sm btn-success">Unblock</a>
                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>
            </asp:GridView>
        </section>

        <!-- PAYMENTS -->
        <section id="payments" class="mb-5">
            <h4>Payments</h4>
            <asp:GridView ID="gvPayments" runat="server" CssClass="table table-bordered table-hover mt-3"
                AutoGenerateColumns="false" OnRowCommand="GridView_RowCommand">
                <Columns>
                    <asp:BoundField DataField="PaymentId" HeaderText="PaymentId" />
                    <asp:BoundField DataField="BookingId" HeaderText="BookingID" />
                    <asp:BoundField DataField="Amount" HeaderText="Amount" />
                    <asp:BoundField DataField="PaymentDate" HeaderText="Date" />
                    <asp:BoundField DataField="Status" HeaderText="Status" />
                    <asp:TemplateField HeaderText="Action">
                        <ItemTemplate>
                            <asp:LinkButton ID="btnEditPayment" runat="server"
                                CommandName="EditPayment" CommandArgument='<%# Eval("PaymentId") %>'
                                CssClass="btn btn-sm btn-info me-2">Edit</asp:LinkButton>

                            <a href='?blockPayment=<%# Eval("PaymentId") %>' class="btn btn-sm btn-warning me-2">Block</a>
                            <a href='?unblockPayment=<%# Eval("PaymentId") %>' class="btn btn-sm btn-success">Unblock</a>
                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>
            </asp:GridView>
        </section>

         <!-- WALLETS -->
 <section id="wallets" class="mb-5">
     <h4>Wallets</h4>
     <asp:GridView ID="gvWallets" runat="server" CssClass="table table-bordered table-hover mt-3"
         AutoGenerateColumns="false" OnRowCommand="GridView_RowCommand">
         <Columns>
             <asp:BoundField DataField="WorkerID" HeaderText="WorkerID" />
             <asp:BoundField DataField="Balance" HeaderText="Balance (₹)" />
             <asp:BoundField DataField="LastUpdated" HeaderText="Last Updated" />
             <asp:TemplateField HeaderText="Action">
                 <ItemTemplate>
                     <asp:LinkButton ID="btnEditWallet" runat="server"
                         CommandName="EditWallet" CommandArgument='<%# Eval("WorkerID") %>'
                         CssClass="btn btn-sm btn-info me-2">Edit</asp:LinkButton>

                     <a href='?blockWallet=<%# Eval("WorkerID") %>' class="btn btn-sm btn-warning me-2">Block</a>
                     <a href='?unblockWallet=<%# Eval("WorkerID") %>' class="btn btn-sm btn-success">Unblock</a>
                 </ItemTemplate>
             </asp:TemplateField>
         </Columns>
     </asp:GridView>
 </section>
    </div>

    <!-- Edit Modal -->
    <div class="modal fade" id="editModal" tabindex="-1" aria-labelledby="editModalLabel" aria-hidden="true">
      <div class="modal-dialog">
        <div class="modal-content">
          <div class="modal-header bg-primary text-white">
            <h5 class="modal-title" id="editModalLabel">Edit Record</h5>
            <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
          </div>
          <div class="modal-body">
            <asp:HiddenField ID="editType" runat="server" />
            <asp:HiddenField ID="editId" runat="server" />
            <asp:TextBox ID="txtEditField1" runat="server" CssClass="form-control mb-2" Placeholder="Field 1"></asp:TextBox>
            <asp:TextBox ID="txtEditField2" runat="server" CssClass="form-control mb-2" Placeholder="Field 2"></asp:TextBox>
            <asp:TextBox ID="txtEditField3" runat="server" CssClass="form-control mb-2" Placeholder="Field 3"></asp:TextBox>
          </div>
          <div class="modal-footer">
            <asp:Button ID="btnSaveEdit" runat="server" Text="Save Changes" CssClass="btn btn-success" OnClick="btnSaveEdit_Click" />
            <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Close</button>
          </div>
        </div>
      </div>
    </div>

</form>
</body>
</html>
