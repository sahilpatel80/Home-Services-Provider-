using System;
using System.Data;
using System.Data.SqlClient;
using System.Drawing;
using System.Web.UI;

public partial class BookService : Page
{
    private readonly string connectionString = @"Data Source=(LocalDB)\MSSQLLocalDB;
        AttachDbFilename=C:\Users\DELL\OneDrive\Documents\Service_DB.mdf;
        Integrated Security=True;Connect Timeout=30";

    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["UserID"] == null)
        {
            Response.Redirect("main.aspx");
            return;
        }

        txtService.Text = Request.QueryString["service"];
        txtPrice.Text = Request.QueryString["price"];

        if (!IsPostBack)
        {
            LoadActiveWorkers();
        }
    }

    private int GetServiceID(string serviceName)
    {
        if (string.IsNullOrEmpty(serviceName))
            return 0;

        using (SqlConnection con = new SqlConnection(connectionString))
        {
            SqlCommand cmd = new SqlCommand(
                "SELECT ServiceID FROM Services WHERE LOWER(ServiceName)=LOWER(@name)", con);
            cmd.Parameters.AddWithValue("@name", serviceName.Trim());
            con.Open();
            object result = cmd.ExecuteScalar();
            return result != null ? Convert.ToInt32(result) : 0;
        }
    }

    private void LoadActiveWorkers()
    {
        int serviceID = GetServiceID(txtService.Text);

        using (SqlConnection con = new SqlConnection(connectionString))
        {
            SqlCommand cmd = new SqlCommand(@"
                SELECT WP.WorkerID, WP.FullName, WP.Experience,
                       ISNULL(WP.Photo, '/images/defaultworker.png') AS Photo, WP.Skills, WP.Location
                FROM WorkerProfile WP
                INNER JOIN WorkerServices WS ON WP.WorkerID = WS.WorkerID
                WHERE WS.ServiceID = @sid 
                  AND WS.IsActiveForService = 1 
                  AND WP.IsActive = 1", con);
            cmd.Parameters.AddWithValue("@sid", serviceID);

            SqlDataAdapter da = new SqlDataAdapter(cmd);
            DataTable dt = new DataTable();
            da.Fill(dt);

            rptWorkers.DataSource = dt;
            rptWorkers.DataBind();

            lblNoWorker.Visible = dt.Rows.Count == 0;
        }
    }

    private string GetServiceNames(string skillIds)
    {
        if (string.IsNullOrEmpty(skillIds)) return "No Skills";
        string[] ids = skillIds.Split(',');
        string names = "";

        using (SqlConnection con = new SqlConnection(connectionString))
        {
            con.Open();
            foreach (string id in ids)
            {
                if (int.TryParse(id.Trim(), out int sid))
                {
                    SqlCommand cmd = new SqlCommand("SELECT ServiceName FROM Services WHERE ServiceID=@sid", con);
                    cmd.Parameters.AddWithValue("@sid", sid);
                    object result = cmd.ExecuteScalar();
                    if (result != null)
                        names += $"<span class='skill-tag'>{result}</span> ";
                }
            }
        }
        return names;
    }

    protected void btnSelectWorker_Click(object sender, EventArgs e)
    {
        string workerId = hiddenWorkerID.Value;
        if (!string.IsNullOrEmpty(workerId))
        {
            LoadWorkerDetails(workerId);
        }
    }

    private void LoadWorkerDetails(string workerID)
    {
        using (SqlConnection con = new SqlConnection(connectionString))
        {
            SqlCommand cmd = new SqlCommand("SELECT * FROM WorkerProfile WHERE WorkerID=@id", con);
            cmd.Parameters.AddWithValue("@id", workerID);
            con.Open();
            SqlDataReader dr = cmd.ExecuteReader();

            if (dr.Read())
            {
                workerDetailBox.Visible = true;
                lblWorkerName.Text = dr["FullName"].ToString();
                lblWorkerExp.Text = dr["Experience"].ToString();
                lblWorkerLocation.Text = dr["Location"].ToString();
                lblWorkerSkills.Text = GetServiceNames(dr["Skills"].ToString());

                string photo = dr["Photo"].ToString();
                imgWorkerPhoto.ImageUrl = string.IsNullOrEmpty(photo)
                    ? "images/defaultworker.png"
                    : photo;

                lblMessage.Text = "✅ Worker Selected: " + lblWorkerName.Text;
                lblMessage.ForeColor = Color.DarkGreen;
            }
            else
            {
                lblMessage.Text = "⚠️ Worker not found!";
                lblMessage.ForeColor = Color.Red;
                workerDetailBox.Visible = false;
            }
        }
    }

    protected void btnBook_Click(object sender, EventArgs e)
    {
        if (Session["UserID"] == null)
        {
            Response.Redirect("main.aspx");
            return;
        }

        if (string.IsNullOrEmpty(hiddenWorkerID.Value) ||
            string.IsNullOrEmpty(txtDate.Text) ||
            string.IsNullOrEmpty(txtTime.Text))
        {
            lblMessage.Text = "❌ Please select worker, date, and time.";
            lblMessage.ForeColor = Color.Red;
            return;
        }

        int newBookingId = 0;
        int userId = Convert.ToInt32(Session["UserID"]);
        int workerId = Convert.ToInt32(hiddenWorkerID.Value);

        string username = Session["username"].ToString();
        string serviceName = txtService.Text;
        decimal price = Convert.ToDecimal(txtPrice.Text);
        string bookingDate = txtDate.Text;
        string bookingTime = txtTime.Text;
        string workerName = lblWorkerName.Text;

        //  Get Phone & Address from USERS table
        string phone = "";
        string address = "";

        using (SqlConnection con1 = new SqlConnection(connectionString))
        {
            SqlCommand cmd1 = new SqlCommand(
                "SELECT PhoneNumber, Address FROM Users WHERE UserID=@uid", con1);
            cmd1.Parameters.AddWithValue("@uid", userId);

            con1.Open();
            SqlDataReader dr = cmd1.ExecuteReader();
            if (dr.Read())
            {
                phone = dr["PhoneNumber"]?.ToString();
                address = dr["Address"]?.ToString();
            }
            dr.Close();
        }

        // Insert Booking + Notification (Transaction)
        using (SqlConnection con = new SqlConnection(connectionString))
        {
            con.Open();
            SqlTransaction tran = con.BeginTransaction();

            try
            {
                
                string insertBooking = @"
            INSERT INTO Bookings
            (
                UserId,
                Username,
                UserPhone,
                UserAddress,
                ServiceId,
                ServiceName,
                ServicePrice,
                WorkerId,
                WorkerName,
                BookingDate,
                BookingTime,
                PaymentStatus,
                ServiceStatus,
                TotalAmount
            )
            VALUES
            (
                @uid,
                @Username,
                @UserPhone,
                @UserAddress,
                (SELECT ServiceID FROM Services WHERE ServiceName=@sname),
                @sname,
                @sprice,
                @wid,
                @wname,
                @date,
                @time,
                'Pending',
                'Pending',
                @sprice
            );
            SELECT SCOPE_IDENTITY();";

                using (SqlCommand cmd = new SqlCommand(insertBooking, con, tran))
                {
                    cmd.Parameters.AddWithValue("@uid", userId);
                    cmd.Parameters.AddWithValue("@Username", username);
                    cmd.Parameters.AddWithValue("@UserPhone", phone);
                    cmd.Parameters.AddWithValue("@UserAddress", address);
                    cmd.Parameters.AddWithValue("@sname", serviceName);
                    cmd.Parameters.AddWithValue("@sprice", price);
                    cmd.Parameters.AddWithValue("@wid", workerId);
                    cmd.Parameters.AddWithValue("@wname", workerName);
                    cmd.Parameters.AddWithValue("@date", bookingDate);
                    cmd.Parameters.AddWithValue("@time", bookingTime);

                    newBookingId = Convert.ToInt32(cmd.ExecuteScalar());
                }

                // Worker Notification
                string message = $"📩 New booking request for {serviceName} from {username}.";

                SqlCommand ncmd = new SqlCommand(
                    "INSERT INTO Notifications (WorkerID, Message, CreatedAt, Status) VALUES (@wid, @msg, GETDATE(), 'Unread')",
                    con, tran);

                ncmd.Parameters.AddWithValue("@wid", workerId);
                ncmd.Parameters.AddWithValue("@msg", message);
                ncmd.ExecuteNonQuery();

                tran.Commit();
            }
            catch (Exception ex)
            {
                tran.Rollback();
                lblMessage.Text = "❌ Booking failed: " + ex.Message;
                lblMessage.ForeColor = Color.Red;
                return;
            }
        }

        //  Redirect
        Response.Redirect("MyBookings.aspx?new=" + newBookingId);
    }
}