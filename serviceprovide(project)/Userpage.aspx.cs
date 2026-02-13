using System;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace serviceprovide_project_
{
    public partial class Userpage : Page
    
    {
        protected void Page_Load(object sender, EventArgs e)
        {

            if (Session["UserID"] == null || Session["UserRole"] == null || Session["UserRole"].ToString() != "User")
            {
                Response.Redirect("main.aspx");
                return;
            }

           
            if (!IsPostBack)
            {
                if (Session["Username"] != null)
                {
                    lblUserName.Text = Session["Username"].ToString();
                }
            }
        }

        protected void btnLogout_Click(object sender, EventArgs e)
        {
            Session.Clear();
            Response.Redirect("main.aspx");
        }
    }

}