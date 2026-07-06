using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;

namespace MathMaster_WAPP
{
    public partial class AddQuestion : System.Web.UI.Page
    {
        private readonly string connStr = ConfigurationManager.ConnectionStrings["MathMasterDB"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            EnsureAdmin();

            if (!IsPostBack)
            {
                LoadQuizzes();

                int questionId;
                if (int.TryParse(Request.QueryString["id"], out questionId))
                {
                    LoadQuestion(questionId);
                }
                else
                {
                    int quizId;
                    if (int.TryParse(Request.QueryString["quizId"], out quizId) && ddlQuizSelect.Items.FindByValue(quizId.ToString()) != null)
                    {
                        ddlQuizSelect.SelectedValue = quizId.ToString();
                    }
                }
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

                ddlQuizSelect.DataSource = dt;
                ddlQuizSelect.DataTextField = "QuizTitle";
                ddlQuizSelect.DataValueField = "QuizID";
                ddlQuizSelect.DataBind();
            }
        }

        private void LoadQuestion(int id)
        {
            using (SqlConnection conn = new SqlConnection(connStr))
            using (SqlCommand cmd = new SqlCommand("SELECT QuizID, QuestionText, OptionA, OptionB, OptionC, OptionD, CorrectAnswer FROM Questions WHERE QuestionID = @QuestionID", conn))
            {
                cmd.Parameters.AddWithValue("@QuestionID", id);

                conn.Open();
                using (SqlDataReader reader = cmd.ExecuteReader())
                {
                    if (reader.Read())
                    {
                        ddlQuizSelect.SelectedValue = reader["QuizID"].ToString();
                        txtQuestion.Text = reader["QuestionText"].ToString();
                        txtA.Text = reader["OptionA"].ToString();
                        txtB.Text = reader["OptionB"].ToString();
                        txtC.Text = reader["OptionC"].ToString();
                        txtD.Text = reader["OptionD"].ToString();
                        ddlCorrect.SelectedValue = reader["CorrectAnswer"].ToString().Trim().ToUpperInvariant();
                    }
                }
            }
        }

        protected void btnSave_Click(object sender, EventArgs e)
        {
            if (ddlQuizSelect.Items.Count == 0)
            {
                lblMsg.Text = "Create a quiz before adding questions.";
                return;
            }

            if (string.IsNullOrWhiteSpace(txtQuestion.Text) ||
                string.IsNullOrWhiteSpace(txtA.Text) ||
                string.IsNullOrWhiteSpace(txtB.Text) ||
                string.IsNullOrWhiteSpace(txtC.Text) ||
                string.IsNullOrWhiteSpace(txtD.Text))
            {
                lblMsg.Text = "Question and all four options are required.";
                return;
            }

            int questionId;
            bool isEdit = int.TryParse(Request.QueryString["id"], out questionId);
            int quizId = Convert.ToInt32(ddlQuizSelect.SelectedValue);

            using (SqlConnection conn = new SqlConnection(connStr))
            using (SqlCommand cmd = new SqlCommand(isEdit
                ? "UPDATE Questions SET QuizID = @QuizID, QuestionText = @QuestionText, OptionA = @OptionA, OptionB = @OptionB, OptionC = @OptionC, OptionD = @OptionD, CorrectAnswer = @CorrectAnswer WHERE QuestionID = @QuestionID"
                : "INSERT INTO Questions (QuizID, QuestionText, OptionA, OptionB, OptionC, OptionD, CorrectAnswer) VALUES (@QuizID, @QuestionText, @OptionA, @OptionB, @OptionC, @OptionD, @CorrectAnswer)", conn))
            {
                cmd.Parameters.AddWithValue("@QuizID", quizId);
                cmd.Parameters.AddWithValue("@QuestionText", txtQuestion.Text.Trim());
                cmd.Parameters.AddWithValue("@OptionA", txtA.Text.Trim());
                cmd.Parameters.AddWithValue("@OptionB", txtB.Text.Trim());
                cmd.Parameters.AddWithValue("@OptionC", txtC.Text.Trim());
                cmd.Parameters.AddWithValue("@OptionD", txtD.Text.Trim());
                cmd.Parameters.AddWithValue("@CorrectAnswer", ddlCorrect.SelectedValue);

                if (isEdit)
                {
                    cmd.Parameters.AddWithValue("@QuestionID", questionId);
                }

                conn.Open();
                cmd.ExecuteNonQuery();
            }

            Response.Redirect("ManageQuestions.aspx");
        }

        protected void btnCancel_Click(object sender, EventArgs e)
        {
            Response.Redirect("ManageQuestions.aspx");
        }
    }
}
