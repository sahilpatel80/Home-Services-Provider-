<%@ Page Language="C#" AutoEventWireup="true" CodeFile="PaymentGatewayHandler.aspx.cs" Inherits="serviceprovide_project_.PaymentGatewayHandler" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Secure Payment</title>
    <script src="https://checkout.razorpay.com/v1/checkout.js"></script>
    <style>
        body { font-family: Arial, sans-serif; text-align: center; padding-top: 50px; }
        .loading-message { font-size: 1.2em; color: #0078d7; }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="loading-message">
            Preparing your secure payment... Please wait.
        </div>

        <asp:HiddenField ID="hdnOrderID" runat="server" />
        <asp:HiddenField ID="hdnKeyID" runat="server" />
        <asp:HiddenField ID="hdnAmount" runat="server" />
        <asp:HiddenField ID="hdnName" runat="server" />
        <asp:HiddenField ID="hdnDescription" runat="server" />
        <asp:HiddenField ID="hdnEmail" runat="server" />
        <asp:HiddenField ID="hdnContact" runat="server" />
        <asp:HiddenField ID="hdnReturnUrl" runat="server" />
    </form>

    <script type="text/javascript">
        // This JavaScript will execute only if the C# code successfully generates a Razorpay Order ID.
        if (document.getElementById('<%= hdnOrderID.ClientID %>').value) {
            
            var options = {
                "key": document.getElementById('<%= hdnKeyID.ClientID %>').value, // Your Key ID
                "amount": document.getElementById('<%= hdnAmount.ClientID %>').value, // Amount in paisa
                "currency": "INR",
                "name": document.getElementById('<%= hdnName.ClientID %>').value,
                "description": document.getElementById('<%= hdnDescription.ClientID %>').value,
                "image": "images/logo.png", // Optional company logo URL
                "order_id": document.getElementById('<%= hdnOrderID.ClientID %>').value,
                "handler": function (response) {
                    // This function runs on successful payment and redirects to the C# verification page
                    var returnUrl = document.getElementById('<%= hdnReturnUrl.ClientID %>').value;
                    window.location.href = returnUrl + 
                        "?payment_id=" + response.razorpay_payment_id + 
                        "&order_id=" + response.razorpay_order_id + 
                        "&signature=" + response.razorpay_signature;
                },
                "prefill": {
                    "name": document.getElementById('<%= hdnName.ClientID %>').value,
                    "email": document.getElementById('<%= hdnEmail.ClientID %>').value,
                    "contact": document.getElementById('<%= hdnContact.ClientID %>').value
                },
                "notes": {
                    "booking_date": "<%= Request.QueryString["date"] %>" // Pass extra data
                },
                "theme": {
                    "color": "#0078d7" // Match your theme color
                }
            };

            var rzp1 = new Razorpay(options);
            
            // Immediately open the checkout pop-up
            rzp1.open(); 
            
            // Optional: Handle popup closing (User clicks outside or hits escape)
            rzp1.on('payment.failed', function (response){
                alert('Payment failed or cancelled. Please try again.');
                window.location.href = 'payment.aspx?msg=PaymentFailed'; 
            });
        }
    </script>
</body>
</html>