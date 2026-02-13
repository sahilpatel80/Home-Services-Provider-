<%@ Page Language="C#" AutoEventWireup="true" CodeFile="WorkerProfile.aspx.cs" Inherits="serviceprovide_project_.WorkerProfile" %>

<!DOCTYPE html>
<html>
<head>
    <title>Worker Profile</title>
     <link rel="stylesheet" href="css/style.css">
    <link rel="stylesheet" href="css/workermain.css">
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">

    <style>
        body {
            background: #f3f4f6;
            font-family: Arial;
        }

        .profile-container {
            max-width: 750px;
            margin: 40px auto;
           
            background: #fff;
            padding: 30px;
            border-radius: 12px;
            box-shadow: 0px 6px 15px rgba(0,0,0,0.1);
        }

        .profile-header {
            display: flex;
            gap: 25px;
            align-items: center;
            margin-bottom: 20px;
        }

        .profile-header img {
            width: 120px;
            height: 120px;
            border-radius: 12px;
            object-fit: cover;
            border: 3px solid #ddd;
        }

        .profile-info h2 {
            margin: 0;
            font-size: 26px;
            font-weight: bold;
        }

        label {
            font-weight: bold;
            display: block;
            margin-top: 10px;
        }

        .input-box {
            width: 100%;
            padding: 10px;
            border: 1px solid #d1d5db;
            border-radius: 6px;
            margin-bottom: 15px;
            font-size: 15px;
        }

        .btn {
            padding: 10px 15px;
            background: #2563eb;
            color: #fff;
            border: none;
            border-radius: 6px;
            font-weight: bold;
            cursor: pointer;
            margin-right: 10px;
        }

        .btn:hover {
            background: #1e40af;
        }

        .inactive { color: red; font-weight: bold; }
        .active { color: green; font-weight: bold; }

        /* ------------------ TAG + SUGGESTIONS CSS ------------------ */
        .tag-box {
            display: flex;
            flex-wrap: wrap;
            gap: 6px;
            padding: 10px;
            border: 1px solid #d1d5db;
            border-radius: 6px;
            background: #fff;
            min-height: 45px;
            cursor: text;
        }

        .tag {
            background: #2563eb;
            color: white;
            padding: 6px 10px;
            border-radius: 5px;
            display: flex;
            align-items: center;
            gap: 6px;
            font-size: 14px;
        }

        .tag span {
            cursor: pointer;
            font-weight: bold;
        }

        .suggestions {
            border: 1px solid #d1d5db;
            border-radius: 6px;
            background: white;
            position: absolute;
            width: 300px;
            display: none;
            z-index: 999;
        }

        .suggestions div {
            padding: 8px;
            cursor: pointer;
        }

        .suggestions div:hover {
            background: #f0f0f0;
        }
    </style>

</head>
<body>
     <form id="form1" runat="server">
    <!--      <nav>
   <div class="logo">
       <img src="images/logo.png" alt="Home Services logo">
       Worker Dashboard
   </div>
   <ul>
    
     <li><a href="WorkerMain.aspx">Home</a></li>
     <li><a href="WorkerBookings.aspx">Bookings</a></li>
   

   </ul>
 </nav>  -->

         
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
        <a href="WorkerBookings.aspx"><i class="fa fa-user"></i> My Bookings</a>
        <a href="wallet.aspx"><i class="fa fa-wallet"></i> My Wallet</a>
        <a href="Logout.aspx"><i class="fa fa-sign-out-alt"></i> Logout</a>
    </div>
</li>


            </ul>
        </nav>
<div class="profile-container">

    <!-- WORKER HEADER FIXED -->
    <div class="profile-header">
<asp:Image ID="imgWorkerPhoto" runat="server" CssClass="profile-photo" />

        <label>Upload Profile Photo</label>

<asp:FileUpload ID="filePhoto" runat="server" onchange="validateFileSize(this)"/>

<asp:Button ID="btnUploadPhoto" runat="server" Text="Upload Photo"
    CssClass="btn" OnClick="btnUploadPhoto_Click" />

        <div class="profile-info">
            <h2><asp:Label ID="lblName" runat="server"></asp:Label></h2>
            <asp:Label ID="lblStatus" runat="server" CssClass=""></asp:Label>
        </div>
    </div>

    <div class="profile-section">

        <label>Full Name</label>
        <asp:TextBox ID="txtFullName" runat="server" CssClass="input-box"></asp:TextBox>

        <!-- MULTIPLE SERVICE SECTION -->
        <label>Services (Multiple Select)</label>

        <div id="tagBox" class="tag-box"></div>

        <input type="text" id="serviceInput" class="input-box" placeholder="Type service..." autocomplete="off" />

        <div id="suggestionBox" class="suggestions"></div>

        <asp:HiddenField ID="hfServices" runat="server" />



        <label>Experience (Years)</label>
        <asp:TextBox ID="txtExperience" runat="server" CssClass="input-box"></asp:TextBox>

        <label>Shop Name</label>
        <asp:TextBox ID="txtShop" runat="server" CssClass="input-box"></asp:TextBox>

        <label>Location</label>
        <asp:TextBox ID="txtLocation" runat="server" CssClass="input-box"></asp:TextBox>

       
        <br /><br />

        <asp:Button ID="btnUpdate" runat="server" Text="Update Profile" CssClass="btn" OnClick="btnUpdate_Click" />
        <a href="WorkerDashboard.aspx" class="btn" style="background:#374151;">Back to Dashboard</a>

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

<!-- ------------------ JS SCRIPT ------------------ -->
<script type="text/javascript">
    // ✅ 1. Service list with IDs from your Services table
    const services = [
        { id: 61, name: "Plumbing" },
        { id: 62, name: "Tap Installation" },
        { id: 63, name: "Drain Blockage" },
        { id: 64, name: "Electrician" },
        { id: 65, name: "Fan/Light Repair" },
        { id: 66, name: "AC Gas Refill" },
        { id: 67, name: "Deep House Cleaning" },
        { id: 68, name: "Sofa Cleaning" },
        { id: 69, name: "Carpentry" },
        { id: 70, name: "Door Repair" },
        { id: 71, name: "painting" }
    ];

    // ✅ 2. Variables
    let selectedServices = []; // [{id:61, name:'Plumbing'}, ...]
    const input = document.getElementById("serviceInput");
    const suggestionBox = document.getElementById("suggestionBox");
    const tagBox = document.getElementById("tagBox");
    const hiddenField = document.getElementById('<%= hfServices.ClientID %>');

    if (!hiddenField) {
        console.error("HiddenField 'hfServices' not found. Check ASP.NET ID or ClientIDMode.");
    }

    // ✅ 3. Show service suggestions while typing
    input.addEventListener("input", () => {
        let text = input.value.toLowerCase();
        suggestionBox.innerHTML = "";

        if (text.length === 0) {
            suggestionBox.style.display = "none";
            return;
        }

        let match = services.filter(s => s.name.toLowerCase().includes(text));

        if (match.length === 0) {
            suggestionBox.style.display = "none";
            return;
        }

        suggestionBox.style.display = "block";
        match.forEach(s => {
            let div = document.createElement("div");
            div.textContent = s.name;
            div.className = "suggestion-item";
            div.onclick = () => addService(s.id, s.name);
            suggestionBox.appendChild(div);
        });
    });

    // ✅ 4. Add a service to tag list
    function addService(id, name) {
        if (!selectedServices.some(s => s.id === id)) {
            selectedServices.push({ id, name });
            renderTags();
            updateHiddenField();
        }
        input.value = "";
        suggestionBox.style.display = "none";
    }

    // ✅ 5. Remove a selected service
    function removeService(id) {
        selectedServices = selectedServices.filter(s => s.id !== id);
        renderTags();
        updateHiddenField();
    }

    // ✅ 6. Render selected tags visually
    function renderTags() {
        tagBox.innerHTML = "";
        selectedServices.forEach(s => {
            tagBox.innerHTML += `
                <div class="tag">${s.name} 
                    <span class="remove-tag" onclick="removeService(${s.id})">×</span>
                </div>`;
        });
    }

    // ✅ 7. Update hidden field (stores IDs only)
    function updateHiddenField() {
        if (hiddenField) {
            hiddenField.value = selectedServices.map(s => s.name).join(",");
            console.log("Updated hfServices value:", hiddenField.value); // debug log
        }
    }

    // ✅ 8. Load previously saved skills (IDs) from HiddenField on page load
    //function loadExistingSkills() {
    //    if (hiddenField && hiddenField.value && hiddenField.value.length > 0) {
    //        const ids = hiddenField.value.split(',').map(s => parseInt(s.trim())).filter(s => !isNaN(s));
    //        selectedServices = services.filter(s => ids.includes(s.id));
    //        renderTags();
    //    }
    //}

    function loadExistingSkills() {
        if (hiddenField && hiddenField.value && hiddenField.value.length > 0) {
            const names = hiddenField.value.split(',').map(s => s.trim().toLowerCase());
            selectedServices = services.filter(s => names.includes(s.name.toLowerCase()));
            renderTags();
        }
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

    // ✅ 9. Initialize when page loads
    window.onload = loadExistingSkills;
    function validateFileSize(fileInput) {
        var file = fileInput.files[0];
        if (file && file.size > 2 * 1024 * 1024) {
            alert("File size must be less than 2 MB!");
            fileInput.value = ""; // clear file
        }
    }

</script>
    
</form>
</body>
</html>
