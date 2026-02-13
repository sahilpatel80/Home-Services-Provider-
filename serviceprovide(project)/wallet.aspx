<%@ Page Language="C#" AutoEventWireup="true" CodeFile="wallet.aspx.cs" Inherits="serviceprovide_project_.wallet" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>My Wallet | Worker</title>
    <link rel="stylesheet" href="css/style.css" />
     <link rel="stylesheet" href="css/workermain.css" />
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">

    <style>
        body {
            background-color: #f8f9fa;
            font-family: 'Segoe UI', sans-serif;
        }

        .wallet-container {
            max-width: 600px;
            margin: 60px auto;
            background: white;
            padding: 30px;
            border-radius: 12px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.1);
        }

        h2 {
            text-align: center;
            color: #007bff;
        }

        .balance-box {
            background: #007bff;
            color: white;
            border-radius: 10px;
            padding: 20px;
            text-align: center;
            margin-bottom: 30px;
        }

        .balance-amount {
            font-size: 32px;
            font-weight: bold;
        }

        .withdraw-section input {
            width: 100%;
            padding: 10px;
            border: 1px solid #ccc;
            border-radius: 6px;
            margin-bottom: 10px;
        }

        .btn {
            background-color: #007bff;
            color: white;
            border: none;
            padding: 10px 16px;
            border-radius: 6px;
            cursor: pointer;
            width: 100%;
        }

        .btn:hover {
            background-color: #0056b3;
        }

        .withdraw-history {
            margin-top: 30px;
        }

        .withdraw-item {
            border-bottom: 1px solid #eee;
            padding: 10px 0;
            display: flex;
            justify-content: space-between;
        }

        .status-pending { color: #f39c12; }
        .status-approved { color: #28a745; }
        .status-rejected { color: #dc3545; }

        .message {
            text-align: center;
            margin-top: 10px;
            font-weight: bold;
        }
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

        <aside id="notificationPanel">
            </aside>
        <div class="wallet-container">
            <h2>My Wallet</h2>

            <div class="balance-box">
                <p>Available Balance</p>
                <asp:Label ID="lblBalance" runat="server" CssClass="balance-amount" Text="₹ 0.00"></asp:Label>
            </div>

            <div class="withdraw-section">
                <asp:TextBox ID="txtAmount" runat="server" Placeholder="Enter amount to withdraw"></asp:TextBox>
                <asp:TextBox ID="txtAccountNumber" runat="server" Placeholder="Enter Bank Account Number / UPI ID"></asp:TextBox>
                <asp:Button ID="btnWithdraw" runat="server" Text="Withdraw" CssClass="btn" OnClick="btnWithdraw_Click" />
                <asp:Label ID="lblMessage" runat="server" CssClass="message" />
            </div>

            <div class="withdraw-history">
                <h3>Recent Withdrawals</h3>
                <asp:Repeater ID="rptWithdraws" runat="server">
                    <ItemTemplate>
                        <div class="withdraw-item">
                            <span><%# Eval("RequestDate") %></span>
                            <span>₹ <%# Eval("Amount") %></span>
                            <span class='<%# "status-" + Eval("Status").ToString().ToLower() %>'>
                                <%# Eval("Status") %>
                            </span>
                        </div>
                    </ItemTemplate>
                    <AlternatingItemTemplate>
                        <div class="withdraw-item" style="background:#f9f9f9;">
                            <span><%# Eval("RequestDate") %></span>
                            <span>₹ <%# Eval("Amount") %></span>
                            <span class='<%# "status-" + Eval("Status").ToString().ToLower() %>'>
                                <%# Eval("Status") %>
                            </span>
                        </div>
                    </AlternatingItemTemplate>
                </asp:Repeater>
            </div>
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
