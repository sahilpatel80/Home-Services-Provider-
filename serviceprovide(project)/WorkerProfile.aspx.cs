using System;
using System.Configuration;
using System.Data.SqlClient;
using System.IO;
using System.Web;
using System.Web.UI;

namespace serviceprovide_project_
{
    public partial class WorkerProfile : System.Web.UI.Page
     {
        // Connection string should ideally come from Web.config
        SqlConnection con = new SqlConnection(
        @"Data Source=(LocalDB)\MSSQLLocalDB;
        AttachDbFilename=C:\Users\DELL\OneDrive\Documents\Service_DB.mdf;
        Integrated Security=True;
        Connect Timeout=30");

        // Use a property to hold the photo URL that can be accessed in the .aspx markup
        public string WorkerPhotoUrl { get; set; } = "/images/defaultworker.png";

        // *** IMPORTANT: You need to ensure the Image control (e.g., imgWorkerPhoto)
        // and FileUpload control (e.g., filePhoto) are defined in your .aspx page. ***

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                if (Session["WorkerID"] == null || Session["WorkerID"].ToString() == "")
                {
                    Response.Redirect("main.aspx");
                    return; // Stop execution after redirect
                }

                LoadWorkerData();
            }
        }

        //private void LoadWorkerData(object skillIds)


        private void LoadWorkerData()
        {
            try
            {
                con.Open();

                // 🌟 1) IF PROFILE NOT EXISTS → CREATE NEW DEFAULT PROFILE
                SqlCommand checkCmd = new SqlCommand(
                    "SELECT COUNT(*) FROM WorkerProfile WHERE WorkerID=@ID", con);
                checkCmd.Parameters.AddWithValue("@ID", Session["WorkerID"]);

                object result = checkCmd.ExecuteScalar();
                int count = (result != null) ? Convert.ToInt32(result) : 0;

                if (count == 0)
                {
                    SqlCommand insertCmd = new SqlCommand(
                        "INSERT INTO WorkerProfile (WorkerID, FullName, Experience, ShopName, Location, Skills, Photo) " +
                        "VALUES (@ID, '', '', '', '', '', '/images/defaultworker.png')", con);

                    insertCmd.Parameters.AddWithValue("@ID", Session["WorkerID"]);
                    insertCmd.ExecuteNonQuery();
                }

                // 🌟 2) NOW LOAD PROFILE DATA
                SqlCommand cmd = new SqlCommand("SELECT * FROM WorkerProfile WHERE WorkerID=@ID", con);
                cmd.Parameters.AddWithValue("@ID", Session["WorkerID"]);

                SqlDataReader dr = cmd.ExecuteReader();

                if (dr.Read())
                {
                    txtFullName.Text = dr["FullName"].ToString();
                    txtExperience.Text = dr["Experience"].ToString();
                    txtShop.Text = dr["ShopName"].ToString();
                    txtLocation.Text = dr["Location"].ToString();

                    // Old Skills/Services are loaded back into the HiddenField
                    hfServices.Value = dr["Skills"].ToString();
                    //hfServices.Value = skillIds;
                    //txtFullName.ToolTip = ConvertSkillsToNames(skillIds);

                    // --- PHOTO FIX ---
                    // Load the photo path from the DB
                    string dbPhotoPath = dr["Photo"].ToString();

                    // Set the image URL for display
                    if (!string.IsNullOrEmpty(dbPhotoPath))
                    {
                        // Use the Image control's property if you have one on the page
                        imgWorkerPhoto.ImageUrl = dbPhotoPath;
                        WorkerPhotoUrl = dbPhotoPath; // Also update the public property
                    }
                    else
                    {
                        imgWorkerPhoto.ImageUrl = "/images/defaultworker.png";
                        WorkerPhotoUrl = "/images/defaultworker.png";
                    }
                }
                dr.Close();
            }
            finally
            {
                con.Close();
            }
        }

        private string ConvertSkillsToNames(string skillIds)
        {
            if (string.IsNullOrEmpty(skillIds)) return "No Skills";
            string[] ids = skillIds.Split(',');
            string names = "";

            using (SqlConnection con2 = new SqlConnection(con.ConnectionString))
            {
                con2.Open();
                foreach (string id in ids)
                {
                    if (int.TryParse(id.Trim(), out int sid))
                    {
                        SqlCommand cmd = new SqlCommand("SELECT ServiceName FROM Services WHERE ServiceID=@sid", con2);
                        cmd.Parameters.AddWithValue("@sid", sid);
                        object result = cmd.ExecuteScalar();
                        if (result != null)
                            names += result.ToString() + ", ";
                    }
                }
            }

            return names.TrimEnd(',', ' ');
        }



        protected void btnUploadPhoto_Click(object sender, EventArgs e)
        {
            if (filePhoto.HasFile)
            {
                // --- Step 1: Check file size ---
                int fileSize = filePhoto.PostedFile.ContentLength; // in bytes
                int maxFileSize = 2 * 1024 * 1024; // 2 MB limit

                if (fileSize > maxFileSize)
                {
                    ScriptManager.RegisterStartupScript(this, this.GetType(),
                        "alert", "alert('Photo size too large! Please upload an image smaller than 2 MB.');", true);
                    return;
                }

                // --- Step 2: Optional - check file type ---
                string fileExt = Path.GetExtension(filePhoto.FileName).ToLower();
                if (fileExt != ".jpg" && fileExt != ".jpeg" && fileExt != ".png")
                {
                    ScriptManager.RegisterStartupScript(this, this.GetType(),
                        "alert", "alert('Only JPG or PNG image formats are allowed.');", true);
                    return;
                }

                // --- Step 3: Save file safely ---
                string fileName = Session["WorkerID"].ToString() + "_" + Path.GetFileName(filePhoto.FileName);
                string virtualPath = "WorkerPhotos/" + fileName;
                string savePath = Server.MapPath("~/" + virtualPath);

                string folderPath = Server.MapPath("~/WorkerPhotos/");
                if (!Directory.Exists(folderPath))
                {
                    Directory.CreateDirectory(folderPath);
                }

                filePhoto.SaveAs(savePath);

                try
                {
                    con.Open();
                    SqlCommand cmd = new SqlCommand(
                        "UPDATE WorkerProfile SET Photo=@photo WHERE WorkerID=@ID", con);
                    cmd.Parameters.AddWithValue("@photo", virtualPath);
                    cmd.Parameters.AddWithValue("@ID", Session["WorkerID"]);
                    cmd.ExecuteNonQuery();

                    imgWorkerPhoto.ImageUrl = virtualPath;
                    WorkerPhotoUrl = virtualPath;

                    ScriptManager.RegisterStartupScript(this, this.GetType(),
                        "alert", "alert('Photo uploaded successfully.');", true);
                }
                finally
                {
                    con.Close();
                }
            }
            else
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(),
                    "alert", "alert('Please select a file to upload.');", true);
            }
        }

        protected void btnUpdate_Click(object sender, EventArgs e)
        {
            int workerId = Convert.ToInt32(Session["WorkerID"]);
            string selectedSkills = hfServices.Value; // Should be comma-separated service IDs: "1,2,3"

            try
            {
                con.Open();

                // 1️⃣ UPDATE WORKER PROFILE
                SqlCommand updateCmd = new SqlCommand(
                    "UPDATE WorkerProfile SET FullName=@N, Experience=@E, ShopName=@SH, Location=@L, Skills=@S " +
                    "WHERE WorkerID=@ID", con);

                updateCmd.Parameters.AddWithValue("@N", txtFullName.Text);
                updateCmd.Parameters.AddWithValue("@E", txtExperience.Text);
                updateCmd.Parameters.AddWithValue("@SH", txtShop.Text);
                updateCmd.Parameters.AddWithValue("@L", txtLocation.Text);
                updateCmd.Parameters.AddWithValue("@S", selectedSkills);
                updateCmd.Parameters.AddWithValue("@ID", workerId);

                updateCmd.ExecuteNonQuery();

                //// 2️⃣ DELETE OLD SERVICES
                //SqlCommand deleteCmd = new SqlCommand(
                //    "DELETE FROM WorkerServices WHERE WorkerID=@ID", con);
                //deleteCmd.Parameters.AddWithValue("@ID", workerId);
                //deleteCmd.ExecuteNonQuery();

                //// 3️⃣ INSERT NEW SERVICES
                //if (!string.IsNullOrEmpty(selectedSkills))
                //{
                //    string[] services = selectedSkills.Split(',');

                //    foreach (string sID in services)
                //    {
                //        string trimmedID = sID.Trim();
                //        if (!string.IsNullOrEmpty(trimmedID))
                //        { 
                //            if (int.TryParse(trimmedID, out int serviceID))
                //            {
                //                SqlCommand insertCmd = new SqlCommand(
                //                    "INSERT INTO WorkerServices (WorkerID, ServiceID, IsActiveForService) VALUES (@WID, @SID, 1)", con);
                //                insertCmd.Parameters.AddWithValue("@WID", workerId);
                //                insertCmd.Parameters.AddWithValue("@SID", serviceID);
                //                insertCmd.ExecuteNonQuery();
                //            }
                //        }
                //    }
                //}

                // 3️⃣ INSERT NEW SERVICES
                if (!string.IsNullOrEmpty(selectedSkills))
                {
                    string[] services = selectedSkills.Split(',');

                    foreach (string sName in services)
                    {
                        string trimmedName = sName.Trim();
                        if (!string.IsNullOrEmpty(trimmedName))
                        {
                            // Find ServiceID using service name
                            SqlCommand findCmd = new SqlCommand(
                                "SELECT ServiceID FROM Services WHERE LOWER(ServiceName) = LOWER(@SName)", con);
                            findCmd.Parameters.AddWithValue("@SName", trimmedName);
                            object sidObj = findCmd.ExecuteScalar();

                            if (sidObj != null)
                            {
                                int serviceID = Convert.ToInt32(sidObj);
                                SqlCommand insertCmd = new SqlCommand(
                                    "INSERT INTO WorkerServices (WorkerID, ServiceID, IsActiveForService) VALUES (@WID, @SID, 1)", con);
                                insertCmd.Parameters.AddWithValue("@WID", workerId);
                                insertCmd.Parameters.AddWithValue("@SID", serviceID);
                                insertCmd.ExecuteNonQuery();
                            }
                        }
                    }
                }


                // ✅ SUCCESS ALERT
                ScriptManager.RegisterStartupScript(this, this.GetType(),
                    "alert", "alert('Profile & Services Updated Successfully');", true);

                // Reload profile data to reflect latest info
                LoadWorkerData();
            }
            catch (Exception ex)
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(),
                    "alert", "alert('ERROR: " + ex.Message.Replace("'", "") + "');", true);
            }
            finally
            {
                con.Close();
            }
        }


    }
}