using System;
using System.Web.UI;
using System.Web.UI.WebControls; // Required for control declarations

namespace serviceprovide_project_
{
    public partial class Confirmation : Page
    {
        // MANUAL CONTROL DECLARATION (Required to read the Label)
        //protected Label lblConfirmationMessage;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // Read the status from the URL query string (e.g., ?status=COD_Success)
                string status = Request.QueryString["status"];

                if (status == "COD_Success")
                {
                    lblConfirmationMessage.Text = "Booking Confirmed! Payment will be collected upon service delivery.";
                    lblConfirmationMessage.ForeColor = System.Drawing.Color.Green;
                }
                else if (status == "Online_Awaiting")
                {
                    lblConfirmationMessage.Text = "Redirecting to Payment Gateway... Please complete your secure online payment.";
                    lblConfirmationMessage.ForeColor = System.Drawing.Color.Orange;
                }
                // You can add more status conditions here (e.g., Online_Success, Online_Failure)
                else
                {
                    lblConfirmationMessage.Text = "Booking confirmed! Status unknown. Please check My Bookings.";
                    lblConfirmationMessage.ForeColor = System.Drawing.Color.Gray;
                }
            }
        }
    }
}