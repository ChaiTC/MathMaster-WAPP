using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

namespace MathMaster_WAPP
{
    public partial class ManageQuestions : System.Web.UI.Page
    {
        private readonly string connStr = ConfigurationManager.ConnectionStrings["MathMasterDB"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            EnsureAdmin();

            if (!IsPostBack)
            {
                LoadQuizzes();
                LoadQuestionsForQuiz();
            }
        }

        private void EnsureAdmin()
        {
            if (Session["IsAdmin"] == null || !(Session["IsAdmin"] is bool) || !(bool)Session["IsAdmin"])
            {
                Response.Redirect("AdminLogin.aspx");
            }
        }

        private void LoadQuizzes()
        {
            using (SqlConnection conn = new SqlConnection(connStr))
            using (SqlCommand cmd = new SqlCommand("SELECT QuizID, QuizTitle FROM Quiz ORDER BY QuizTitle", conn))
            {
                DataTable dt = new DataTable();

                conn.Open();
                using (SqlDataReader reader = cmd.ExecuteReader())
                {
                    dt.Load(reader);
                }

                ddlQuizzes.DataSource = dt;
                ddlQuizzes.DataTextField = "QuizTitle";
                ddlQuizzes.DataValueField = "QuizID";
                ddlQuizzes.DataBind();
            }
        }

        protected void ddlQuizzes_SelectedIndexChanged(object sender, EventArgs e)
        {
            LoadQuestionsForQuiz();
        }

        private void LoadQuestionsForQuiz()
        {
            if (ddlQuizzes.Items.Count == 0)
            {
                gvQuestions.DataSource = null;
                gvQuestions.DataBind();
                lblMsg.Text = "Create a quiz before adding questions.";
                return;
            }

            int quizId = Convert.ToInt32(ddlQuizzes.SelectedValue);

            using (SqlConnection conn = new SqlConnection(connStr))
            using (SqlCommand cmd = new SqlCommand("SELECT QuestionID, QuestionText, OptionA, OptionB, OptionC, OptionD, CorrectAnswer FROM Questions WHERE QuizID = @QuizID ORDER BY QuestionID", conn))
            {
                cmd.Parameters.AddWithValue("@QuizID", quizId);

                DataTable dt = new DataTable();

                conn.Open();
                using (SqlDataReader reader = cmd.ExecuteReader())
                {
                    dt.Load(reader);
                }

                gvQuestions.DataSource = dt;
                gvQuestions.DataBind();
            }
        }

        protected void btnAddQ_Click(object sender, EventArgs e)
        {
            if (ddlQuizzes.Items.Count > 0)
            {
                Response.Redirect("AddQuestion.aspx?quizId=" + ddlQuizzes.SelectedValue);
            }

            Response.Redirect("AddQuestion.aspx");
        }

        protected void gvQuestions_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            int id;
            if (!int.TryParse(e.CommandArgument.ToString(), out id))
            {
                return;
            }

            if (e.CommandName == "EditQuestion")
            {
                Response.Redirect("AddQuestion.aspx?id=" + id);
            }
            else if (e.CommandName == "DeleteQuestion")
            {
                DeleteQuestion(id);
                lblMsg.Text = "Question deleted.";
                LoadQuestionsForQuiz();
            }
        }

        private void DeleteQuestion(int questionID)
        {
            using (SqlConnection conn = new SqlConnection(connStr))
            using (SqlCommand cmd = new SqlCommand("DELETE FROM Questions WHERE QuestionID = @QuestionID", conn))
            {
                cmd.Parameters.AddWithValue("@QuestionID", questionID);
                conn.Open();
                cmd.ExecuteNonQuery();
            }
        }
    }
}
