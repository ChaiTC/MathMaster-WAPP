using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace MathMaster_WAPP
{
    public partial class TakeQuiz : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnSubmit_Click(object sender, EventArgs e)
        {
            int score = 0;

            if (rblQuestion1.SelectedValue == "10")
            {
                score = 1;
            }

            Session["Score"] = score;

            Response.Redirect("QuizResult.aspx");
        }
    }
}