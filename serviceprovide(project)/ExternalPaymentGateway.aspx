<%@ Page Language="C#" AutoEventWireup="true" CodeFile="ExternalPaymentGateway.aspx.cs" Inherits="serviceprovide_project_.ExternalPaymentGateway" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Secure Payment Gateway</title>

    <style>
        body {
            background-color: #f8f9fa;
            font-family: 'Segoe UI', sans-serif;
            color: #333;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
        }

        .payment-box {
            background: #fff;
            padding: 30px 40px;
            border-radius: 15px;
            box-shadow: 0 6px 15px rgba(0,0,0,0.1);
            max-width: 450px;
            text-align: center;
        }

        h2 {
            color: #0078d7;
            margin-bottom: 15px;
        }

        p {
            color: #555;
            font-size: 15px;
            margin-bottom: 20px;
        }

        .btn {
            background-color: #0078d7;
            color: white;
            border: none;
            padding: 12px 20px;
            border-radius: 8px;
            font-size: 16px;
            cursor: pointer;
            transition: 0.3s;
        }

        .btn:hover {
            background-color: #005fa3;
        }

        .loading {
            margin-top: 15px;
            color: #0078d7;
            font-weight: 600;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="payment-box">
            <h2>Secure Payment Gateway</h2>
            <asp:Label ID="lblMethod" runat="server" Text=""></asp:Label>
            <p>Please review your details and click below to confirm your payment.</p>

            <asp:Button ID="btnConfirmPayment" runat="server" Text="Confirm Payment" CssClass="btn" OnClick="btnConfirmPayment_Click" />
            <div class="loading">Processing your transaction securely...</div>
        </div>
    </form>
</body>
</html>
