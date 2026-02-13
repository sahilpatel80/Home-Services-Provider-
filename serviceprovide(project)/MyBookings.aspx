<%@ Page Language="C#" AutoEventWireup="true" CodeFile="MyBookings.aspx.cs" Inherits="MyBookings" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>My Bookings</title>
             <link rel="stylesheet" href="css/style.css">
    <link rel="stylesheet" href="css/Site.css">

  <!-- Font Awesome for icons -->
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">

    <style>
        body { font-family: Segoe UI, Arial; background: #f3f4f6; margin: 0; padding: 0; }
        .container { max-width: 1000px; margin: 40px auto; background: #fff; padding: 25px; border-radius: 12px; box-shadow: 0 4px 15px rgba(0,0,0,0.1); }
        h2 { margin-bottom: 20px; }
        .pill { padding: 5px 10px; border-radius: 20px; font-size: 12px; display: inline-block; font-weight: bold; text-transform: capitalize; }
        .pending { background: #fff7ed; color: #b45309; border: 1px solid #fb923c; }
        .accepted { background: #ecfdf5; color: #065f46; border: 1px solid #34d399; }
        .rejected { background: #fef2f2; color: #991b1b; border: 1px solid #fca5a5; }
        .completed { background: #e0f2fe; color: #075985; border: 1px solid #38bdf8; }
        .grid { width: 100%; border-collapse: collapse; }
        .grid th, .grid td { padding: 10px; border-bottom: 1px solid #e5e7eb; text-align: left; }
        .btn { padding: 8px 14px; border: none; border-radius: 8px; font-weight: bold; cursor: pointer; }
        .btn-pay { background: #2563eb; color: #fff; }
        .btn-pay[disabled] { opacity: 0.6; cursor: not-allowed; }
        .row-new { background: #f0f9ff; }
       
    </style>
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
<div class="container">
    <h2>My Bookings</h2>
    <asp:Label ID="lblInfo" runat="server" ForeColor="Green" Font-Bold="true"></asp:Label><br /><br />

    <asp:GridView ID="gvBookings" runat="server" AutoGenerateColumns="False" CssClass="grid"
        OnRowDataBound="gvBookings_RowDataBound" OnRowCommand="gvBookings_RowCommand" DataKeyNames="BookingID">

        <Columns>
            <asp:BoundField DataField="ServiceName" HeaderText="Service" />
            <asp:BoundField DataField="WorkerName" HeaderText="Worker" />
            <asp:BoundField DataField="BookingDate" HeaderText="Date" />
            <asp:BoundField DataField="BookingTime" HeaderText="Time" />
            <asp:BoundField DataField="ServicePrice" HeaderText="Price (₹)" />

            <asp:TemplateField HeaderText="Status">
                <ItemTemplate>
                    <asp:Label ID="lblServiceStatus" runat="server" Text='<%# Eval("ServiceStatus") %>'></asp:Label>
                </ItemTemplate>
            </asp:TemplateField>

            <asp:TemplateField HeaderText="Verification Code">
                <ItemTemplate>
                    <asp:Label ID="lblCode" runat="server" Text='<%# GetVerificationCode(Eval("VerificationCode")) %>'></asp:Label>
                </ItemTemplate>
            </asp:TemplateField>

            <asp:TemplateField HeaderText="Payment">
                <ItemTemplate>
                    <asp:Label ID="lblPaymentStatus" runat="server" Text='<%# Eval("PaymentStatus") %>'></asp:Label>
                </ItemTemplate>
            </asp:TemplateField>

            <asp:TemplateField HeaderText="Action">
                <ItemTemplate>
                    <asp:Button ID="btnPay" runat="server" Text="Pay Now" CssClass="btn btn-pay"
                        CommandName="pay" CommandArgument='<%# Eval("BookingID") %>' />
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
