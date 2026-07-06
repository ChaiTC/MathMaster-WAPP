using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

namespace MathMaster_WAPP
{
    public partial class QuizList : System.Web.UI.Page
    {
        private readonly string connStr = ConfigurationManager.ConnectionStrings["MathMasterDB"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadQuiz();
            }
        }

        private void LoadQuiz()
        {
            using (SqlConnection conn = new SqlConnection(connStr))
            using (SqlCommand cmd = new SqlCommand("SELECT QuizID, QuizTitle, Description FROM Quiz ORDER BY QuizID", conn))
            {
                DataTable dt = new DataTable();

                conn.Open();
                using (SqlDataReader reader = cmd.ExecuteReader())
                {
                    dt.Load(reader);
                }

                rptQuiz.DataSource = dt;
                rptQuiz.DataBind();
            }
        }

        protected void btnStart_Command(object sender, CommandEventArgs e)
        {
            int quizID = Convert.ToInt32(e.CommandArgument);
            Session["QuizID"] = quizID;

            Response.Redirect("TakeQuiz.aspx?quizId=" + quizID);
        }
    }
}
