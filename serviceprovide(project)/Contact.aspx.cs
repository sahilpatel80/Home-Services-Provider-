using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Xml.Linq;

namespace serviceprovide_project_
{
    public partial class Contact1 : System.Web.UI.Page
    {
           


        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnSubmit_Click(object sender, EventArgs e)
        {
            string name = txtName.Text;
            string email = txtEmail.Text;
            string phone = txtPhone.Text;
            string service = ddlService.SelectedValue;
            string date = txtDate.Text;
            string address = txtAddress.Text;
            string message = txtMessage.Text;

            // TODO: Save to database or send email
            // For now, just show success (can use a Label or redirect)
            Response.Write("<script>alert('Thanks " + name + ", your message has been received!');</script>");
        }

        protected void btnClear_Click(object sender, EventArgs e)
        {
            txtName.Text = txtEmail.Text = txtPhone.Text = txtDate.Text = txtAddress.Text = txtMessage.Text = "";
            ddlService.SelectedIndex = 0;
        }
    }
}