using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace serviceprovide_project_s
{
    public partial class WorkerDashboard : System.Web.UI.Page
    {

        protected void Page_Load(object sender, EventArgs e)
        {

            if (Session["WorkerName"] != null)
            {
                lblWorkerName.Text = Session["WorkerName"].ToString();
            }
            else
            {
                // if not logged in, redirect to login page
                Response.Redirect("WorkerLogin.aspx");
            }
        }
    }
}