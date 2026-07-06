using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;

namespace MathMaster_WAPP
{
    public partial class TakeQuiz : System.Web.UI.Page
    {
        private readonly string connStr = ConfigurationManager.ConnectionStrings["MathMasterDB"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                SetQuizId();
                LoadQuestions();
                Session["CurrentQuestionIndex"] = 0;
                EnsureAnswersList();
                ShowQuestion(0);
            }
        }

        private void SetQuizId()
        {
            int quizID;
            if (int.TryParse(Request.QueryString["quizId"], out quizID))
            {
                Session["QuizID"] = quizID;
            }

            if (Session["QuizID"] == null)
            {
                Response.Redirect("QuizList.aspx");
            }
        }

        private void LoadQuestions()
        {
            if (Session["QuizID"] == null)
            {
                Response.Redirect("QuizList.aspx");
                return;
            }

            int quizID = Convert.ToInt32(Session["QuizID"]);

            using (SqlConnection conn = new SqlConnection(connStr))
            using (SqlCommand cmd = new SqlCommand("SELECT QuestionID, QuestionText, OptionA, OptionB, OptionC, OptionD, CorrectAnswer FROM Questions WHERE QuizID = @QuizID ORDER BY QuestionID", conn))
            {
                cmd.Parameters.AddWithValue("@QuizID", quizID);

                DataTable dt = new DataTable();

                conn.Open();
                using (SqlDataReader reader = cmd.ExecuteReader())
                {
                    dt.Load(reader);
                }

                Session["Questions"] = dt;
            }
        }

        private void EnsureAnswersList()
        {
            DataTable dt = Session["Questions"] as DataTable;
            if (dt == null)
            {
                Session["Answers"] = new string[0];
                return;
            }

            string[] answers = Session["Answers"] as string[];
            if (answers == null || answers.Length != dt.Rows.Count)
            {
                Session["Answers"] = new string[dt.Rows.Count];
            }
        }

        private void ShowQuestion(int index)
        {
            DataTable dt = Session["Questions"] as DataTable;
            if (dt == null || dt.Rows.Count == 0)
            {
                lblMessage.Text = "No questions are available for this quiz.";
                lblQuestionNumber.Text = "";
                lblQuestion.Text = "";
                rblQuestion1.Items.Clear();
                btnPrev.Enabled = false;
                btnNext.Enabled = false;
                btnSubmit.Enabled = false;
                return;
            }

            if (index < 0)
            {
                index = 0;
            }

            if (index >= dt.Rows.Count)
            {
                index = dt.Rows.Count - 1;
            }

            DataRow row = dt.Rows[index];

            lblMessage.Text = "";
            lblQuestionNumber.Text = string.Format("Question {0} of {1}", index + 1, dt.Rows.Count);
            lblQuestion.Text = row["QuestionText"].ToString();

            rblQuestion1.Items.Clear();
            rblQuestion1.Items.Add(row["OptionA"].ToString());
            rblQuestion1.Items.Add(row["OptionB"].ToString());
            rblQuestion1.Items.Add(row["OptionC"].ToString());
            rblQuestion1.Items.Add(row["OptionD"].ToString());

            string[] answers = Session["Answers"] as string[];
            if (answers != null && !string.IsNullOrEmpty(answers[index]))
            {
                for (int i = 0; i < rblQuestion1.Items.Count; i++)
                {
                    if (rblQuestion1.Items[i].Text == answers[index])
                    {
                        rblQuestion1.SelectedIndex = i;
                        break;
                    }
                }
            }
            else
            {
                rblQuestion1.ClearSelection();
            }

            btnPrev.Enabled = index > 0;
            btnNext.Enabled = index < dt.Rows.Count - 1;
            btnSubmit.Enabled = true;

            Session["CurrentQuestionIndex"] = index;
        }

        protected void btnNext_Click(object sender, EventArgs e)
        {
            SaveCurrentAnswer();
            int idx = Convert.ToInt32(Session["CurrentQuestionIndex"]);
            ShowQuestion(idx + 1);
        }

        protected void btnPrev_Click(object sender, EventArgs e)
        {
            SaveCurrentAnswer();
            int idx = Convert.ToInt32(Session["CurrentQuestionIndex"]);
            ShowQuestion(idx - 1);
        }

        private void SaveCurrentAnswer()
        {
            int idx = Convert.ToInt32(Session["CurrentQuestionIndex"]);
            string[] answers = Session["Answers"] as string[];
            if (answers == null || idx < 0 || idx >= answers.Length)
            {
                return;
            }

            answers[idx] = rblQuestion1.SelectedItem != null ? rblQuestion1.SelectedItem.Text : null;
            Session["Answers"] = answers;
        }

        protected void btnSubmit_Click(object sender, EventArgs e)
        {
            SaveCurrentAnswer();

            DataTable dt = Session["Questions"] as DataTable;
            string[] answers = Session["Answers"] as string[];
            if (dt == null || dt.Rows.Count == 0)
            {
                lblMessage.Text = "No questions are available for this quiz.";
                return;
            }

            int total = dt.Rows.Count;
            int score = 0;

            for (int i = 0; i < total; i++)
            {
                string correctAnswer = GetCorrectAnswerText(dt.Rows[i]);

                if (answers != null && !string.IsNullOrEmpty(answers[i]) && answers[i] == correctAnswer)
                {
                    score++;
                }
            }

            int userId = 1;
            if (Session["UserID"] != null)
            {
                userId = Convert.ToInt32(Session["UserID"]);
            }

            int quizID = Convert.ToInt32(Session["QuizID"]);

            using (SqlConnection conn = new SqlConnection(connStr))
            using (SqlCommand cmd = new SqlCommand("INSERT INTO QuizResults (UserID, QuizID, Score, AttemptDate) VALUES (@UserID, @QuizID, @Score, @AttemptDate)", conn))
            {
                cmd.Parameters.AddWithValue("@UserID", userId);
                cmd.Parameters.AddWithValue("@QuizID", quizID);
                cmd.Parameters.AddWithValue("@Score", score);
                cmd.Parameters.AddWithValue("@AttemptDate", DateTime.Now);

                conn.Open();
                cmd.ExecuteNonQuery();
            }

            Session["Score"] = score;
            Session["TotalQuestions"] = total;
            Session["QuizID"] = quizID;

            Response.Redirect("QuizResult.aspx");
        }

        private string GetCorrectAnswerText(DataRow row)
        {
            string correctLetter = row["CorrectAnswer"].ToString().Trim().ToUpperInvariant();

            switch (correctLetter)
            {
                case "A":
                    return row["OptionA"].ToString();
                case "B":
                    return row["OptionB"].ToString();
                case "C":
                    return row["OptionC"].ToString();
                case "D":
                    return row["OptionD"].ToString();
                default:
                    return row["CorrectAnswer"].ToString();
            }
        }
    }
}
