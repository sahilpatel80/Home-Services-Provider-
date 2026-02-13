<%@ Page Language="C#" AutoEventWireup="true" CodeFile="WorkerBookings.aspx.cs" Inherits="serviceprovide_project_.WorkerBookings" %>

<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>Worker Bookings | Home Services</title>
    <link rel="stylesheet" href="css/style.css">
        <link rel="stylesheet" href="css/workermain.css">
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">

  <style>

    .container {
      max-width: 1000px;
      margin: 40px auto;
      background: #fff;
      padding: 25px;
      border-radius: 12px;
      box-shadow: 0 4px 15px rgba(0,0,0,0.1);
    }

    h2 {
      color: #111827;
      margin-bottom: 20px;
    }

    .pill {
      padding: 6px 10px;
      border-radius: 20px;
      font-size: 13px;
      display: inline-block;
      font-weight: bold;
      text-transform: capitalize;
    }

    .pending {
      background: #fff7ed;
      color: #b45309;
      border: 1px solid #fb923c;
    }

    .accepted {
      background: #ecfdf5;
      color: #065f46;
      border: 1px solid #34d399;
    }

    .rejected {
      background: #fef2f2;
      color: #991b1b;
      border: 1px solid #fca5a5;
    }

    .grid {
      width: 100%;
      border-collapse: collapse;
    }

    .grid th, .grid td {
      padding: 10px;
      border-bottom: 1px solid #e5e7eb;
      text-align: left;
    }

    .grid th {
      background: #f9fafb;
      color: #111827;
    }

    .btn {
      padding: 6px 10px;
      border: none;
      border-radius: 8px;
      cursor: pointer;
      font-weight: bold;
      margin-right: 4px;
      font-size: 13px;
    }

    .btn-accept {
      background: #16a34a;
      color: white;
    }

    .btn-reject {
      background: #dc2626;
      color: white;
    }

    .btn[disabled] {
      opacity: 0.6;
      cursor: not-allowed;
    }

    .logout-btn {
      background: #f87171;
      border: none;
      padding: 6px 10px;
      border-radius: 6px;
      color: white;
      font-weight: bold;
      cursor: pointer;
    }

    .logout-btn:hover {
      background: #dc2626;
    }

    .pill {
    padding: 5px 10px;
    border-radius: 8px;
    color: #fff;
    font-weight: 600;
    display: inline-block;
}
.pill.pending { background-color: #f39c12; }   /* orange */
.pill.accepted { background-color: #3498db; }  /* blue */
.pill.completed { background-color: #2ecc71; } /* green */
.pill.rejected { background-color: #e74c3c; }  /* red */
.pill.paid { background-color: #16a085; }      /* teal */

  </style>
</head>

<body>
  <form id="form1" runat="server">
           <nav>
            <div class="logo">
                <img src="images/logo.png" alt="Home Services logo">
                Worker Dashboard
            </div>
            <ul>
                
                <li><a href="WorkerMain.aspx">Home</a></li>
                <li><a href="WorkerBookings.aspx">Bookings</a></li>
                <li><a href="Contact.aspx">Contact</a></li>
                
               <li class="notification-bell" onclick="toggleNotifications()">
    <i class="fas fa-bell fa-lg"></i>
    <asp:Label ID="lblNotificationCounter" runat="server" CssClass="notification-counter" Text="0"></asp:Label>
</li>

<aside id="notificationPanel">
    <asp:Repeater ID="rptNotifications" runat="server">
        <ItemTemplate>
            <div class='notification-item <%# Eval("Status").ToString()=="Unread" ? "new" : "" %>'>
                <p><%# Eval("Message") %></p>
                <small><%# Convert.ToDateTime(Eval("CreatedAt")).ToString("dd MMM hh:mm tt") %></small>
            </div>
        </ItemTemplate>
    </asp:Repeater>
</aside>

                <li class="user-menu">
    <i class="fa-solid fa-user-circle fa-lg" id="userIcon"></i>
    <div class="dropdown-menu" id="profileMenu">
        <a href="WorkerProfile.aspx"><i class="fa fa-user"></i> My Profile</a>
        <a href="wallet.aspx"><i class="fa fa-wallet"></i> My Wallet</a>
        <a href="Logout.aspx"><i class="fa fa-sign-out-alt"></i> Logout</a>
    </div>
</li>


            </ul>
        </nav>

    <div class="container">
      <h2>Booking Requests</h2>

      <asp:Label ID="lblInfo" runat="server" Font-Bold="true" ForeColor="Green"></asp:Label><br /><br />

      <asp:GridView ID="gvRequests" runat="server" AutoGenerateColumns="False" CssClass="grid"
        OnRowDataBound="gvRequests_RowDataBound"
        OnRowCommand="gvRequests_RowCommand"
        DataKeyNames="BookingID">

        <Columns>
          <asp:BoundField DataField="BookingID" HeaderText="Booking ID" />
          <asp:BoundField DataField="UserName" HeaderText="User" />
            <asp:BoundField DataField="UserAddress" HeaderText="Address" />
          <asp:BoundField DataField="ServiceName" HeaderText="Service" />
          <asp:BoundField DataField="BookingDate" HeaderText="Date" />
          <asp:BoundField DataField="BookingTime" HeaderText="Time" />
          <asp:BoundField DataField="ServicePrice" HeaderText="Price (₹)" />
            
          


          <asp:TemplateField HeaderText="Status">
            <ItemTemplate>
              <asp:Label ID="lblServiceStatus" runat="server" Text='<%# Eval("ServiceStatus") %>' />
            </ItemTemplate>
          </asp:TemplateField>

          <asp:TemplateField HeaderText="Actions">
            <ItemTemplate>
              <asp:Button ID="btnAccept" runat="server" Text="Accept" CssClass="btn btn-accept"
                CommandName="accept" CommandArgument='<%# Eval("BookingID") %>' />
              <asp:Button ID="btnReject" runat="server" Text="Reject" CssClass="btn btn-reject"
                CommandName="reject" CommandArgument='<%# Eval("BookingID") %>' />
            </ItemTemplate>
          </asp:TemplateField>

          <asp:TemplateField HeaderText="Complete Service">
            <ItemTemplate>
              <asp:TextBox ID="txtCode" runat="server" Width="60px" MaxLength="4"
                placeholder="Code" CssClass="input"></asp:TextBox>
              <asp:Button ID="btnComplete" runat="server" Text="Complete"
                CommandName="complete" CommandArgument='<%# Eval("BookingID") %>'
                CssClass="btn btn-accept" />
            </ItemTemplate>
          </asp:TemplateField>

        </Columns>
      </asp:GridView>
    </div>
         <!-- ===== Footer ===== -->
<footer>
  <div class="footer-content">
    <div class="footer-column">
      <h3>HomeServices</h3>
      <p>Your trusted platform for all home services. We connect you with verified professionals for quality service.</p>
      <div class="social-links">
        <a href="#"><i class="fab fa-facebook-f"></i></a>
        <a href="#"><i class="fab fa-twitter"></i></a>
        <a href="#"><i class="fab fa-instagram"></i></a>
        <a href="#"><i class="fab fa-linkedin-in"></i></a>
      </div>
    </div>

    <div class="footer-column">
      <h3>Quick Links</h3>
      <ul>
        <li><a href="#">Home</a></li>
        <li><a href="#services">Services</a></li>
        <li><a href="#">How It Works</a></li>
        <li><a href="#">Providers</a></li>
        <li><a href="#">Contact</a></li>
      </ul>
    </div>

    <div class="footer-column">
      <h3>Services</h3>
      <ul>
        <li><a href="#">Plumbing</a></li>
        <li><a href="#">Electrical</a></li>
        <li><a href="#">Cleaning</a></li>
        <li><a href="#">Carpentry</a></li>
        <li><a href="#">Painting</a></li>
      </ul>
    </div>

    <div class="footer-column">
      <h3>Contact Us</h3>
      <ul>
        <li><i class="fas fa-map-marker-alt"></i> 123 Service St, City</li>
        <li><i class="fas fa-phone"></i> +1 (555) 123-4567</li>
        <li><i class="fas fa-envelope"></i> info@servicehub.com</li>
      </ul>
    </div>
  </div> 

  <div class="copyright">
    <p>&copy; 2025 HomeServices. All rights reserved.</p>
  </div>
</footer>
      <script>
          function toggleNotifications() {
              var panel = document.getElementById('notificationPanel');
              panel.style.display = panel.style.display === "block" ? "none" : "block";
          }

          // --- PROFILE DROPDOWN ---
          const userIcon = document.getElementById("userIcon");
          const profileMenu = document.getElementById("profileMenu");

          userIcon.addEventListener("click", () => {
              profileMenu.classList.toggle("dropdown-active");
          });

          document.addEventListener("click", (e) => {
              if (!userIcon.contains(e.target) && !profileMenu.contains(e.target)) {
                  profileMenu.classList.remove("dropdown-active");
              }
          });
      </script>
  </form>
</body>
</html>
