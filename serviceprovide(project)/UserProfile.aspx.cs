using System;
using System.Data.SqlClient;
using System.IO;
using System.Web.UI;
using System.Web.UI.HtmlControls; // For profilePreview

namespace serviceprovide_project_
{
    public partial class UserProfile : System.Web.UI.Page
    {
        // 🚨 Connection String: यह पाथ सही होना चाहिए!
        private readonly string connectionString =
            @"Data Source=(LocalDB)\MSSQLLocalDB;
              AttachDbFilename=C:\Users\DELL\OneDrive\Documents\Service_DB.mdf;
              Integrated Security=True; Connect Timeout=30";

        // --- 1. पेज लोड (Page Load) ---
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                if (Session["UserID"] == null || Session["UserID"].ToString() == "")
                {
                    Response.Redirect("main.aspx");
                    return;
                }

                LoadUserData();
            }
        }

        // --- 2. डेटा लोड करने का फ़ंक्शन (Load Data) ---
        void LoadUserData()
        {
            using (SqlConnection con = new SqlConnection(connectionString))
            {
                try
                {
                    con.Open();
                    // ✅ SQL: Column names matching your 'Users' table
                    SqlCommand cmd = new SqlCommand(
                        "SELECT Username, Email, PhoneNumber, PhotoURL, Address FROM Users WHERE UserID=@ID", con);

                    cmd.Parameters.AddWithValue("@ID", Session["UserID"]);

                    SqlDataReader dr = cmd.ExecuteReader();

                    if (dr.Read())
                    {
                        // ✅ Loading data into controls (This part is correct!)
                        txtUserName.Text = dr["Username"].ToString();
                        txtEmail.Text = dr["Email"].ToString();
                        txtPhoneNumber.Text = dr["PhoneNumber"].ToString();
                        txtAddress.Text = dr["Address"].ToString();

                        // ✅ Photo Load using PhotoURL column
                        string dbPhotoPath = dr["PhotoURL"].ToString(); // Use PhotoURL

                        // profilePreview आपके ASPX पेज पर <img id="profilePreview" runat="server"> है
                        if (!string.IsNullOrEmpty(dbPhotoPath))
                        {
                            profilePreview.Src = ResolveUrl("~/" + dbPhotoPath);
                        }
                        else
                        {
                            profilePreview.Src = ResolveUrl("~/images/user.png"); // Default Image
                        }
                    }
                    dr.Close();
                }
                catch (Exception ex)
                {
                    ScriptManager.RegisterStartupScript(this, this.GetType(),
                        "alert", "alert('Error loading profile: " + ex.Message.Replace("'", "") + "');", true);
                }
            }
        }

        // --- 3. सेव/अपडेट बटन क्लिक फ़ंक्शन (Save Data) ---
        protected void btnSave_Click(object sender, EventArgs e)
        {
            if (Session["UserID"] == null)
            {
                Response.Redirect("main.aspx");
                return;
            }

            string filePath = "";

            // 💡 Handle Image Upload
            if (fileUpload.HasFile)
            {
                try
                {
                    string fileExtension = Path.GetExtension(fileUpload.FileName);
                    string fileName = "User_" + Session["UserID"].ToString() + fileExtension;
                    string virtualPath = "UserPhotos/" + fileName; // DB में सेव करने के लिए पाथ

                    string folderPath = Server.MapPath("~/UserPhotos/");

                    if (!Directory.Exists(folderPath))
                    {
                        Directory.CreateDirectory(folderPath);
                    }

                    string savePath = Path.Combine(folderPath, fileName);
                    fileUpload.SaveAs(savePath);

                    filePath = virtualPath;
                }
                catch (Exception ex)
                {
                    ScriptManager.RegisterStartupScript(this, this.GetType(),
                        "alert", "alert('Error uploading photo: " + ex.Message.Replace("'", "") + "');", true);
                    return;
                }
            }

            // 💡 Database Update Logic
            using (SqlConnection con = new SqlConnection(connectionString))
            {
                try
                {
                    con.Open();

                    SqlCommand cmd = new SqlCommand(@"
                        UPDATE Users 
                        SET Username=@N, 
                            Email=@E, 
                            PhoneNumber=@PN, 
                            Address=@A,
                            -- PhotoURL आपके Table का सही कॉलम नाम है।
                            PhotoURL = CASE WHEN @Photo <> '' THEN @Photo ELSE PhotoURL END
                        WHERE UserID=@ID", con);

                    cmd.Parameters.AddWithValue("@N", txtUserName.Text.Trim());
                    cmd.Parameters.AddWithValue("@E", txtEmail.Text.Trim());
                    cmd.Parameters.AddWithValue("@PN", txtPhoneNumber.Text.Trim());
                    cmd.Parameters.AddWithValue("@A", txtAddress.Text.Trim());
                    cmd.Parameters.AddWithValue("@Photo", filePath);
                    cmd.Parameters.AddWithValue("@ID", Session["UserID"]);

                    int rowsAffected = cmd.ExecuteNonQuery();

                    if (rowsAffected > 0)
                    {
                        ScriptManager.RegisterStartupScript(this, this.GetType(),
                            "alert", "alert('Profile updated successfully!');", true);
                        LoadUserData(); // अपडेटेड डेटा को UI पर रिफ्रेश करें
                    }
                    else
                    {
                        // यह Alert तभी चलेगा जब WHERE Clause (UserID) काम नहीं करेगा।
                        ScriptManager.RegisterStartupScript(this, this.GetType(),
                            "alert", "alert('Update failed: No matching profile found for UserID " + Session["UserID"] + "');", true);
                    }
                }
                catch (Exception ex)
                {
                    ScriptManager.RegisterStartupScript(this, this.GetType(),
                        "alert", "alert('Error saving changes: " + ex.Message.Replace("'", "") + "');", true);
                }
            }
        }

        protected void btnCancel_Click(object sender, EventArgs e)
        {
            Response.Redirect("Userpage.aspx");
        }
    }
}