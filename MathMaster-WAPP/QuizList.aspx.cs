using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace MathMaster_WAPP
{
    public partial class QuizList : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            
        }

        protected void btnQuiz1_Click(object sender, EventArgs e)
        {
            Response.Redirect("TakeQuiz.aspx");
        }

        protected void btnQuiz2_Click(object sender, EventArgs e)
        {
            Response.Redirect("TakeQuiz.aspx");
        }
    }
}