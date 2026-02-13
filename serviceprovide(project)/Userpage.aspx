<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Userpage.aspx.cs" Inherits="serviceprovide_project_.Userpage" %>

<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Home Services - User Page</title>
     <link rel="stylesheet" href="css/style.css">
    <link rel="stylesheet" href="css/Site.css">

  <!-- Font Awesome for icons -->
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">

  <style>
    * {
      margin: 0;
      padding: 0;
      box-sizing: border-box;
      font-family: 'Segoe UI', sans-serif;
    }

    body {
      background-color: #f9fafb;
      color: #333;
    }


   
    .category {
      margin: 60px auto;
      width: 90%;
    }
    .category h2 {
      font-size: 26px;
      margin-bottom: 20px;
      color: #333;
      border-left: 5px solid #0078d7;
      padding-left: 10px;
    }
    .service-grid {
      display: grid;
      grid-template-columns: repeat(auto-fill, minmax(250px, 1fr));
      gap: 20px;
    }
    .service-card {
      background: #fff;
      border-radius: 10px;
      overflow: hidden;
      box-shadow: 0 3px 8px rgba(0,0,0,0.1);
      transition: transform 0.2s;
    }
    .service-card:hover {
      transform: scale(1.03);
    }
    .service-card img {
      width: 100%;
      height: 160px;
      object-fit: cover;
    }
    .service-card .details {
      padding: 15px;
      text-align: center;
    }
    .service-card h3 {
      margin-bottom: 5px;
      color: #222;
    }
    .service-card p {
      margin-bottom: 10px;
      font-weight: bold;
      color: #444;
    }
    .service-card button {
      background-color: #0078d7;
      color: white;
      border: none;
      padding: 8px 16px;
      border-radius: 6px;
      cursor: pointer;
      transition: background 0.2s;
    }
    .service-card button:hover {
      background-color: #005fa3;
    }
  
   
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


    <!-- ===== Hero Section ===== -->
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

    <!-- ===== Services ===== -->
    <section id="services" class="services">
      <h2>Our Services</h2>
      <div class="grid">

        <div class="card">
          <img src="images/home-cleaning.jpg" alt="Home Cleaning">
          <div class="card-content">
            <h3>Home Cleaning</h3>
            <p>₹499</p>
             <button type="button" onclick="window.location.href='BookService.aspx?service=Home Cleaning&price=499'">Book Now</button>
          </div>
        </div>

        <div class="card">
          <img src="images/ac-service.jpg" alt="AC Service">
          <div class="card-content">
            <h3>AC Repair & Cleaning</h3>
            <p>₹599</p>
          <button type="button" onclick="window.location.href='BookService.aspx?service=AC Repair & Cleaning&price=599'">Book Now</button>

          </div>
        </div>

        <div class="card">
          <img src="images/fan-repair.jpg" alt="Electrician">
          <div class="card-content">
            <h3>Electrician</h3>
            <p>₹150</p>
          <button type="button" onclick="window.location.href='BookService.aspx?service=Electrician&price=199'">Book Now</button>
          </div>
        </div>

        <div class="card">
          <img src="images/carpenter.jpg" alt="Carpentry">
          <div class="card-content">
            <h3>Carpentry</h3>
            <p>₹700</p>
           <button type="button" onclick="window.location.href='BookService.aspx?service=Carpentry&price=299'">Book Now</button>
          </div>
        </div>

        <div class="card">
          <img src="images/painting.jpg" alt="Painting">
          <div class="card-content">
            <h3>Painting</h3>
            <p>₹699</p>
         <button type="button" onclick="window.location.href='BookService.aspx?service=Painting&price=699'">Book Now</button>

          </div>
        </div>

        <div class="card">
          <img src="images/sofa.jpg" alt="Sofa Cleaning">
          <div class="card-content">
            <h3>Sofa Cleaning & Repair</h3>
            <p>₹399</p>
           <button type="button" onclick="window.location.href='BookService.aspx?service=Sofa Cleaning & Repair&price=399'">Book Now</button>
          </div>
        </div>
      </div>
    </section>

<!--

    <section id="services" class="services">
     
      <div class="category">
        <h2>Electrician Services</h2>
        <div class="service-grid">

          <div class="service-card">
            <img src="images/fan-repair.jpg" alt="Fan Installation">
            <div class="details">
              <h3>Fan Installation & Repair</h3>
              <p>₹199</p>
              <button type="button" onclick="window.location.href='BookService.aspx?service=Fan Installation & Repair&price=199'">Book Now</button>
            </div>
          </div>

          <div class="service-card">
            <img src="images/switchbord.jpg" alt="Wiring Work">
            <div class="details">
              <h3>Wiring & Switchboard Fixing</h3>
              <p>₹299</p>
              <button type="button" onclick="window.location.href='BookService.aspx?service=Wiring & Switchboard Fixing&price=299'">Book Now</button>
            </div>
          </div>

          <div class="service-card">
            <img src="images/light.jpg" alt="Light Fitting">
            <div class="details">
              <h3>Light Fitting & Replacement</h3>
              <p>₹249</p>
              <button type="button" onclick="window.location.href='BookService.aspx?service=Light Fitting & Replacement&price=249'">Book Now</button>
            </div>
          </div>

          <div class="service-card">
            <img src="images/ac-service.jpg" alt="AC Repair">
            <div class="details">
              <h3>AC Repair & Cleaning</h3>
              <p>₹599</p>
              <button type="button" onclick="window.location.href='BookService.aspx?service=AC Repair & Cleaning&price=599'">Book Now</button>
            </div>
          </div>
        </div>
      </div>

   
      <div class="category">
        <h2>Carpentry Services</h2>
        <div class="service-grid">
          <div class="service-card">
            <img src="images/carpenter.jpg" alt="Furniture Repair">
            <div class="details">
              <h3>Furniture Repair</h3>
              <p>₹499</p>
              <button type="button" onclick="window.location.href='BookService.aspx?service=Furniture Repair&price=499'">Book Now</button>
            </div>
          </div>
          <div class="service-card">
            <img src="images/doorrep.jpg" alt="wooden door Repair & Installesion">
            <div class="details">
              <h3>Wooden door Repair & Installesion</h3>
              <p>₹299</p>
              <button type="button" onclick="window.location.href='BookService.aspx?service=Wall Shelf Installation&price=299'">Book Now</button>
            </div>
          </div>
            <div class="service-card">
                <img src="images/doorlockrep.jpg" alt="Repair & Installesion">
            <div class="details">
             <h3>Doorlock Repair</h3>
             <p>₹399</p>
               <button type="button" onclick="window.location.href='BookService.aspx?service=Wall Shelf Installation&price=299'">Book Now</button>
          </div>
        </div>
           <div class="service-card">
           <img src="images/drill&hang.jpg" alt="Repair & Installesion">
           <div class="details">
             <h3>Bathroom holder & hanger installations</h3>
             <p>₹99</p>
             <button type="button" onclick="window.location.href='BookService.aspx?service=Wall Shelf Installation&price=299'">Book Now</button>
           </div>
         </div>
        </div>
      </div>


      <div class="category">
        <h2>Plumbing Services</h2>
        <div class="service-grid">
          <div class="service-card">
            <img src="images/watertanck.jpg" alt="Leakage Fix">
            <div class="details">
              <h3>Watertanck Installestion & Leakage Fix</h3>
              <p>₹249</p>
              <button type="button" onclick="window.location.href='BookService.aspx?service=Tap & Leakage Fix&price=249'">Book Now</button>
            </div>
          </div>
          <div class="service-card">
            <img src="images/shower.jpg" alt="Geyser Installation">
            <div class="details">
              <h3>Shower Installation</h3>
              <p>₹349</p>
              <button type="button" onclick="window.location.href='BookService.aspx?service=Geyser Installation&price=349'">Book Now</button>
            </div>
          </div>
            <div class="service-card">
          <img src="images/tap.jpg" alt="Geyser Installation">
          <div class="details">
            <h3>Tap Installation</h3>
            <p>₹349</p>
            <button type="button" onclick="window.location.href='BookService.aspx?service=Geyser Installation&price=349'">Book Now</button>
          </div>
        </div>
            <div class="service-card">
          <img src="images/pipline.jpg" alt="Geyser Installation">
          <div class="details">
            <h3>Pipline Installation & Leakage Fix</h3>
            <p>₹349</p>
            <button type="button" onclick="window.location.href='BookService.aspx?service=Geyser Installation&price=349'">Book Now</button>
          </div>
        </div>
        </div>
      </div>

  
      <div class="category">
        <h2>Home Cleaning</h2>
        <div class="service-grid">
          <div class="service-card">
            <img src="images/home-cleaning.jpg" alt="House Cleaning">
            <div class="details">
              <h3>Full Home Cleaning</h3>
              <p>₹499</p>
              <button type="button" onclick="window.location.href='BookService.aspx?service=Full Home Cleaning&price=499'">Book Now</button>
            </div>
          </div>
          <div class="service-card">
            <img src="images/sofa.jpg" alt="Sofa Cleaning">
            <div class="details">
              <h3>Sofa Cleaning</h3>
              <p>₹259</p>
              <button type="button" onclick="window.location.href='BookService.aspx?service=Sofa Cleaning&price=299'">Book Now</button>
            </div>
          </div>
            <div class="service-card">
           <img src="images/bedroom.jpg" alt="Cleaning">
           <div class="details">
             <h3>Bedroom Cleaning</h3>
             <p>₹150</p>
             <button type="button" onclick="window.location.href='BookService.aspx?service=Sofa Cleaning&price=299'">Book Now</button>
           </div>
         </div>
           <div class="service-card">
           <img src="images/kitchen.jpg" alt=" Cleaning">
           <div class="details">
             <h3>Fitching Cleaning</h3>
             <p>₹100</p>
             <button type="button" onclick="window.location.href='BookService.aspx?service=Sofa Cleaning&price=299'">Book Now</button>
           </div>
         </div>
        </div>
      </div>

 
      <div class="category">
        <h2>Gardening Services</h2>
        <div class="service-grid">
          <div class="service-card">
            <img src="images/Gardner.png" alt="Lawn Maintenance">
            <div class="details">
              <h3>Lawn Maintenance</h3>
              <p>₹499</p>
              <button type="button" onclick="window.location.href='BookService.aspx?service=Lawn Maintenance&price=499'">Book Now</button>
            </div>
          </div>
          <div class="service-card">
            <img src="images/planting.jpg" alt="Planting">
            <div class="details">
              <h3>Planting & Fertilizing</h3>
              <p>₹299</p>
              <button type="button" onclick="window.location.href='BookService.aspx?service=Planting & Fertilizing&price=299'">Book Now</button>
            </div>
          </div>
        </div>
      </div>

    </section>

      -->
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

  <!-- ===== JS for Dropdown ===== -->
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
