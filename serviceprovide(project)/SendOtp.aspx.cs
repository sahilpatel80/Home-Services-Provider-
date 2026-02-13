using System;
using Twilio;
using Twilio.Rest.Api.V2010.Account;
using Twilio.Types;

namespace serviceprovide_project_
{
    public partial class SendOtp : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void btnSendOtp_Click(object sender, EventArgs e)
        {
            string phone = txtPhone.Text.Trim();

            if (!string.IsNullOrEmpty(phone))
            {
                // Generate OTP
                Random rnd = new Random();
                string otp = rnd.Next(100000, 999999).ToString();

                // Store OTP & phone in Session
                Session["OTP"] = otp;
                Session["Phone"] = phone;

                try
                {
                    string accountSid = "YOUR_TWILIO_SID";
                    string authToken = "YOUR_TWILIO_AUTH";
                    TwilioClient.Init(accountSid, authToken);

                    var message = MessageResource.Create(
                        body: $"Your verification code is {otp}",
                        from: new PhoneNumber("YOUR_TWILIO_NUMBER"),
                        to: new PhoneNumber(phone)
                    );

                    Response.Redirect("VerifyOtp.aspx");
                }
                catch (Exception ex)
                {
                    lblMessage.Text = "Error sending OTP: " + ex.Message;
                }
            }
            else
            {
                lblMessage.Text = "⚠️ Please enter a valid phone number.";
            }
        }
    }
}
