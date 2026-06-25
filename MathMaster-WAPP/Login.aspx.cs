using System;

namespace MathMaster_WAPP
{
    public partial class Login : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            int userId;
            if (int.TryParse(txtUserId.Text.Trim(), out userId))
            {
                Session["UserID"] = userId;
                RedirectToReturnUrl();
            }
            else
            {
                lblMessage.Text = "Please enter a numeric UserID.";
            }
        }

        protected void btnTestUser_Click(object sender, EventArgs e)
        {
            Session["UserID"] = 1; // test user
            RedirectToReturnUrl();
        }

        private void RedirectToReturnUrl()
        {
            string returnUrl = Request.QueryString["returnUrl"];
            string quizId = Request.QueryString["quizId"];

            if (!string.IsNullOrEmpty(quizId))
            {
                int qid;
                if (int.TryParse(quizId, out qid))
                {
                    Session["QuizID"] = qid;
                }
            }

            if (!string.IsNullOrEmpty(returnUrl))
            {
                Response.Redirect(returnUrl);
            }
            else
            {
                Response.Redirect("QuizList.aspx");
            }
        }
    }
}
