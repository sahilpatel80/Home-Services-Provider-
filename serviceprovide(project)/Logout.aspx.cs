//using System;
//using System.Data.SqlClient;
//using System.Web;

//public partial class Logout : System.Web.UI.Page
//{
//    protected void Page_Load(object sender, EventArgs e)
//    {
//        // Clear session data
//        Session.Clear();
//        Session.Abandon();

//        // Optionally clear authentication cookie
//        if (Request.Cookies[".ASPXAUTH"] != null)
//        {
//            HttpCookie cookie = new HttpCookie(".ASPXAUTH");
//            cookie.Expires = DateTime.Now.AddDays(-1);
//            Response.Cookies.Add(cookie);
//        }

//        // Redirect to login page
//        Response.Redirect("main.aspx");
//    }
//    protected void btnLogout_Click(object sender, EventArgs e)
//    {
//        if (Session["WorkerID"] != null)
//        {
//            int workerID = Convert.ToInt32(Session["WorkerID"]);

//            using (SqlConnection con = new SqlConnection(connectionString))
//            {
//                con.Open();
//                SqlCommand cmd = new SqlCommand(
//                    "UPDATE WorkerProfile SET IsActive = 0 WHERE WorkerID=@ID", con);

//                cmd.Parameters.AddWithValue("@ID", workerID);
//                cmd.ExecuteNonQuery();
//            }
//        }

//        // logout session clear
//        Session.Clear();
//        Session.Abandon();

//        Response.Redirect("main.aspx");
//    }

//}
using System;
using System.Data.SqlClient;
using System.Web;

public partial class Logout : System.Web.UI.Page
{
    private readonly string connectionString =
        @"Data Source=(LocalDB)\MSSQLLocalDB;
          AttachDbFilename=C:\Users\DELL\OneDrive\Documents\Service_DB.mdf;
          Integrated Security=True;
          Connect Timeout=30";

    protected void Page_Load(object sender, EventArgs e)
    {
        // If page loaded due to logout button, call LogoutUser
        LogoutUser();
    }

    protected void btnLogout_Click(object sender, EventArgs e)
    {
        LogoutUser();
    }

    private void LogoutUser()
    {
        // If worker is logged in, set inactive
        if (Session["WorkerID"] != null)
        {
            int workerID = Convert.ToInt32(Session["WorkerID"]);

            using (SqlConnection con = new SqlConnection(connectionString))
            {
                con.Open();

                SqlCommand cmd = new SqlCommand(
                    "UPDATE WorkerProfile SET IsActive = 0 WHERE WorkerID=@ID", con);

                cmd.Parameters.AddWithValue("@ID", workerID);
                cmd.ExecuteNonQuery();
            }
        }

        // Clear session
        Session.Clear();
        Session.Abandon();

        // Delete auth cookie if exists
        if (Request.Cookies[".ASPXAUTH"] != null)
        {
            HttpCookie cookie = new HttpCookie(".ASPXAUTH");
            cookie.Expires = DateTime.Now.AddDays(-1);
            Response.Cookies.Add(cookie);
        }

        // Redirect to main page
        Response.Redirect("main.aspx");
    }
}
