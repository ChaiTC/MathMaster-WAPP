using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;

namespace MathMaster_WAPP
{
    public partial class ManageQuestions : System.Web.UI.Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["MathMasterDB"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["IsAdmin"] == null || !(Session["IsAdmin"] is bool) || !(bool)Session["IsAdmin"]) {
                Response.Redirect("AdminLogin.aspx");
                return;
            }

            if (!IsPostBack) LoadQuizzes();
        }

        private void LoadQuizzes()
        {
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                string q = "SELECT QuizID, QuizTitle FROM Quiz";
                SqlDataAdapter da = new SqlDataAdapter(q, conn);
                DataTable dt = new DataTable();
                da.Fill(dt);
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
            int quizId = Convert.ToInt32(ddlQuizzes.SelectedValue);
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                string q = "SELECT QuestionID, QuestionText, OptionA, OptionB, OptionC, OptionD, CorrectAnswer FROM Questions WHERE QuizID = @QuizID";
                SqlDataAdapter da = new SqlDataAdapter(q, conn);
                da.SelectCommand.Parameters.AddWithValue("@QuizID", quizId);
                DataTable dt = new DataTable();
                da.Fill(dt);
                gvQuestions.DataSource = dt;
                gvQuestions.DataBind();
            }
        }

        protected void btnAddQ_Click(object sender, EventArgs e)
        {
            Response.Redirect("AddQuestion.aspx");
        }

        protected void gvQuestions_RowCommand(object sender, System.Web.UI.WebControls.GridViewCommandEventArgs e)
        {
            int id = Convert.ToInt32(e.CommandArgument);
            if (e.CommandName == "EditQuestion")
            {
                Response.Redirect("AddQuestion.aspx?id=" + id);
            }
            else if (e.CommandName == "DeleteQuestion")
            {
                using (SqlConnection conn = new SqlConnection(connStr))
                {
                    string del = "DELETE FROM Questions WHERE QuestionID = @QID";
                    SqlCommand cmd = new SqlCommand(del, conn);
                    cmd.Parameters.AddWithValue("@QID", id);
                    conn.Open();
                    cmd.ExecuteNonQuery();
                    conn.Close();
                }
                LoadQuestionsForQuiz();
            }
        }
    }
}
