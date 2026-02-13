<%@ Page Language="C#" AutoEventWireup="true" CodeFile="BookService.aspx.cs" Inherits="BookService" %>

<!DOCTYPE html>
<html lang="en">
<head runat="server">
    <meta charset="UTF-8" />
    <title>Book Service</title>
         <link rel="stylesheet" href="css/style.css">
    <link rel="stylesheet" href="css/Site.css">

  <!-- Font Awesome for icons -->
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">

    <style>
        body {
            font-family: "Segoe UI", sans-serif;
            background: #f3f4f6;
            margin: 0;
            padding: 0;
        }

        .layout {
            display: flex;
            gap: 25px;
            padding: 40px;
        }

        /* --- LEFT PANEL --- */
        .left-panel {
            width: 38%;
            background: #fff;
            padding: 25px;
            border-radius: 12px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.1);
            overflow-y: auto;
            max-height: 88vh;
        }

        .worker-card {
            display: flex;
            align-items: center;
            gap: 15px;
            padding: 12px;
            margin-bottom: 15px;
            border-radius: 12px;
            border: 1px solid #ddd;
            background: #f9fafb;
            cursor: pointer;
            transition: 0.25s ease;
        }
        .worker-card:hover {
            background: #e8f0ff;
            transform: scale(1.02);
        }
        .worker-photo {
            width: 70px; height: 70px;
            border-radius: 50%;
            border: 3px solid #2563eb;
            object-fit: cover;
        }

        /* --- RIGHT PANEL --- */
        .right-panel {
            width: 58%;
            background: #fff;
            padding: 30px;
            border-radius: 12px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.1);
        }

        .worker-detail-header {
            display: flex;
            align-items: center;
            gap: 25px;
            padding-bottom: 20px;
            border-bottom: 2px solid #eee;
        }

        .worker-detail-header img {
            width: 130px;
            height: 130px;
            border-radius: 50%;
            object-fit: cover;
            border: 4px solid #2563eb;
        }

        .worker-detail-text {
            flex: 1;
        }

        .worker-detail-text h2 {
            margin: 0;
            font-size: 24px;
            color: #111827;
        }

        .worker-detail-text p {
            margin: 4px 0;
            font-size: 15px;
            color: #374151;
        }

        .skill-tag {
            background: #e0ecff;
            color: #1e40af;
            padding: 4px 10px;
            border-radius: 6px;
            margin: 2px;
            font-size: 13px;
            display: inline-block;
        }

        /* --- BOOKING FORM --- */
        .booking-section {
            margin-top: 25px;
        }

        .booking-section h3 {
            font-size: 20px;
            margin-bottom: 15px;
            color: #111827;
        }

        .form-group {
            margin-bottom: 15px;
        }

        label {
            display: block;
            font-weight: 600;
            margin-bottom: 5px;
            color: #374151;
        }

        .input {
            width: 100%;
            padding: 10px;
            border-radius: 8px;
            border: 1px solid #ccc;
            font-size: 15px;
            background: #f9f9f9;
        }

        .btn {
            width: 100%;
            padding: 12px;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            font-weight: bold;
            font-size: 16px;
            margin-top: 10px;
            transition: 0.2s ease;
        }

        .btn-book {
            background: #2563eb;
            color: white;
        }
        .btn-book:hover {
            background: #1e40af;
        }

        /* Message styles */
        .message {
            font-weight: bold;
            margin-bottom: 15px;
            display: block;
        }
    </style>

    <script type="text/javascript">
        // ✅ Worker select trigger
        function selectWorker(workerId) {
            document.getElementById('<%= hiddenWorkerID.ClientID %>').value = workerId;
            document.getElementById('<%= btnSelectWorker.ClientID %>').click();
        }
    </script>
</head>

<body>
<form id="form1" runat="server">
       <!-- ===== Navbar ===== -->
<nav>
  <div class="logo">
    <img src="images/logo.png" alt="Logo">
    Home Services
  </div>

  <ul class="nav-links">
    <li><a href="Userpage.aspx">Home</a></li>
    <li><a href="#services">Services</a></li>
<!--    <li><a href="bookings.aspx">Bookings</a></li>  -->
    <li><a href="contact.aspx">Contact</a></li>
  </ul>

  <!-- User Icon (instead of UserProfile text) -->
  <div class="user-icon" id="userIcon">
    <i class="fa-solid fa-user-circle"></i>
      <asp:Label ID="lblUserName" runat="server" 
           Style="color:black; font-weight:bold; margin-left:10px;"></asp:Label>

  </div>


  <!-- Profile Dropdown Menu -->
      <div class="profile-menu" id="profileMenu">
        <a href="UserProfile.aspx">My Profile</a>
        <a href="MyBookings.aspx">My Bookings</a> 
        <a href="Logout.aspx">Logout</a>
      </div>
</nav>
    <div class="layout">
        <!-- LEFT PANEL -->
        <div class="left-panel">
            <h3>Available Workers</h3>
            <asp:Repeater ID="rptWorkers" runat="server">
                <ItemTemplate>
                    <div class="worker-card" onclick="selectWorker('<%# Eval("WorkerID") %>')">
                        <img src='<%# Eval("Photo") %>' class="worker-photo" />
                        <div>
                            <strong><%# Eval("FullName") %></strong><br />
                            Exp: <%# Eval("Experience") %> yrs
                        </div>
                    </div>
                </ItemTemplate>
            </asp:Repeater>
            <asp:Label ID="lblNoWorker" runat="server" Text="No workers available." ForeColor="Red" Visible="false" />
        </div>

        <!-- RIGHT PANEL -->
        <div class="right-panel">
            <asp:Label ID="lblMessage" runat="server" CssClass="message" ForeColor="Green"></asp:Label>

            <!-- Worker Details -->
            <div id="workerDetailBox" runat="server" visible="false">
                <div class="worker-detail-header">
                    <asp:Image ID="imgWorkerPhoto" runat="server" ImageUrl="images/defaultworker.png" />
                    <div class="worker-detail-text">
                        <h2><asp:Label ID="lblWorkerName" runat="server" Text="-" /></h2>
                        <p><b>Experience:</b> <asp:Label ID="lblWorkerExp" runat="server" Text="-" /></p>
                        <p><b>Location:</b> <asp:Label ID="lblWorkerLocation" runat="server" Text="-" /></p>
                        <p><b>Skills:</b> <asp:Label ID="lblWorkerSkills" runat="server" Text="-" /></p>
                    </div>
                </div>
            </div>

            <!-- Booking Form -->
            <div class="booking-section">
                <h3>Book This Service</h3>
                <div class="form-group">
                    <label>Date</label>
                    <asp:TextBox ID="txtDate" runat="server" CssClass="input" TextMode="Date" />
                </div>

                <div class="form-group">
                    <label>Time</label>
                    <asp:TextBox ID="txtTime" runat="server" CssClass="input" TextMode="Time" />
                </div>

                <div class="form-group">
                    <label>Service</label>
                    <asp:TextBox ID="txtService" runat="server" CssClass="input" ReadOnly="true" />
                </div>

                <div class="form-group">
                    <label>Price (₹)</label>
                    <asp:TextBox ID="txtPrice" runat="server" CssClass="input" ReadOnly="true" />
                </div>
                 <asp:Button ID="btnBook" runat="server" Text="Send Booking Request"
                            CssClass="btn btn-book" OnClick="btnBook_Click" />

            </div>

            <!-- Hidden Triggers -->
            <asp:HiddenField ID="hiddenWorkerID" runat="server" />
          

            <asp:Button ID="btnSelectWorker" runat="server" OnClick="btnSelectWorker_Click" Style="display:none;" />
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

</form>
    <script>
        const userIcon = document.getElementById("userIcon");
        const profileMenu = document.getElementById("profileMenu");

        userIcon.addEventListener("click", () => {
            profileMenu.classList.toggle("profile-active");
        });

        document.addEventListener("click", (e) => {
            if (!userIcon.contains(e.target) && !profileMenu.contains(e.target)) {
                profileMenu.classList.remove("profile-active");
            }
        });
    </script>
</body>
</html>
