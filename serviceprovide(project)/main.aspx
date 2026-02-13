    <%@ Page Language="C#" AutoEventWireup="true" CodeFile="main.aspx.cs" Inherits="serviceprovide_project_.main" %>

<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Home Services</title>
<link rel="stylesheet" href="css/style.css" />
<link rel="stylesheet" href="css/Site.css" />

   <style>
       *{
    margin: 0;
    padding: 0;
    box-sizing: border-box;
    font-family: 'Segoe UI', sans-serif;
  }
   </style>
</head>
<body>

    <form id="form1" runat="server">

  <!-- Navbar -->
  <nav>
    <div class="logo">
        <img src="images/logo.png" alt="Home Services logo">
        Home Services
            
    </div>
    <ul class="nav-links>
      <li><a href=">Home</a></li>
      <li><a href="services">Services</a></li>

       <li><a href="Contact.aspx">Contect</a></li>
 
 
        <!-- Trigger Buttons -->
<asp:Button ID="btnUserLogin" runat="server" Text="User" CssClass="btn" OnClientClick="openModal('userLoginModal'); return false;" />
<asp:Button ID="btnWorkerLogin" runat="server" Text="Worker" CssClass="btn" OnClientClick="openModal('workerLoginModal'); return false;" />

<!-- User Login Modal -->
<div id="userLoginModal" class="modal">
  <div class="modal-content">
    <span class="close" onclick="closeModal('userLoginModal')">&times;</span>
    <h2>User Login</h2>
    <asp:TextBox ID="txtUserName" runat="server" CssClass="input" Placeholder="Username"></asp:TextBox><br />
    <asp:TextBox ID="txtUserPassword" runat="server" CssClass="input" TextMode="Password" Placeholder="Password"></asp:TextBox><br />
    <asp:Button ID="btnUserSubmit" runat="server" Text="Login" CssClass="btn" OnClick="btnUserSubmit_Click"/>
      <asp:Button ID="btn_U_R" runat="server" Text="Register" CssClass="btn"  OnClientClick="openModal('userRegisterModal'); return false;" />
  </div>
</div>

<!-- Worker Login Modal -->
<div id="workerLoginModal" class="modal">
  <div class="modal-content">
    <span class="close" onclick="closeModal('workerLoginModal')">&times;</span>
    <h2>Worker Login</h2>
    <asp:TextBox ID="txtWorkerName" runat="server" CssClass="input" Placeholder="Username"></asp:TextBox><br />
    <asp:TextBox ID="txtWorkerPassword" runat="server" CssClass="input" TextMode="Password" Placeholder="Password"></asp:TextBox><br />
    <asp:Button ID="btnWorkerSubmit" runat="server" Text="Login" CssClass="btn" OnClick="btnWorkerSubmit_Click" />
    <asp:Button ID="btn_W_R" runat="server" Text="Register" CssClass="btn"  OnClientClick="openModal('workerRegisterModal'); return false;"/>

  </div>
</div>

<!-- User Register Modal -->
<div id="userRegisterModal" class="modal">
  <div class="modal-content">
    <span class="close" onclick="closeModal('userRegisterModal')">&times;</span>
    <h2>User Register</h2>
    <asp:TextBox ID="txtUserRegName" runat="server" CssClass="input" Placeholder="Full Name"></asp:TextBox><br />
    <asp:TextBox ID="txtUserRegEmail" runat="server" CssClass="input" Placeholder="Email"></asp:TextBox><br />
    <asp:TextBox ID="txtUserRegPassword" runat="server" CssClass="input" TextMode="Password" Placeholder="Password"></asp:TextBox><br />
    <asp:Button ID="btnUserRegister" runat="server" Text="Register" CssClass="btn" OnClick="btnUserRegister_Click" />
  </div>
</div>


        <!-- Worker Register Modal -->
<div id="workerRegisterModal" class="modal">
  <div class="modal-content">
    <span class="close" onclick="closeModal('workerRegisterModal')">&times;</span>
    <h2>Worker Register</h2>
    <asp:TextBox ID="txtWorkerRegName" runat="server" CssClass="input" Placeholder="Full Name"></asp:TextBox><br />
    <asp:TextBox ID="txtWorkerRegEmail" runat="server" CssClass="input" Placeholder="Email"></asp:TextBox><br />
   <!-- <asp:TextBox ID="txtWorkerRegSkill" runat="server" CssClass="input" Placeholder="Skill (Plumber, Electrician, etc.)"></asp:TextBox><br /> -->
    <asp:TextBox ID="txtWorkerRegPassword" runat="server" CssClass="input" TextMode="Password" Placeholder="Password"></asp:TextBox><br />
    <asp:Button ID="btnWorkerRegister" runat="server" Text="Register" CssClass="btn" OnClick="btnWorkerRegister_Click" />
  </div>
</div>
            


<!--      <li><a href="worker-login.html">Worker Login</a></li>-->
    </ul>
  </nav>

  <!-- Hero -->
  <!-- <section class="hero">
  
  </section>  -->
  <section class="hero">
    <div>
    <div class="hero-content">
      <div class="hero-text">
        <h1>One tap for every fix</h1>
        <p>Book trusted professionals for all your home needs</p>
        <!-- <button>Book Now</button> -->
      <div>
      <div class="hero-img">
        <img src="images/Electricians.png" alt="Electrical">
        <img src="images/Gardner.png" alt="AC Repair">
        <img src="images/ac-service.jpg" alt="AC Repair">
        <img src="images/sofa-cleaning.jpg" alt="Sofa Cleaning">
        <img src="images/painting.jpg" alt="Painting">
        </div>
      </div>
    </div>
    </div>
    </div>

  </section>
  
        <div class="feature-container">
    
    <div class="feature-card">
        <div class="feature-icon">
            <img src="https://cdn-icons-png.flaticon.com/512/535/535234.png" width="35" />

<!--            <img src="icons/shield.png" alt="Verified">  -->
        </div>
        <h3>Verified Professionals</h3>
        <p>All service providers are background verified and highly skilled</p>
    </div>

    <div class="feature-card">
        <div class="feature-icon">
          <!--  <img src="icons/clock.png" alt="Quick Booking">  -->
            <img src="https://cdn-icons-png.flaticon.com/512/2088/2088617.png" width="35" />

        </div>
        <h3>Quick Booking</h3>
        <p>Book services in minutes with flexible scheduling options</p>
    </div>

    <div class="feature-card">
        <div class="feature-icon">
         <!--   <img src="icons/star.png" alt="Quality Assured"> -->
            <img src="https://cdn-icons-png.flaticon.com/512/1828/1828884.png" width="35" />

        </div>
        <h3>Quality Assured</h3>
        <p>Rated by customers, guaranteed quality service delivery</p>
    </div>

</div>


  <!-- Services -->
  <section id="services" class="services">
    <h2>Our Services</h2>
    <div class="grid">
      <div class="card">
        <img src="images/home-cleaning.jpg" alt="Home Cleaning">
        <div class="card-content">
          <h3>Home Cleaning</h3>
          <p>₹499</p>
          <button>Book Now</button>
        </div>
      </div>
      <div class="card">
        <img src="images/ac-service.jpg" alt="AC Service">
        <div class="card-content">
          <h3>AC Repair & Cleaning</h3>
          <p>₹599</p>
          <button>Book Now</button>
        </div>
      </div>
      <div class="card">
        <img src="images/fan-repair.jpg" alt="Fan Repair">
        <div class="card-content">
          <h3>Fan Installation & Repair</h3>
          <p>₹199</p>
          <button>Book Now</button>
        </div>
      </div>
      <div class="card">
            <img src="images/carpenter.jpg" alt="Carpentry">
        <div class="card-content">
          <h3>Carpentry</h3>
          <p>₹700</p>
          <button>Book Now</button>
        </div>
      </div>
      <div class="card">
        <img src="images/painting.jpg" alt="Painting">
        <div class="card-content">
          <h3>Painting</h3>
          <p>₹699</p>
          <button>Book Now</button>
        </div>
      </div>
      <div class="card">
        <img src="images/sofa-cleaning.jpg" alt="Sofa Cleaning">
        <div class="card-content">
          <h3>Sofa Cleaning & Repair</h3>
          <p>₹399</p>
          <button>Book Now</button>
        </div>
      </div>
    </div>
  </section>

  <!-- Footer -->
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

    <!-- <p>© 2025 Home Services. All rights reserved.</p> -->
 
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

