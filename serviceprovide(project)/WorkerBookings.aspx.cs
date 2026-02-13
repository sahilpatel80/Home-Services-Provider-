using Microsoft.Ajax.Utilities;
using System;
using System.Data;
using System.Data.SqlClient;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace serviceprovide_project_
{
    public partial class WorkerBookings : Page
    {
        private readonly string connectionString = @"Data Source=(LocalDB)\MSSQLLocalDB;
            AttachDbFilename=C:\Users\DELL\OneDrive\Documents\Service_DB.mdf;
            Integrated Security=True;Connect Timeout=30";

        protected void Page_Load(object sender, EventArgs e)
        {
            // ✅ Restore session from cookie if missing
            if (Session["WorkerID"] == null)
            {
                HttpCookie workerCookie = Request.Cookies["WorkerAuth"];
                if (workerCookie != null)
                {
                    Session["WorkerID"] = workerCookie["WorkerID"];
                }
                else
                {
                    Response.Redirect("main.aspx");
                    return;
                }
            }

            if (!IsPostBack)
            {
                LoadRequests();
            }
        }

        // ✅ Load all worker bookings (includes payment info)
        private void LoadRequests()
        {
            try
            {
                using (SqlConnection con = new SqlConnection(connectionString))
                {
                    SqlCommand cmd = new SqlCommand(@"
SELECT 
    B.BookingID, 
    U.Username AS UserName, 
    B.ServiceName, 
    B.BookingDate, 
    B.BookingTime, 
    B.ServicePrice,
    B.UserPhone,
    B.UserAddress,
    B.ServiceStatus,
    B.PaymentStatus
FROM Bookings B
INNER JOIN Users U ON B.UserId = U.UserID
WHERE B.WorkerId = @wid
ORDER BY B.BookingID DESC;", con);

                    if (Session["WorkerID"] == null)
                    {
                        lblInfo.Text = "Session expired. Please log in again.";
                        Response.Redirect("main.aspx");
                        return;
                    }

                    cmd.Parameters.AddWithValue("@wid", Convert.ToInt32(Session["WorkerID"]));

                    SqlDataAdapter da = new SqlDataAdapter(cmd);
                    DataTable dt = new DataTable();
                    da.Fill(dt);

                    gvRequests.DataSource = dt;
                    gvRequests.DataBind();

                    lblInfo.Text = dt.Rows.Count == 0
                        ? "No bookings found."
                        : $"Showing {dt.Rows.Count} bookings.";
                }
            }
            catch (Exception ex)
            {
                lblInfo.Text = "Error loading bookings: " + ex.Message;
            }
        }

        // ✅ Format & style GridView rows
        protected void gvRequests_RowDataBound(object sender, GridViewRowEventArgs e)
        {
            if (e.Row.RowType != DataControlRowType.DataRow) return;

            Label lblStatus = (Label)e.Row.FindControl("lblServiceStatus");
            Label lblPayStatus = (Label)e.Row.FindControl("lblPaymentStatus");
            Button btnAccept = (Button)e.Row.FindControl("btnAccept");
            Button btnReject = (Button)e.Row.FindControl("btnReject");

            // ----- Service Status -----
            string status = lblStatus.Text.ToLower();

            if (status == "pending") lblStatus.CssClass = "pill pending";
            else if (status == "accepted") lblStatus.CssClass = "pill accepted";
            else if (status == "rejected") lblStatus.CssClass = "pill rejected";
            else if (status == "completed") lblStatus.CssClass = "pill completed";

            bool decided = status != "pending";
            btnAccept.Enabled = !decided;
            btnReject.Enabled = !decided;

            // ----- Payment Status -----
            if (lblPayStatus != null)
            {
                string pay = lblPayStatus.Text.ToLower();

                if (pay == "pending")
                {
                    lblPayStatus.Text = "Payment Pending";
                    lblPayStatus.CssClass = "pill pending";
                }
                else if (pay == "paid")
                {
                    lblPayStatus.Text = "Payment Completed 💰";
                    lblPayStatus.CssClass = "pill paid";
                }
            }
        }

        // ✅ Handle Accept / Reject / Complete actions
        protected void gvRequests_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            int bookingId = Convert.ToInt32(e.CommandArgument);

            if (e.CommandName == "accept")
            {
                UpdateBookingStatus(bookingId, "Accepted");
                lblInfo.Text = "✅ Booking accepted successfully!";
                lblInfo.ForeColor = System.Drawing.Color.Green;
            }
            else if (e.CommandName == "reject")
            {
                UpdateBookingStatus(bookingId, "Rejected");
                lblInfo.Text = "❌ Booking rejected.";
                lblInfo.ForeColor = System.Drawing.Color.Red;
            }
            else if (e.CommandName == "complete")
            {
                GridViewRow row = (GridViewRow)((Control)e.CommandSource).NamingContainer;
                TextBox txtCode = (TextBox)row.FindControl("txtCode");
                string enteredCode = txtCode.Text.Trim();

                if (string.IsNullOrEmpty(enteredCode))
                {
                    lblInfo.Text = "⚠️ Please enter verification code before completing service.";
                    lblInfo.ForeColor = System.Drawing.Color.Orange;
                    return;
                }

                if (VerifyAndCompleteService(bookingId, enteredCode))
                {
                    lblInfo.Text = "✅ Service marked as completed!";
                    lblInfo.ForeColor = System.Drawing.Color.Green;
                }
                else
                {
                    lblInfo.Text = "❌ Invalid verification code!";
                    lblInfo.ForeColor = System.Drawing.Color.Red;
                }
            }

            LoadRequests();
        }

        // ✅ Accept / Reject booking + notify user
        private void UpdateBookingStatus(int bookingId, string newStatus)
        {
            using (SqlConnection con = new SqlConnection(connectionString))
            {
                con.Open();

                string verificationCode = null;

                if (newStatus == "Accepted")
                {
                    Random rnd = new Random();
                    verificationCode = rnd.Next(1000, 9999).ToString();
                }

                SqlCommand cmd = new SqlCommand(@"
UPDATE Bookings 
SET ServiceStatus = @status,
    VerificationCode = CASE WHEN @code IS NOT NULL THEN @code ELSE VerificationCode END
WHERE BookingID = @id", con);

                cmd.Parameters.AddWithValue("@status", newStatus);
                cmd.Parameters.AddWithValue("@code", (object)verificationCode ?? DBNull.Value);
                cmd.Parameters.AddWithValue("@id", bookingId);
                cmd.ExecuteNonQuery();

                string message = newStatus == "Accepted"
                    ? $"Your booking #{bookingId} was accepted. Verification code: {verificationCode}"
                    : $"Your booking #{bookingId} was {newStatus.ToLower()}.";

                SqlCommand notify = new SqlCommand(@"
INSERT INTO Notifications (WorkerID, Message, CreatedAt, Status)
VALUES (@wid, @msg, GETDATE(), 'Unread')", con);

                notify.Parameters.AddWithValue("@wid", Convert.ToInt32(Session["WorkerID"]));
                notify.Parameters.AddWithValue("@msg", message);
                notify.ExecuteNonQuery();
            }
        }

        // ✅ Verify user code and mark as completed
        private bool VerifyAndCompleteService(int bookingId, string enteredCode)
        {
            using (SqlConnection con = new SqlConnection(connectionString))
            {
                con.Open();

                SqlCommand check = new SqlCommand(
                    "SELECT VerificationCode FROM Bookings WHERE BookingID=@id", con);
                check.Parameters.AddWithValue("@id", bookingId);
                object result = check.ExecuteScalar();

                if (result != null && result.ToString() == enteredCode)
                {
                    SqlCommand update = new SqlCommand(@"
UPDATE Bookings 
SET ServiceStatus='Completed' 
WHERE BookingID=@id", con);
                    update.Parameters.AddWithValue("@id", bookingId);
                    update.ExecuteNonQuery();
                    return true;
                }
                return false;
            }
        }

        protected void btnLogout_Click(object sender, EventArgs e)
        {
            Session.Clear();
            if (Request.Cookies["WorkerAuth"] != null)
            {
                HttpCookie cookie = new HttpCookie("WorkerAuth");
                cookie.Expires = DateTime.Now.AddDays(-1);
                Response.Cookies.Add(cookie);
            }
            Response.Redirect("WorkerLogin.aspx");
        }
    }
}
