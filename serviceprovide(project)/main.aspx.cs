using System;
using System.Data.SqlClient;
using System.Web.UI;

namespace serviceprovide_project_
{
    public partial class main : Page
    {

        SqlConnection con = new SqlConnection(
    @"Data Source=(LocalDB)\MSSQLLocalDB;
      AttachDbFilename=C:\Users\DELL\OneDrive\Documents\Service_DB.mdf;
      Integrated Security=True;
      Connect Timeout=30");
        protected void btnUserRegister_Click(object sender, EventArgs e)
        {
            try
            {
                string name = txtUserRegName.Text.Trim();
                string email = txtUserRegEmail.Text.Trim();
                string password = txtUserRegPassword.Text.Trim();

                if (name == "" || email == "" || password == "")
                {
                    Response.Write("<script>alert('Please fill all fields');</script>");
                    return;
                }

                con.Open();
                SqlCommand checkCmd = new SqlCommand("SELECT COUNT(*) FROM Users WHERE Email=@Email", con);
                checkCmd.Parameters.AddWithValue("@Email", email);
                int exists = (int)checkCmd.ExecuteScalar();

                if (exists > 0)
                {
                    Response.Write("<script>alert('User already registered. Please login.');</script>");
                }
                else
                {
                    SqlCommand cmd = new SqlCommand("INSERT INTO Users (Username, Email, Password) VALUES (@Uname, @Email, @Pass)", con);
                    cmd.Parameters.AddWithValue("@Uname", name);
                    cmd.Parameters.AddWithValue("@Email", email);
                    cmd.Parameters.AddWithValue("@Pass", password);
                    cmd.ExecuteNonQuery();

                    Response.Write("<script>alert('Registration successful! You can now login.');</script>");
                }
            }
            catch (Exception ex)
            {
                Response.Write("<script>alert('Error: " + ex.Message + "');</script>");
            }
            finally
            {
                con.Close();
            }
        }


        protected void btnUserSubmit_Click(object sender, EventArgs e)
        {
            string username = txtUserName.Text.Trim();
            string password = txtUserPassword.Text.Trim();

            if (username == "" || password == "")
            {
                Response.Write("<script>alert('Please enter username and password');</script>");
                return;
            }

            try
            {
                con.Open();

                // 🔹 Step 1: Check if Admin
                SqlCommand cmdAdmin = new SqlCommand(
                    "SELECT AdminId, Username FROM Admins WHERE Username=@u AND PasswordHash=@p AND IsActive=1", con);
                cmdAdmin.Parameters.AddWithValue("@u", username);
                cmdAdmin.Parameters.AddWithValue("@p", password);
                SqlDataReader drAdmin = cmdAdmin.ExecuteReader();

                if (drAdmin.Read())
                {
                    // Admin found
                    Session["admin"] = drAdmin["Username"].ToString();
                    drAdmin.Close();
                    con.Close();

                    Response.Redirect("AdminDashboard.aspx", false);
                    return;
                }
                drAdmin.Close();

                // 🔹 Step 2: Check if Normal User
                SqlCommand cmd = new SqlCommand(
                    "SELECT UserID, Username FROM Users WHERE Username=@Uname AND Password=@Pass", con);
                cmd.Parameters.AddWithValue("@Uname", username);
                cmd.Parameters.AddWithValue("@Pass", password);

                SqlDataReader dr = cmd.ExecuteReader();
                if (dr.Read())
                {
                    Session["UserID"] = dr["UserID"].ToString();
                    Session["Username"] = dr["Username"].ToString();
                    Session["UserRole"] = "User";

                    dr.Close();
                    con.Close();

                    Response.Redirect("Userpage.aspx", false);
                }
                else
                {
                    dr.Close();
                    Response.Write("<script>alert('Invalid login credentials');</script>");
                }
            }
            catch (Exception ex)
            {
                Response.Write("<script>alert('Error: " + ex.Message + "');</script>");
            }
            finally
            {
                if (con.State == System.Data.ConnectionState.Open)
                {
                    con.Close();
                }
            }
        }

        protected void btnWorkerRegister_Click(object sender, EventArgs e)
        {
            try
            {
                string name = txtWorkerRegName.Text.Trim();
                string email = txtWorkerRegEmail.Text.Trim();
                string password = txtWorkerRegPassword.Text.Trim();

                if (name == "" || email == "" || password == "")
                {
                    Response.Write("<script>alert('Please fill all fields');</script>");
                    return;
                }

                con.Open();
                SqlCommand checkCmd = new SqlCommand("SELECT COUNT(*) FROM Workers WHERE Email=@Email", con);
                checkCmd.Parameters.AddWithValue("@Email", email);
                int exists = (int)checkCmd.ExecuteScalar();

                if (exists > 0)
                {
                    Response.Write("<script>alert('Worker already registered. Please login.');</script>");
                }
                else
                {
                    SqlCommand cmd = new SqlCommand("INSERT INTO Workers (Username, Email, Password) VALUES (@Uname, @Email, @Pass)", con);
                    cmd.Parameters.AddWithValue("@Uname", name);
                    cmd.Parameters.AddWithValue("@Email", email);
                    cmd.Parameters.AddWithValue("@Pass", password);
                    cmd.ExecuteNonQuery();

                    Response.Write("<script>alert('Worker registered successfully! You can now login.');</script>");
                }
            }
            catch (Exception ex)
            {
                Response.Write("<script>alert('Error: " + ex.Message + "');</script>");
            }
            finally
            {
                con.Close();
            }
        }

       
        protected void btnWorkerSubmit_Click(object sender, EventArgs e)
        {
            try
            {
                string username = txtWorkerName.Text.Trim();
                string password = txtWorkerPassword.Text.Trim();

                con.Open();
                // 🔹 Step 1: Check if Admin
                SqlCommand cmdAdmin = new SqlCommand(
                    "SELECT AdminId, Username FROM Admins WHERE Username=@u AND PasswordHash=@p AND IsActive=1", con);
                cmdAdmin.Parameters.AddWithValue("@u", username);
                cmdAdmin.Parameters.AddWithValue("@p", password);
                SqlDataReader drAdmin = cmdAdmin.ExecuteReader();

                if (drAdmin.Read())
                {
                    // Admin found
                    Session["admin"] = drAdmin["Username"].ToString();
                    drAdmin.Close();
                    con.Close();

                    Response.Redirect("AdminDashboard.aspx", false);
                    return;
                }
                drAdmin.Close();

                SqlCommand cmd = new SqlCommand(
                    "SELECT WorkerID, Username FROM Workers WHERE Username=@Uname AND Password=@Pass", con);

                cmd.Parameters.AddWithValue("@Uname", username);
                cmd.Parameters.AddWithValue("@Pass", password);

                SqlDataReader dr = cmd.ExecuteReader();

                if (dr.Read())
                {
                    // SAVE REAL WORKER DATA
                    Session["WorkerID"] = dr["WorkerID"].ToString();
                    Session["WorkerUsername"] = dr["Username"].ToString();

                    Response.Redirect("WorkerMain.aspx", false);
                }
                else
                {
                    ScriptManager.RegisterStartupScript(this, this.GetType(),
                        "alert", "alert('Invalid worker credentials');", true);
                }
            }
            catch (Exception ex)
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(),
                    "alert", "alert('Error: " + ex.Message + "');", true);
            }
            finally
            {
                con.Close();
            }
        }




    }

}
