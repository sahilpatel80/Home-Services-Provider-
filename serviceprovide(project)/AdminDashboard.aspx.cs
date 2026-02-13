using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace serviceprovide_project_
{
    public partial class AdminDashboard : Page
    {
        SqlConnection con = new SqlConnection(
            @"Data Source=(LocalDB)\MSSQLLocalDB;
              AttachDbFilename=C:\Users\DELL\OneDrive\Documents\Service_DB.mdf;
              Integrated Security=True; Connect Timeout=30");

        protected void Page_Load(object sender, EventArgs e)
        {
            // Only admins can open
            if (Session["admin"] == null)
            {
                Response.Redirect("main.aspx");
                return;
            }

            if (!IsPostBack)
            {
                HandleActions(); // Handle block/unblock/delete
                LoadData();      // Load all tables
            }
        }

        // =====================================================
        // 1️⃣ Handle All Actions (Delete / Block / Unblock)
        // =====================================================
        void HandleActions()
        {
            string q(string key) => Request.QueryString[key];

            // ---------- Delete User ----------
            if (q("deleteUser") != null)
            {
                string id = q("deleteUser");
                ExecQuery("DELETE FROM Users WHERE UserID=@id", id);
            }

            // ---------- Delete Worker ----------
            if (q("deleteWorker") != null)
            {
                string id = q("deleteWorker");

                // Delete related records in correct order (avoid FK errors)
                ExecQuery("DELETE FROM WorkerProfile WHERE WorkerID=@id", id);
                ExecQuery("DELETE FROM WorkerServices WHERE WorkerID=@id", id);
                ExecQuery("DELETE FROM Wallet WHERE WorkerID=@id", id);
                ExecQuery("DELETE FROM Workers WHERE WorkerID=@id", id);
            }


            // ---------- Block / Unblock USERS ----------
            if (q("blockUser") != null)
                ExecQuery("UPDATE Users SET IsActive=0 WHERE UserID=@id", q("blockUser"));
            if (q("unblockUser") != null)
                ExecQuery("UPDATE Users SET IsActive=1 WHERE UserID=@id", q("unblockUser"));

            // ---------- Block / Unblock WORKERS ----------
            if (q("blockWorker") != null)
                ExecQuery("UPDATE Workers SET IsActive=0 WHERE WorkerID=@id", q("blockWorker"));
            if (q("unblockWorker") != null)
                ExecQuery("UPDATE Workers SET IsActive=1 WHERE WorkerID=@id", q("unblockWorker"));

            // ---------- Wallet & Payments ----------
            if (q("blockWallet") != null)
                ExecQuery("UPDATE Wallet SET IsActive=0 WHERE WorkerID=@id", q("blockWallet"));
            if (q("unblockWallet") != null)
                ExecQuery("UPDATE Wallet SET IsActive=1 WHERE WorkerID=@id", q("unblockWallet"));

            if (q("blockPayment") != null)
                ExecQuery("UPDATE Payments SET IsActive=0 WHERE PaymentId=@id", q("blockPayment"));
            if (q("unblockPayment") != null)
                ExecQuery("UPDATE Payments SET IsActive=1 WHERE PaymentId=@id", q("unblockPayment"));

            // ---------- Block / Unblock Bookings ----------
            if (q("blockBooking") != null)
                ExecQuery("UPDATE Bookings SET IsActive=0 WHERE BookingID=@id", q("blockBooking"));
            if (q("unblockBooking") != null)
                ExecQuery("UPDATE Bookings SET IsActive=1 WHERE BookingID=@id", q("unblockBooking"));
        }

        // Common DB Executor
        void ExecQuery(string query, string id)
        {
            try
            {
                using (SqlCommand cmd = new SqlCommand(query, con))
                {
                    cmd.Parameters.AddWithValue("@id", id);
                    con.Open();
                    cmd.ExecuteNonQuery();
                }
            }
            catch (Exception ex)
            {
                Response.Write("<script>alert('Action failed: " + ex.Message.Replace("'", "") + "');</script>");
            }
            finally
            {
                con.Close();
                Response.Redirect("AdminDashboard.aspx");
            }
        }

        // =====================================================
        // 2️⃣ Load Dashboard Tables
        // =====================================================
        void LoadData()
        {
            LoadTable("SELECT * FROM Users", gvUsers);
            LoadTable(@"SELECT W.WorkerID, W.Username, W.Email, 
                               WP.FullName, WP.Skills, WP.Location, W.IsActive 
                        FROM Workers W 
                        LEFT JOIN WorkerProfile WP ON W.WorkerID = WP.WorkerID", gvWorkers);
            LoadTable("SELECT * FROM Wallet", gvWallets);
            LoadTable("SELECT * FROM Bookings", gvBookings);
            LoadTable("SELECT * FROM Payments", gvPayments);

            // Dashboard counts
            lUsers.Text = GetCount("Users").ToString();
            lWorkers.Text = GetCount("Workers").ToString();
            lBookings.Text = GetCount("Bookings").ToString();
            lRevenue.Text = GetSum("Payments", "Amount").ToString("0.00");
        }

        void LoadTable(string query, GridView grid)
        {
            using (SqlDataAdapter da = new SqlDataAdapter(query, con))
            {
                DataTable dt = new DataTable();
                da.Fill(dt);
                grid.DataSource = dt;
                grid.DataBind();
            }
        }

        int GetCount(string table)
        {
            using (SqlCommand cmd = new SqlCommand($"SELECT COUNT(*) FROM {table}", con))
            {
                con.Open();
                int c = (int)cmd.ExecuteScalar();
                con.Close();
                return c;
            }
        }

        decimal GetSum(string table, string column)
        {
            using (SqlCommand cmd = new SqlCommand($"SELECT ISNULL(SUM({column}),0) FROM {table}", con))
            {
                con.Open();
                decimal c = Convert.ToDecimal(cmd.ExecuteScalar());
                con.Close();
                return c;
            }
        }

        // =====================================================
        // 3️⃣ Edit Modal System
        // =====================================================
        protected void GridView_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            string id = e.CommandArgument.ToString();

            if (e.CommandName == "EditUser")
                LoadEditData("SELECT Username, Email, PhoneNumber FROM Users WHERE UserID=@id", "user", id);
            else if (e.CommandName == "EditWorker")
                LoadEditData("SELECT FullName, Email, Skills FROM WorkerProfile WHERE WorkerID=@id", "worker", id);
            else if (e.CommandName == "EditWallet")
                LoadEditData("SELECT Balance FROM Wallet WHERE WorkerID=@id", "wallet", id);
            else if (e.CommandName == "EditBooking")
                LoadEditData("SELECT ServiceStatus FROM Bookings WHERE BookingID=@id", "booking", id);
            else if (e.CommandName == "EditPayment")
                LoadEditData("SELECT Amount, Status FROM Payments WHERE PaymentId=@id", "payment", id);
            else if (e.CommandName == "DeleteWorker")
            {
                ExecQuery("DELETE FROM WorkerProfile WHERE WorkerID=@id", id);
                ExecQuery("DELETE FROM Workers WHERE WorkerID=@id", id);
            }
        }

        void LoadEditData(string query, string type, string id)
        {
            try
            {
                txtEditField1.Visible = txtEditField2.Visible = txtEditField3.Visible = true;

                using (SqlCommand cmd = new SqlCommand(query, con))
                {
                    cmd.Parameters.AddWithValue("@id", id);
                    con.Open();
                    SqlDataReader dr = cmd.ExecuteReader();
                    if (dr.Read())
                    {
                        txtEditField1.Text = dr[0].ToString();
                        txtEditField2.Text = (dr.FieldCount > 1) ? dr[1].ToString() : string.Empty;
                        txtEditField3.Text = (dr.FieldCount > 2) ? dr[2].ToString() : string.Empty;

                        editType.Value = type;
                        editId.Value = id;

                        // Set field labels
                        if (type == "user")
                        {
                            txtEditField1.Attributes["placeholder"] = "Enter Username";
                            txtEditField2.Attributes["placeholder"] = "Enter Email";
                            txtEditField3.Attributes["placeholder"] = "Enter Phone Number";
                        }
                        else if (type == "worker")
                        {
                            txtEditField1.Attributes["placeholder"] = "Enter Full Name";
                            txtEditField2.Attributes["placeholder"] = "Enter Email";
                            txtEditField3.Attributes["placeholder"] = "Enter Skills";
                        }
                        else if (type == "wallet")
                        {
                            txtEditField1.Attributes["placeholder"] = "Enter Balance (₹)";
                            txtEditField2.Visible = false;
                            txtEditField3.Visible = false;
                        }
                        else if (type == "booking")
                        {
                            txtEditField1.Attributes["placeholder"] = "Enter Service Status";
                            txtEditField2.Visible = false;
                            txtEditField3.Visible = false;
                        }
                        else if (type == "payment")
                        {
                            txtEditField1.Attributes["placeholder"] = "Enter Amount";
                            txtEditField2.Attributes["placeholder"] = "Enter Status";
                            txtEditField3.Visible = false;
                        }
                    }
                    dr.Close();
                }

                ScriptManager.RegisterStartupScript(this, this.GetType(), "editModal",
                    "var m=new bootstrap.Modal(document.getElementById('editModal')); m.show();", true);
            }
            catch (Exception ex)
            {
                Response.Write("<script>alert('Error loading edit data: " + ex.Message.Replace("'", "") + "');</script>");
            }
            finally
            {
                con.Close();
            }
        }

        // =====================================================
        // 4️⃣ Save Edit Changes
        // =====================================================
        protected void btnSaveEdit_Click(object sender, EventArgs e)
        {
            string type = editType.Value;
            string id = editId.Value;
            string query = "";

            if (type == "user")
                query = "UPDATE Users SET Username=@f1, Email=@f2, PhoneNumber=@f3 WHERE UserID=@id";
            else if (type == "worker")
                query = "UPDATE WorkerProfile SET FullName=@f1, Email=@f2, Skills=@f3 WHERE WorkerID=@id";
            else if (type == "wallet")
                query = "UPDATE Wallet SET Balance=@f1 WHERE WorkerID=@id";
            else if (type == "booking")
                query = "UPDATE Bookings SET ServiceStatus=@f1 WHERE BookingID=@id";
            else if (type == "payment")
                query = "UPDATE Payments SET Amount=@f1, Status=@f2 WHERE PaymentId=@id";

            ExecEdit(query, id);
            Response.Redirect("AdminDashboard.aspx");
        }

        void ExecEdit(string query, string id)
        {
            try
            {
                using (SqlCommand cmd = new SqlCommand(query, con))
                {
                    cmd.Parameters.AddWithValue("@id", id);
                    cmd.Parameters.AddWithValue("@f1", txtEditField1.Text ?? "");

                    if (query.Contains("@f2"))
                        cmd.Parameters.AddWithValue("@f2", txtEditField2.Text ?? "");
                    if (query.Contains("@f3"))
                        cmd.Parameters.AddWithValue("@f3", txtEditField3.Text ?? "");

                    con.Open();
                    cmd.ExecuteNonQuery();
                }
            }
            catch (Exception ex)
            {
                Response.Write("<script>alert('Edit Error: " + ex.Message.Replace("'", "") + "');</script>");
            }
            finally
            {
                con.Close();
            }
        }
    }
}
