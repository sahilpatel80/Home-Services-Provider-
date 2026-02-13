using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;

namespace serviceprovide_project_
{
    public partial class WorkerMain : System.Web.UI.Page
    {
        private readonly string connectionString =
            @"Data Source=(LocalDB)\MSSQLLocalDB;
              AttachDbFilename=C:\Users\DELL\OneDrive\Documents\Service_DB.mdf;
              Integrated Security=True; Connect Timeout=30";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["WorkerID"] == null)
            {
                Response.Redirect("main.aspx");
                return;
            }

            if (!IsPostBack)
            {
                LoadWorkerData();
                LoadNotifications();
            }
        }


        private void LoadWorkerData()
        {
            int workerId = Convert.ToInt32(Session["WorkerID"]);

            using (SqlConnection con = new SqlConnection(connectionString))
            {
                try
                {
                    con.Open();

                    // 1️⃣ First Get Username & Email (Workers Table)
                    SqlCommand cmdWorker = new SqlCommand(
                        "SELECT Username, Email FROM Workers WHERE WorkerID = @ID", con);
                    cmdWorker.Parameters.AddWithValue("@ID", workerId);

                    SqlDataReader dr1 = cmdWorker.ExecuteReader();

                    if (dr1.Read())
                    {
                        lblWorkerName.Text = dr1["Username"].ToString();
                        lblWorkerEmail.Text = dr1["Email"].ToString();
                    }
                    dr1.Close();

                    // 2️⃣ Now Get IsActive (WorkerProfile Table)
                    SqlCommand cmdProfile = new SqlCommand(
                        "SELECT IsActive FROM WorkerProfile WHERE WorkerID = @ID", con);
                    cmdProfile.Parameters.AddWithValue("@ID", workerId);

                    SqlDataReader dr2 = cmdProfile.ExecuteReader();

                    if (dr2.Read())
                    {
                        bool isActive = Convert.ToBoolean(dr2["IsActive"]);
                        hfIsActiveStatus.Value = isActive.ToString();
                        UpdateStatusLabel(isActive);
                    }
                    dr2.Close();
                }
                catch (Exception ex)
                {
                    ScriptManager.RegisterStartupScript(this, GetType(), "err",
                        $"alert('Error loading worker: {ex.Message}');", true);
                }
            }
        }


        private void UpdateStatusLabel(bool isActive)
        {
            lblWelcomeMessage.Text = isActive
                ? "Your current status: Active (Ready to accept jobs)."
                : "Your current status: Inactive (Jobs will not be assigned).";
        }

        // LOGOUT → AUTO INACTIVE
        protected void btnLogout_Click(object sender, EventArgs e)
        {
            if (Session["WorkerID"] != null)
            {
                using (SqlConnection con = new SqlConnection(connectionString))
                {
                    con.Open();

                    SqlCommand cmd = new SqlCommand(
                        "UPDATE WorkerProfile SET IsActive = 0 WHERE WorkerID=@ID", con);

                    cmd.Parameters.AddWithValue("@ID", Session["WorkerID"]);
                    cmd.ExecuteNonQuery();
                }
            }

            Session.Clear();
            Session.Abandon();
            Response.Redirect("main.aspx");
        }

        private void LoadNotifications()
        {
            int workerId = Convert.ToInt32(Session["WorkerID"]);

            using (SqlConnection con = new SqlConnection(connectionString))
            {
                SqlCommand cmd = new SqlCommand(@"
            SELECT TOP 5 Message, CreatedAt, Status 
            FROM Notifications 
            WHERE WorkerID=@wid 
            ORDER BY NotificationID DESC", con);
                cmd.Parameters.AddWithValue("@wid", workerId);

                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                da.Fill(dt);

                rptNotifications.DataSource = dt;
                rptNotifications.DataBind();

                int unreadCount = dt.Select("Status='Unread'").Length;
                lblNotificationCounter.Text = unreadCount.ToString();
            }
        }

        protected void MarkNotificationsAsRead()
        {
            int workerId = Convert.ToInt32(Session["WorkerID"]);
            using (SqlConnection con = new SqlConnection(connectionString))
            {
                SqlCommand cmd = new SqlCommand("UPDATE Notifications SET Status='Read' WHERE WorkerID=@wid AND Status='Unread'", con);
                cmd.Parameters.AddWithValue("@wid", workerId);
                con.Open();
                cmd.ExecuteNonQuery();
            }
        }


        // STATUS UPDATE (TOGGLE BUTTON)
        protected void btnUpdateStatus_Click(object sender, EventArgs e)
        {
            bool newStatus = bool.Parse(hfNewStatus.Value);
            int workerID = Convert.ToInt32(Session["WorkerID"]);

            using (SqlConnection con = new SqlConnection(connectionString))
            {
                try
                {
                    con.Open();

                    SqlCommand cmd = new SqlCommand(
                        "UPDATE WorkerProfile SET IsActive = @Status WHERE WorkerID = @ID", con);

                    cmd.Parameters.AddWithValue("@Status", newStatus);
                    cmd.Parameters.AddWithValue("@ID", workerID);

                    int rows = cmd.ExecuteNonQuery();

                    if (rows > 0)
                    {
                        UpdateStatusLabel(newStatus);
                        hfIsActiveStatus.Value = newStatus.ToString();

                        ScriptManager.RegisterStartupScript(this, GetType(),
                            "alertScript",
                            $"alert('Status updated to: {(newStatus ? "Active" : "Inactive")}');",
                            true);
                    }
                }
                catch (Exception ex)
                {
                    ScriptManager.RegisterStartupScript(this, GetType(),
                        "alertScript",
                        $"alert('Error updating: {ex.Message.Replace("'", "")}');",
                        true);
                }
            }
        }
    }
}
