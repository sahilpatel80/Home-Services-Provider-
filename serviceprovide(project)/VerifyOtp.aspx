<%@ Page Language="C#" AutoEventWireup="true" CodeFile="VerifyOtp.aspx.cs" Inherits="serviceprovide_project_.VerifyOtp" %>



<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Verify OTP</title>
    <style>
        body {
            font-family: Arial;
            background-color: #f2f2f2;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
        }
        .otp-box {
            background: white;
            padding: 30px;
            border-radius: 8px;
            width: 300px;
            text-align: center;
            box-shadow: 0px 0px 10px gray;
        }
        .otp-box input {
            width: 90%;
            padding: 10px;
            margin: 10px 0;
            border: 1px solid gray;
            border-radius: 5px;
        }
        .otp-box button {
            background: #007BFF;
            color: white;
            padding: 10px;
            width: 100%;
            border: none;
            border-radius: 5px;
            cursor: pointer;
        }
        .otp-box button:hover {
            background: #0056b3;
        }
        .message {
            margin-top: 10px;
            font-weight: bold;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="otp-box">
            <h2>Enter OTP</h2>
            <asp:TextBox ID="txtOtp" runat="server" placeholder="Enter OTP"></asp:TextBox><br />
            <asp:Button ID="btnVerify" runat="server" Text="Verify OTP" OnClick="btnVerify_Click" />
            <br />
            <asp:Label ID="lblMessage" runat="server" CssClass="message"></asp:Label>
        </div>
    </form>
</body>
</html>


