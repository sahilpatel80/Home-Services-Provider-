<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Confirmation.aspx.cs" Inherits="serviceprovide_project_.Confirmation" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Booking Confirmed</title>
    <link rel="stylesheet" href="css/style.css" />
    <style>
        body { background-color: #f9fafb; font-family: Arial, sans-serif; }
        .confirmation-container { max-width: 600px; margin: 80px auto; background: #fff; border-radius: 15px; padding: 40px; text-align: center; box-shadow: 0 4px 15px rgba(0, 120, 215, 0.2); }
        .icon { font-size: 60px; color: #4CAF50; margin-bottom: 20px; }
        h2 { color: #333; margin-bottom: 10px; }
        p { color: #555; line-height: 1.6; margin-bottom: 30px; }
        .btn-group a { background-color: #0078d7; color: white; border: none; padding: 10px 20px; text-decoration: none; border-radius: 5px; margin: 0 10px; transition: 0.3s; }
        .btn-group a:hover { background-color: #005fa3; }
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
                <li><a href="services.aspx">Services</a></li>
                <li><a href="contact.aspx">Contact</a></li>
                <li><a href="MyBookings.aspx" class="active">My Bookings</a></li>
            </ul>
        </nav>

        <div class="confirmation-container">
            <div class="icon">✅</div>
            <asp:Label ID="lblConfirmationMessage" runat="server" Font-Size="Large" Font-Bold="true"></asp:Label>

            <p>
                Thank you for choosing our service! Your booking details have been finalized.
                You can review the status and details in your My Bookings section.
            </p>

            <div class="btn-group">
                <a href="MyBookings.aspx">View My Bookings</a>
                <a href="Userpage.aspx">Continue Shopping</a>
            </div>
        </div>
    </form>
</body>
</html>