

using Microsoft.Ajax.Utilities;
using serviceprovide_project_;
using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class MyBookings : Page
{
    private readonly string connectionString = @"Data Source=(LocalDB)\MSSQLLocalDB;
        AttachDbFilename=C:\Users\DELL\OneDrive\Documents\Service_DB.mdf;
        Integrated Security=True;Connect Timeout=30";

    protected void Page_Load(object sender, EventArgs e)
    {
        // Check if user is logged in
        if (Session["UserID"] == null)
        {
            Response.Redirect("main.aspx");
            return;
        }

        if (!IsPostBack)
        {
            LoadBookings();
        }
    }

    // ✅ Load bookings for the logged-in user
    private void LoadBookings()
    {
        using (SqlConnection con = new SqlConnection(connectionString))
        {
            SqlCommand cmd = new SqlCommand(@"
                SELECT BookingID, Username,ServiceName, WorkerName, BookingDate, BookingTime,
                       ServicePrice,UserPhone,UserAddress, ServiceStatus, PaymentStatus, VerificationCode
                FROM Bookings
                WHERE UserID = @uid
                ORDER BY BookingID DESC", con);

            cmd.Parameters.AddWithValue("@uid", Convert.ToInt32(Session["UserID"]));

            SqlDataAdapter da = new SqlDataAdapter(cmd);
            DataTable dt = new DataTable();
            da.Fill(dt);

            gvBookings.DataSource = dt;
            gvBookings.DataBind();
        }
    }

    // ✅ Display verification code safely
    protected string GetVerificationCode(object code)
    {
        if (code == null || code == DBNull.Value)
            return "-";
        string codeStr = Convert.ToString(code);
        return string.IsNullOrEmpty(codeStr) ? "-" : codeStr;
    }

    // ✅ Style rows & enable payment based on status
    protected void gvBookings_RowDataBound(object sender, GridViewRowEventArgs e)
    {
        if (e.Row.RowType != DataControlRowType.DataRow) return;

        Label lblStatus = (Label)e.Row.FindControl("lblServiceStatus");
        Button btnPay = (Button)e.Row.FindControl("btnPay");
                                                                       

        string status = lblStatus.Text.ToLower();

        // Color badges
        if (status == "pending") lblStatus.CssClass = "pill pending";
        else if (status == "accepted") lblStatus.CssClass = "pill accepted";
        else if (status == "rejected") lblStatus.CssClass = "pill rejected";
        else if (status == "completed") lblStatus.CssClass = "pill completed";
       



        // Only enable payment when service is completed
        btnPay.Enabled = status == "completed";
    }

    private void CancelBooking(int bookingId)
    {
        using (SqlConnection con = new SqlConnection(connectionString))
        {
            string query = @"
            UPDATE Bookings
            SET ServiceStatus = 'Cancelled',
                RequestStatus = 'Cancelled'
            WHERE BookingID = @bid AND ServiceStatus NOT IN ('Completed', 'Cancelled')";

            SqlCommand cmd = new SqlCommand(query, con);
            cmd.Parameters.AddWithValue("@bid", bookingId);

            try
            {
                con.Open();
                int rows = cmd.ExecuteNonQuery();
                con.Close();

                if (rows > 0)
                {
                    Response.Write("<script>alert('Booking cancelled successfully.');</script>");
                    LoadBookings(); // refresh grid
                }
                else
                {
                    Response.Write("<script>alert('Cannot cancel this booking (already completed or cancelled).');</script>");
                }
            }
            catch (Exception ex)
            {
                Response.Write("<script>alert('Error: " + ex.Message + "');</script>");
            }
        }
    }

    // Handle Pay Now button click
    protected void gvBookings_RowCommand(object sender, GridViewCommandEventArgs e)
    {
        if (e.CommandName == "pay")
        {
            int bookingId = Convert.ToInt32(e.CommandArgument);

            // Store booking ID in session for Payment.aspx
            Session["BookingID"] = bookingId;
            Response.Redirect("payment.aspx");
        }
        
    }
}
