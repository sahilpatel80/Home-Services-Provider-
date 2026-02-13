<%@ Page Language="C#" AutoEventWireup="true" CodeFile="UserProfile.aspx.cs" Inherits="serviceprovide_project_.UserProfile" %>

<!DOCTYPE html>
<html lang="en">
<head runat="server">
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>User Profile - Home Services</title>

  <!-- ✅ Include your shared CSS -->
  <link rel="stylesheet" href="css/style.css" />
    <link rel="stylesheet" href="css/userprofile.css" />

  <!-- Font Awesome -->
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" />
</head>

<body>
  <form id="form1" runat="server" enctype="multipart/form-data">

    <!-- ✅ Same Navbar as Userpage.aspx -->
    <nav>
      <div class="logo">
        <img src="images/logo.png" alt="Logo" />
        Home Services
      </div>

      <ul class="nav-links">
        <li><a href="Userpage.aspx">Home</a></li>
        <li><a href="#services">Services</a></li>
        <li><a href="contact.aspx">Contact</a></li>
      </ul>

      <div class="user-icon" id="userIcon">
        <i class="fa-solid fa-user-circle"></i>
      </div>

      <div class="profile-menu" id="profileMenu">

        <a href="MyBookings.aspx">My Bookings</a>
        <a href="Logout.aspx">Logout</a>
      </div>
    </nav>

    <!-- ✅ Profile Section -->
    <section class="profile-container">
      <img id="profilePreview" runat="server" src="images/user.png" alt="Profile Picture" class="profile-img" />
      
      <div>
        <label for="fileUpload" class="upload-label">Change Photo</label>
        <asp:FileUpload ID="fileUpload" runat="server" accept="image/*" onchange="previewImage(event)" />
      </div>

      <h2>My Profile</h2>

      <div class="profile-details">
        <label>Username</label>
        <asp:TextBox ID="txtUserName" runat="server"></asp:TextBox>

        <label>Email</label>
        <asp:TextBox ID="txtEmail" runat="server"></asp:TextBox>

        <label>Phone</label>
        <asp:TextBox ID="txtPhoneNumber" runat="server"></asp:TextBox>

        <label>Address</label>
        <asp:TextBox ID="txtAddress" runat="server"></asp:TextBox>
      </div>

      <asp:Button ID="btnSave" runat="server" Text="Save Changes" CssClass="btn" OnClick="btnSave_Click" />
      <asp:Button ID="btnCancel" runat="server" Text="Cancel" CssClass="btn" OnClick="btnCancel_Click" />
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

  </form>

  <!-- ✅ JS for dropdown profile menu -->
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

      function previewImage(event) {
          const reader = new FileReader();
          reader.onload = function () {
              document.getElementById('profilePreview').src = reader.result;
          };
          reader.readAsDataURL(event.target.files[0]);
      }
  </script>
</body>
</html>
