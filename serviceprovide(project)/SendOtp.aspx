<%@ Page Language="C#" AutoEventWireup="true" CodeFile="SendOtp.aspx.cs" Inherits="serviceprovide_project_.SendOtp" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Phone Login</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background: #f5f5f5;
            height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
        }

        .modal {
            background: #fff;
            border-radius: 12px;
            box-shadow: 0px 4px 20px rgba(0,0,0,0.15);
            width: 350px;
            padding: 20px;
            text-align: center;
        }

        .modal h2 {
            margin-bottom: 10px;
        }

        input, button {
            width: 100%;
            padding: 10px;
            margin-top: 10px;
            border-radius: 8px;
            border: 1px solid #ddd;
        }

        button {
            background: #0078d7;
            color: white;
            border: none;
            cursor: pointer;
        }

        button:disabled {
            background: #ccc;
        }
    </style>
</head>
<body>
    <div class="modal">
        <h2>Enter your phone number</h2>
        <p>We’ll send you a text with a verification code.</p>
        <form id="phoneForm" method="post" action="SendOtp.aspx">
            <input type="text" name="phone" placeholder="+91 Enter phone number" required>
            <button type="submit">Send OTP</button>
        </form>

        <form id="otpForm" method="post" action="VerifyOtp.aspx" style="display:none;">
            <input type="text" name="otp" placeholder="Enter OTP" required>
            <button type="submit">Verify & Login</button>
        </form>
    </div>
</body>
</html>

