using System;

namespace MathMaster_WAPP
{
    public partial class QuizResult : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["Score"] != null && Session["TotalQuestions"] != null)
            {
                lblScore.Text = Session["Score"].ToString() + " / " + Session["TotalQuestions"].ToString();
            }
            else
            {
                Response.Redirect("QuizList.aspx");
            }
        }
    }
}
