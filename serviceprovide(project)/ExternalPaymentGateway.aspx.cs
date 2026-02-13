using System;
using System.Web.UI;

namespace serviceprovide_project_
{
    public partial class ExternalPaymentGateway : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                string method = Request.QueryString["method"];

                if (!string.IsNullOrEmpty(method))
                {
                    lblMethod.Text = $"You selected <b>{method}</b> payment method.";
                }
                else
                {
                    lblMethod.Text = "No payment method detected.";
                }
            }
        }

        protected void btnConfirmPayment_Click(object sender, EventArgs e)
        {
            // Simulate payment success — you can add logic to mark as 'Paid' in DB if needed
            string method = Request.QueryString["method"];
            Response.Redirect($"Confirmation.aspx?status={method}_Success");
        }
    }
}
