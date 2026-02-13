using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using Razorpay.Api; // Make sure you installed the NuGet package!

namespace serviceprovide_project_
{
    public partial class PaymentGatewayHandler : System.Web.UI.Page
    {
        // Replace with your actual Test/Live Keys
        private const string KEY_ID = "rzp_test_xxxxxxxxxxxxxx"; // Get this from your Razorpay dashboard
        private const string KEY_SECRET = "xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx"; // Keep this SECRET

        // Your connection string
        SqlConnection con = new SqlConnection(
            // Use Web.config for production
            @"Data Source=(LocalDB)\MSSQLLocalDB;
              AttachDbFilename=C:\Users\dell\OneDrive\Documents\Service_DB.mdf;
              Integrated Security=True;Connect Timeout=30");

        protected void Page_Load(object sender, EventArgs e)
        {
            // Check if this is the initial order creation OR the callback from Razorpay
            if (Request.QueryString["payment_id"] == null)
            {
                // This is the initial visit: Create the Razorpay Order
                CreateRazorpayOrder();
            }
            else
            {
                // This is the payment callback: Verify the payment and save the booking
                VerifyAndSaveBooking();
            }
        }

        private void CreateRazorpayOrder()
        {
            try
            {
                // 1. Get Booking Details
                decimal price = decimal.Parse(Request.QueryString["price"]);
                // Razorpay amount must be in the smallest unit (paisa, for INR)
                long amountInPaisa = (long)(price * 100);

                // 2. Initialize Razorpay Client
                RazorpayClient client = new RazorpayClient(KEY_ID, KEY_SECRET);

                // 3. Prepare Order Parameters
                Dictionary<string, object> options = new Dictionary<string, object>
                {
                    { "amount", amountInPaisa },
                    { "currency", "INR" },
                    { "receipt", Guid.NewGuid().ToString() },
                    // Include all booking details for reference, but DO NOT save booking yet
                    { "notes", new Dictionary<string, string> {
                        { "service_name", Request.QueryString["service"] },
                        { "worker_name", Request.QueryString["worker"] }
                    }}
                };

                // 4. Create the Order
                Order order = client.Order.Create(options);

                // 5. Populate Hidden Fields for Client-Side JavaScript
                hdnOrderID.Value = order["id"].ToString();
                hdnKeyID.Value = KEY_ID;
                hdnAmount.Value = amountInPaisa.ToString();
                hdnName.Value = "GuestUser"; // Replace with actual user name
                hdnDescription.Value = $"Booking for {Request.QueryString["service"]}";
                hdnEmail.Value = "guest@example.com"; // Replace with actual user email
                hdnContact.Value = "9999999999"; // Replace with actual user phone
                // The URL the JS handler will redirect to after success
                hdnReturnUrl.Value = Request.Url.AbsolutePath;
            }
            catch (Exception ex)
            {
                // Handle order creation failure (e.g., API key error, invalid amount)
                Response.Write($"<script>alert('Error initiating payment: {ex.Message}'); window.location.href='payment.aspx?msg=OrderError';</script>");
            }
        }

        private void VerifyAndSaveBooking()
        {
            try
            {
                // 1. Get data returned by the Razorpay handler
                string paymentId = Request.QueryString["payment_id"];
                string orderId = Request.QueryString["order_id"];
                string signature = Request.QueryString["signature"];

                // 2. Verify the Payment Signature (Crucial Security Step!)
                Dictionary<string, string> attributes = new Dictionary<string, string>
                {
                    { "razorpay_payment_id", paymentId },
                    { "razorpay_order_id", orderId },
                    { "razorpay_signature", signature }
                };

                Utils.verifyPaymentSignature(attributes, KEY_SECRET); // Throws an exception on failure

                // If verification succeeds, the payment is confirmed.
                string status = "Confirmed (Paid)";
                string paymentMethod = "Online (Razorpay)";

                // 3. Get Booking Details (from original QueryString)
                string service = Request.QueryString["service"];
                string worker = Request.QueryString["worker"];
                string date = Request.QueryString["date"];
                string time = Request.QueryString["time"];
                string price = Request.QueryString["price"];

                // 4. Save the Confirmed Booking to the Database
                con.Open();
                using (SqlCommand cmd = new SqlCommand(@"INSERT INTO Bookings
                    (UserName, ServiceName, WorkerName, BookingDate, BookingTime, Price, PaymentMethod, Status)
                    VALUES (@UserName, @ServiceName, @WorkerName, @BookingDate, @BookingTime, @Price, @PaymentMethod, @Status)", con))
                {
                    cmd.Parameters.AddWithValue("@UserName", "GuestUser");
                    cmd.Parameters.AddWithValue("@ServiceName", service);
                    cmd.Parameters.AddWithValue("@WorkerName", worker);
                    cmd.Parameters.AddWithValue("@BookingDate", date);
                    cmd.Parameters.AddWithValue("@BookingTime", time);
                    cmd.Parameters.AddWithValue("@Price", price);
                    cmd.Parameters.AddWithValue("@PaymentMethod", paymentMethod);
                    cmd.Parameters.AddWithValue("@Status", status);

                    cmd.ExecuteNonQuery();
                }

                // Redirect to success page
                Response.Redirect($"MyBookings.aspx?msg=PaymentSuccess&txnid={paymentId}");
            }
            catch (Exception ex)
            {
                // Verification failed (e.g., fraud attempt or data tampering)
                Response.Redirect($"MyBookings.aspx?msg=PaymentVerificationFailed&error={ex.Message}");
            }
            finally
            {
                if (con.State == System.Data.ConnectionState.Open)
                {
                    con.Close();
                }
            }
        }
    }
}