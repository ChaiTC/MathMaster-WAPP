using System;

namespace MathMaster_WAPP
{
    public partial class AdminDashboard : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["IsAdmin"] == null || !(Session["IsAdmin"] is bool) || !(bool)Session["IsAdmin"]) {
                Response.Redirect("AdminLogin.aspx");
                return;
            }
        }

        protected void btnManageQuiz_Click(object sender, EventArgs e)
        {
            Response.Redirect("ManageQuiz.aspx");
        }

        protected void btnManageQuestions_Click(object sender, EventArgs e)
        {
            Response.Redirect("ManageQuestions.aspx");
        }
    }
}
