using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace serviceprovide_project_
{
    public partial class VerifyOtp : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void btnVerify_Click(object sender, EventArgs e)
        {
            if (Session["OTP"] != null)
            {
                string generatedOtp = Session["OTP"].ToString();
                string enteredOtp = txtOtp.Text.Trim();

                if (generatedOtp == enteredOtp)
                {
                    lblMessage.Text = "✅ OTP Verified Successfully!";
                    lblMessage.ForeColor = System.Drawing.Color.Green;

                    // After successful OTP login, redirect user
                    Response.Redirect("Dashboard.aspx"); // create your dashboard page
                }
                else
                {
                    lblMessage.Text = "❌ Invalid OTP. Please try again.";
                    lblMessage.ForeColor = System.Drawing.Color.Red;
                }
            }
            else
            {
                lblMessage.Text = "OTP session expired. Please request again.";
                lblMessage.ForeColor = System.Drawing.Color.Orange;
            }
        }
    }
}
