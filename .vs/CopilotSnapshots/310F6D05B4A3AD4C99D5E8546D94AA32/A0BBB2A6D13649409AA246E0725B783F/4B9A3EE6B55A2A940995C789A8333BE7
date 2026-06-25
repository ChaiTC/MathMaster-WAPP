using System;

namespace MathMaster_WAPP
{
    public partial class QuizResult : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["Score"] != null)
            {
                lblScore.Text = Session["Score"].ToString() + " / 1";
            }
        }
    }
}