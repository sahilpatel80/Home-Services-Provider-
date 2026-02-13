<%@ Page Language="C#" AutoEventWireup="true" CodeFile="WorkerMain.aspx.cs" Inherits="serviceprovide_project_.WorkerMain" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Worker Dashboard | Home Services</title>
    <link rel="stylesheet" href="css/style.css">
    <link rel="stylesheet" href="css/Site.css">
    <link rel="stylesheet" href="css/workermain.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">
   
</head>
<body>

    <form id="form1" runat="server">
        
        <asp:ScriptManager runat="server" />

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


        <section class="hero" style="background-color: #f7f7f7; padding: 40px 20px;">
            <div class="hero-content">
                <div class="hero-text">
                    <h2>Welcome <asp:Label ID="lblWorkerName" runat="server" Text="Worker"></asp:Label>!</h2><br />

                    <p>Your Email: <asp:Label ID="lblWorkerEmail" runat="server" Text=""></asp:Label></p>

                    <asp:Label ID="lblWelcomeMessage" runat="server" Text="Your current status: Ready to work." CssClass="status-message"></asp:Label>
                    <br /><br /><br /><br />
                    
                    <asp:HiddenField ID="hfIsActiveStatus" runat="server" />
                    <asp:HiddenField ID="hfNewStatus" runat="server" />
                    <asp:Button ID="btnUpdateStatus" runat="server" OnClick="btnUpdateStatus_Click" style="display:none;" />
                    
                    <label class="switch-container">
                        <span id="leftLabel">Inactive</span>

                        <label class="switch">
                            <input type="checkbox" id="statusToggle" onchange="handleStatusChange()">
                            <span class="slider"></span>
                        </label>

                        <span id="rightLabel">Active</span>
                    </label>

                </div>
                <div class="hero-img">
                    <img src="images/Electricians.png" alt="Worker Icon">
                </div>
            </div>
        </section>

 
   <section id="available-jobs" class="services"> <h2>Available Jobs</h2> </section>    
        
        <section id="my-profile" class="services" style="background-color: #e9e9e9;">
            <h2>My Profile & Skills</h2>
        </section>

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

           window.onload = function () {
               initializeToggle();
           };

           function initializeToggle() {
               var currentStatus = document.getElementById('<%= hfIsActiveStatus.ClientID %>').value;
               var toggle = document.getElementById("statusToggle");

               if (currentStatus === "True") { toggle.checked = true; }
               else { toggle.checked = false; }

               updateLabelStyle();
           }

           function updateLabelStyle() {
               var toggle = document.getElementById("statusToggle");
               var left = document.getElementById("leftLabel");
               var right = document.getElementById("rightLabel");

               if (toggle.checked) {
                   right.style.fontWeight = "700";
                   left.style.fontWeight = "400";
               } else {
                   left.style.fontWeight = "700";
                   right.style.fontWeight = "400";
               }
           }

           function handleStatusChange() {
               updateLabelStyle();

               var toggle = document.getElementById("statusToggle");
               document.getElementById('<%= hfNewStatus.ClientID %>').value = toggle.checked.toString();

        document.getElementById('<%= btnUpdateStatus.ClientID %>').click();
           }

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