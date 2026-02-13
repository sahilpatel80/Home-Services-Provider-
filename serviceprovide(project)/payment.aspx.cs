

using System;
using System.Web.UI;
using System.Data.SqlClient;
using System.Configuration;

namespace serviceprovide_project_
{
    public partial class payment : Page
    {
        private readonly string connectionString = @"Data Source=(LocalDB)\MSSQLLocalDB;
                                                     AttachDbFilename=C:\Users\DELL\OneDrive\Documents\Service_DB.mdf;
                                                     Integrated Security=True;
                                                     Connect Timeout=30";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // Optional: you can show total payable amount or booking details here
            }
        }

        protected void btnPay_Click(object sender, EventArgs e)
        {
            string paymentMethod = hdnPaymentMethod.Value;

            if (string.IsNullOrEmpty(paymentMethod))
            {
                litErrorMessage.Text = "❌ Please select a payment method before proceeding.";
                return;
            }

            // ✅ Get logged-in UserID (not UserName)
            if (Session["UserID"] == null)
            {
                litErrorMessage.Text = "⚠ User session expired. Please login again.";
                Response.Redirect("Login.aspx");
                return;
            }

            int userId = Convert.ToInt32(Session["UserID"]);

            try
            {
                // ✅ Step 1: Get latest pending booking details
                int bookingId = 0;
                int workerId = 0;
                decimal amount = 0;

                using (SqlConnection con = new SqlConnection(connectionString))
                {
                    string getBookingQuery = @"
                        SELECT TOP 1 
                            BookingID, 
                            WorkerID, 
                            ServicePrice AS TotalAmount
                        FROM [dbo].[Bookings]
                        WHERE UserID = @UserID AND PaymentStatus = 'Pending'
                        ORDER BY BookingID DESC";

                    using (SqlCommand cmd = new SqlCommand(getBookingQuery, con))
                    {
                        cmd.Parameters.AddWithValue("@UserID", userId);
                        con.Open();
                        SqlDataReader reader = cmd.ExecuteReader();
                        if (reader.Read())
                        {
                            bookingId = Convert.ToInt32(reader["BookingID"]);
                            workerId = Convert.ToInt32(reader["WorkerID"]);
                            amount = reader["TotalAmount"] != DBNull.Value
                                ? Convert.ToDecimal(reader["TotalAmount"])
                                : 0;
                        }
                        reader.Close();
                        con.Close();
                    }
                }

                if (bookingId == 0)
                {
                    litErrorMessage.Text = "⚠ No pending booking found for this user.";
                    return;
                }

                // ✅ Step 2: Calculate Admin + Worker share
                decimal adminCharge = amount * 0.12m;
                decimal workerAmount = amount - adminCharge;

                // ✅ Step 3: Insert into Payments table
                using (SqlConnection con = new SqlConnection(connectionString))
                {
                    string insertPayment = @"
                        INSERT INTO [dbo].[Payments] 
                        (BookingId, Amount, AdminCharge, WorkerAmount, Status)
                        VALUES (@BookingId, @Amount, @AdminCharge, @WorkerAmount, 'Success')";
                    using (SqlCommand cmd = new SqlCommand(insertPayment, con))
                    {
                        cmd.Parameters.AddWithValue("@BookingId", bookingId);
                        cmd.Parameters.AddWithValue("@Amount", amount);
                        cmd.Parameters.AddWithValue("@AdminCharge", adminCharge);
                        cmd.Parameters.AddWithValue("@WorkerAmount", workerAmount);
                        con.Open();
                        cmd.ExecuteNonQuery();
                        con.Close();
                    }
                }

                // ✅ Step 4: Update Worker Wallet (Add money)
                using (SqlConnection con = new SqlConnection(connectionString))
                {
                    string updateWallet = @"
                        UPDATE Wallet 
                        SET Balance = Balance + @WorkerAmount 
                        WHERE WorkerID = @WorkerID;

                        IF @@ROWCOUNT = 0
                            INSERT INTO Wallet (WorkerID, Balance) VALUES (@WorkerID, @WorkerAmount);";

                    using (SqlCommand cmd = new SqlCommand(updateWallet, con))
                    {
                        cmd.Parameters.AddWithValue("@WorkerID", workerId);
                        cmd.Parameters.AddWithValue("@WorkerAmount", workerAmount);
                        con.Open();
                        cmd.ExecuteNonQuery();
                        con.Close();
                    }
                }

                // ✅ Step 5: Update Booking Payment Status
                UpdateBookingPaymentStatus(userId, paymentMethod, "Paid");

                // ✅ Step 6: Redirect to confirmation page
                Response.Redirect("Confirmation.aspx?status=Payment_Success");
            }
            catch (Exception ex)
            {
                litErrorMessage.Text = "❌ Error processing payment: " + ex.Message;
            }
        }
        // ✅ Mark booking as completed after successful payment
        private void MarkBookingCompleted(int userId)
        {
            using (SqlConnection con = new SqlConnection(connectionString))
            {
                string query = @"
            UPDATE [dbo].[Bookings]
            SET ServiceStatus = 'Completed'
            WHERE BookingID = (
                SELECT TOP 1 BookingID 
                FROM [dbo].[Bookings]
                WHERE UserID = @UserID AND PaymentStatus = 'Paid'
                ORDER BY BookingID DESC
            )";

                using (SqlCommand cmd = new SqlCommand(query, con))
                {
                    cmd.Parameters.AddWithValue("@UserID", userId);
                    con.Open();
                    cmd.ExecuteNonQuery();
                    con.Close();
                }
            }
        }

        private void UpdateBookingPaymentStatus(int userId, string method, string status)
        {
            using (SqlConnection con = new SqlConnection(connectionString))
            {
                string query = @"
                    UPDATE [dbo].[Bookings]
                    SET PaymentStatus = @Status,
                        PaymentMethod = @Method
                    WHERE BookingID = (
                        SELECT TOP 1 BookingID 
                        FROM [dbo].[Bookings]
                        WHERE UserID = @UserID AND PaymentStatus = 'Pending'
                        ORDER BY BookingID DESC
                    )";

                using (SqlCommand cmd = new SqlCommand(query, con))
                {
                    cmd.Parameters.AddWithValue("@Status", status);
                    cmd.Parameters.AddWithValue("@Method", method);
                    cmd.Parameters.AddWithValue("@UserID", userId);

                    con.Open();
                    cmd.ExecuteNonQuery();
                    con.Close();
                }
            }
        }
    }
}
