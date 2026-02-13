<%@Page Language="C#" AutoEventWireup="true" CodeFile="payment.aspx.cs" Inherits="serviceprovide_project_.payment" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Payment - Home Services</title>
    <link rel="stylesheet" href="css/style.css" />
    <link rel="stylesheet" href="css/Site.css" />
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">

    <style>
        body {
            background-color: #f9fafb;
            font-family: 'Segoe UI', sans-serif;
            color: #333;
        }

      
        nav {
            display: flex;
            justify-content: space-between;
            align-items: center;
            background: #fff;
            padding: 15px 40px;
            box-shadow: 0 2px 6px rgba(0,0,0,0.1);
            position: sticky;
            top: 0;
            z-index: 1000;
        }

        .logo {
            font-weight: bold;
            font-size: 22px;
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .logo img {
            width: 40px;
            height: 40px;
        }

        nav ul {
            list-style: none;
            display: flex;
            gap: 25px;
        }

        nav ul li a {
            text-decoration: none;
            color: #333;
            font-weight: 600;
            transition: color 0.3s;
        }

        nav ul li a:hover {
            color: #007bff;
        }

     
        .user-icon {
            position: relative;
            cursor: pointer;
            font-size: 26px;
            color: #333;
        }

        .user-icon:hover { color: #007bff; }

        .profile-menu {
            position: absolute;
            top: 60px;
            right: 0;
            background: #fff;
            border-radius: 8px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.1);
            display: none;
            flex-direction: column;
            width: 160px;
            z-index: 2000;
        }

        .profile-menu a {
            padding: 10px 15px;
            text-decoration: none;
            color: #333;
            font-weight: 500;
            transition: background 0.3s;
        }

        .profile-menu a:hover {
            background: #f1f1f1;
        }

        .profile-active { display: flex; }

      
        .payment-container {
            max-width: 600px;
            margin: 60px auto;
            background: #fff;
            border-radius: 15px;
            padding: 30px;
            box-shadow: 0 4px 10px rgba(0,0,0,0.1);
        }

        h2 {
            text-align: center;
            color: #333;
            margin-bottom: 25px;
        }

        .payment-option {
            border: 1px solid #ccc;
            border-radius: 10px;
            padding: 15px;
            margin-bottom: 15px;
            cursor: pointer;
            transition: 0.3s;
        }

        .payment-option:hover { background-color: #f0f0f0; }

        .payment-option input { margin-right: 10px; }

        .payment-details {
            margin-top: 15px;
            display: none;
        }

        .btn {
            display: block;
            width: 100%;
            background-color: #0078d7;
            color: white;
            border: none;
            padding: 12px;
            font-size: 16px;
            border-radius: 8px;
            cursor: pointer;
            transition: 0.3s;
        }

        .btn:hover { background-color: #005fa3; }

        .cod-msg {
            text-align: center;
            font-weight: bold;
            color: #0078d7;
        }

        .upi-input {
            width: 100%;
            padding: 10px;
            border-radius: 8px;
            border: 1px solid #ccc;
            margin-top: 10px;
        }

        .card-inputs input {
            display: block;
            width: 100%;
            padding: 10px;
            margin: 8px 0;
            border-radius: 8px;
            border: 1px solid #ccc;
        }
    </style>
</head>

<body>
    <form id="form1" runat="server">
    
        <nav>
            <div class="logo">
                <img src="images/logo.png" alt="Home Services logo">
                Home Services
            </div>

            <ul class="nav-links">
                <li><a href="Userpage.aspx">Home</a></li>
                <li><a href="contact.aspx">Contact</a></li>
                <li><a href="MyBookings.aspx" class="active">Booking</a></li>
            </ul>

            <div class="user-icon" id="userIcon">
                <i class="fa-solid fa-user-circle"></i>
            </div>

            <div class="profile-menu" id="profileMenu">
                <a href="UserProfile.aspx">My Profile</a>
                <a href="MyBookings.aspx">My Bookings</a>
                <a href="Logout.aspx">Logout</a>
            </div>
        </nav>

     
        <div class="payment-container">
            <h2>Choose Payment Method</h2>

            <asp:HiddenField ID="hdnPaymentMethod" runat="server" Value="" />
            <asp:Label ID="litErrorMessage" runat="server" ForeColor="Red"></asp:Label>

            
            <div class="payment-option" onclick="selectPayment('Card', 'cardMsg')">
                <input type="radio" name="payment" id="card" value="Card" />
                <label for="card">Credit / Debit Card / Net Banking</label>
            </div>
            <div id="cardMsg" class="payment-details card-inputs">
                <input type="text" placeholder="Card Number" maxlength="16" />
                <input type="text" placeholder="Card Holder Name" />
                <input type="text" placeholder="Expiry (MM/YY)" maxlength="5" />
                <input type="password" placeholder="CVV" maxlength="3" />
            </div>

          
            <div class="payment-option" onclick="selectPayment('UPI', 'upiMsg')">
                <input type="radio" name="payment" id="upi" value="UPI" />
                <label for="upi">UPI Payment (Google Pay, PhonePe, Paytm)</label>
            </div>
            <div id="upiMsg" class="payment-details">
                <label>Enter your UPI ID:</label>
                <input type="text" class="upi-input" placeholder="example@upi" />
            </div>

           
            <div class="payment-option" onclick="selectPayment('Cash on Delivery', 'codMsg')">
                <input type="radio" name="payment" id="cod" value="Cash on Delivery" />
                <label for="cod">Cash on Delivery (COD)</label>
            </div>
            <div id="codMsg" class="payment-details cod-msg">
                You can pay in cash once your service is completed.
            </div>

            <br />
            <asp:Button ID="btnPay" runat="server" Text="Proceed" CssClass="btn" OnClick="btnPay_Click" />
        </div>
    </form>

    <script>
        
        const userIcon = document.getElementById("userIcon");
        const profileMenu = document.getElementById("profileMenu");
        userIcon.addEventListener("click", () => profileMenu.classList.toggle("profile-active"));
        document.addEventListener("click", (e) => {
            if (!userIcon.contains(e.target) && !profileMenu.contains(e.target)) {
                profileMenu.classList.remove("profile-active");
            }
        });

                function selectPayment(method, id) {
            document.getElementById('<%= hdnPaymentMethod.ClientID %>').value = method;
            document.querySelectorAll('.payment-details').forEach(div => div.style.display = 'none');
            document.getElementById(id).style.display = 'block';
        }
    </script>
</body>
</html>
