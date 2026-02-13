<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Contact.aspx.cs" Inherits="serviceprovide_project_.Contact1" %>

<!DOCTYPE html>
<html lang="en">
<head runat="server">
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Contact Us - Home Services</title>
    <link rel="stylesheet" href="css/style.css" />
    <link rel="stylesheet" href="css/CStyle.css" />
    <link rel="stylesheet" href="css/Site.css">
</head>
<body>
    <form id="form1" runat="server">
        
        <!-- ✅ Navbar -->
        <nav>
            <div class="logo">
                <img src="images/logo.png" alt="Home Services logo" />
                Home Services
            </div>
            <ul>
                <li><a href="Userpage.aspx">Home</a></li>
                <li><a href="Services.aspx">Services</a></li>
                <li><a href="About_us.aspx">About Us</a></li>
<!--                <li><a href="Contact.aspx" class="active"</a></li> -->
            </ul>
        </nav>

        <!-- ✅ Contact Form -->
        <div class="contact-wrapper" id="contact">
            <h1>Contact Us</h1>
            <p class="lead">Have a question or want to book a service? Fill out the form below.</p>

            <asp:ValidationSummary ID="ValidationSummary1" runat="server" CssClass="validation-summary" />

            <div class="form-row">
                <label for="txtName">Full Name</label>
                <asp:TextBox ID="txtName" runat="server" CssClass="input" placeholder="Enter your full name"></asp:TextBox>
                <asp:RequiredFieldValidator ID="rfvName" runat="server"
                    ControlToValidate="txtName" ErrorMessage="Name is required." CssClass="field-error" />
            </div>

            <div class="form-row">
                <label for="txtEmail">Email Address</label>
                <asp:TextBox ID="txtEmail" runat="server" CssClass="input" placeholder="Enter your email"></asp:TextBox>
                <asp:RequiredFieldValidator ID="rfvEmail" runat="server"
                    ControlToValidate="txtEmail" ErrorMessage="Email is required." CssClass="field-error" />
                <asp:RegularExpressionValidator ID="revEmail" runat="server"
                    ControlToValidate="txtEmail" ErrorMessage="Enter valid email"
                    ValidationExpression="^\S+@\S+\.\S+$" CssClass="field-error" />
            </div>

            <div class="form-row">
                <label for="txtPhone">Phone Number</label>
                <asp:TextBox ID="txtPhone" runat="server" CssClass="input" placeholder="Enter your phone"></asp:TextBox>
                <asp:RequiredFieldValidator ID="rfvPhone" runat="server"
                    ControlToValidate="txtPhone" ErrorMessage="Phone is required." CssClass="field-error" />
            </div>

            <div class="form-row">
                <label for="ddlService">Service Type</label>
                <asp:DropDownList ID="ddlService" runat="server" CssClass="input">
                    <asp:ListItem Value="">-- Select a service --</asp:ListItem>
                    <asp:ListItem>Electrician - Installation</asp:ListItem>
                    <asp:ListItem>Electrician - Repair</asp:ListItem>
                    <asp:ListItem>Gardening</asp:ListItem>
                    <asp:ListItem>Cleaning</asp:ListItem>
                    <asp:ListItem>AC Service</asp:ListItem>
                    <asp:ListItem>Other</asp:ListItem>
                </asp:DropDownList>
                <asp:RequiredFieldValidator ID="rfvService" runat="server"
                    ControlToValidate="ddlService" InitialValue=""
                    ErrorMessage="Select a service" CssClass="field-error" />
            </div>

            <div class="form-row">
                <label for="txtDate">Preferred Date</label>
                <asp:TextBox ID="txtDate" runat="server" CssClass="input" TextMode="Date"></asp:TextBox>
            </div>

            <div class="form-row">
                <label for="txtAddress">Address</label>
                <asp:TextBox ID="txtAddress" runat="server" CssClass="input" TextMode="MultiLine" Rows="3"></asp:TextBox>
            </div>

            <div class="form-row">
                <label for="txtMessage">Message / Details</label>
                <asp:TextBox ID="txtMessage" runat="server" CssClass="input" TextMode="MultiLine" Rows="6"></asp:TextBox>
                <asp:RequiredFieldValidator ID="rfvMessage" runat="server"
                    ControlToValidate="txtMessage" ErrorMessage="Message required" CssClass="field-error" />
            </div>

            <div class="form-actions">
                <asp:Button ID="btnSubmit" runat="server" Text="Send Message" CssClass="btn" OnClick="btnSubmit_Click" />
                <asp:Button ID="btnClear" runat="server" Text="Clear" CssClass="btn btn-secondary" OnClick="btnClear_Click" CausesValidation="false" />
            </div>
        </div>
    

  <!-- Footer -->
 <footer>
     
           <div class="container">
               <div class="footer-content">
                   <div class="footer-column">
                       <h3>ServiceHub</h3>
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
                       <li><a href="#">Services</a></li>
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
               <p>&copy; 2023 ServiceHub. All rights reserved.</p>
           </div>
       </div>  
   </footer>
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
