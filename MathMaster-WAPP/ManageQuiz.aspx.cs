using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

namespace MathMaster_WAPP
{
    public partial class ManageQuiz : System.Web.UI.Page
    {
        private readonly string connStr = ConfigurationManager.ConnectionStrings["MathMasterDB"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            EnsureAdmin();

            if (!IsPostBack)
            {
                LoadQuizzes();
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
            using (SqlCommand cmd = new SqlCommand("SELECT QuizID, QuizTitle, Description FROM Quiz ORDER BY QuizID", conn))
            {
                DataTable dt = new DataTable();

                conn.Open();
                using (SqlDataReader reader = cmd.ExecuteReader())
                {
                    dt.Load(reader);
                }

                gvQuiz.DataSource = dt;
                gvQuiz.DataBind();
            }
        }

        protected void btnAdd_Click(object sender, EventArgs e)
        {
            Response.Redirect("AddQuiz.aspx");
        }

        protected void gvQuiz_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            int id;
            if (!int.TryParse(e.CommandArgument.ToString(), out id))
            {
                return;
            }

            if (e.CommandName == "EditQuiz")
            {
                Response.Redirect("AddQuiz.aspx?id=" + id);
            }
            else if (e.CommandName == "DeleteQuiz")
            {
                DeleteQuiz(id);
                lblMsg.Text = "Quiz deleted.";
                LoadQuizzes();
            }
        }

        private void DeleteQuiz(int quizID)
        {
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                conn.Open();

                using (SqlCommand deleteResults = new SqlCommand("DELETE FROM QuizResults WHERE QuizID = @QuizID", conn))
                {
                    deleteResults.Parameters.AddWithValue("@QuizID", quizID);
                    deleteResults.ExecuteNonQuery();
                }

                using (SqlCommand deleteQuestions = new SqlCommand("DELETE FROM Questions WHERE QuizID = @QuizID", conn))
                {
                    deleteQuestions.Parameters.AddWithValue("@QuizID", quizID);
                    deleteQuestions.ExecuteNonQuery();
                }

                using (SqlCommand deleteQuiz = new SqlCommand("DELETE FROM Quiz WHERE QuizID = @QuizID", conn))
                {
                    deleteQuiz.Parameters.AddWithValue("@QuizID", quizID);
                    deleteQuiz.ExecuteNonQuery();
                }
            }
        }
    }
}
