using System;

namespace MathMaster_WAPP
{
    public partial class AdminLogin : System.Web.UI.Page
    {
        // simple password for testing; change as needed
        private const string AdminPassword = "adminpass";

        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            if (txtPassword.Text == AdminPassword)
            {
                Session["IsAdmin"] = true;
                Response.Redirect("AdminDashboard.aspx");
            }
            else
            {
                lblMsg.Text = "Invalid password.";
            }
        }
    }
}
