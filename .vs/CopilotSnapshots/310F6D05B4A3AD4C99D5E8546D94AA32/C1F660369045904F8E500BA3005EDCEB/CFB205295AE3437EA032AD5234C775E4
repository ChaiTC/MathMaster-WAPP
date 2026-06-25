using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;

namespace MathMaster_WAPP
{
    public partial class TakeQuiz : System.Web.UI.Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["MathMasterDB"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            // enforce login: redirect to Login.aspx if UserID missing
            if (Session["UserID"] == null)
            {
                string quizIdParam = Session["QuizID"] != null ? Session["QuizID"].ToString() : string.Empty;
                string url = "Login.aspx?returnUrl=TakeQuiz.aspx";
                if (!string.IsNullOrEmpty(quizIdParam)) url += "&quizId=" + quizIdParam;
                Response.Redirect(url);
                return;
            }

            if (!IsPostBack)
            {
                LoadQuestions();
                Session["CurrentQuestionIndex"] = 0;
                EnsureAnswersList();
                ShowQuestion(0);
            }
        }

        private void LoadQuestions()
        {
            if (Session["QuizID"] == null)
            {
                Response.Write("QuizID is NULL");
                Response.End();
            }

            int quizID = Convert.ToInt32(Session["QuizID"]);

            using (SqlConnection conn = new SqlConnection(connStr))
            {
                string query = "SELECT QuestionID, QuestionText, OptionA, OptionB, OptionC, OptionD, CorrectAnswer FROM Questions WHERE QuizID = @QuizID";

                SqlDataAdapter da = new SqlDataAdapter(query, conn);
                da.SelectCommand.Parameters.AddWithValue("@QuizID", quizID);

                DataTable dt = new DataTable();
                da.Fill(dt);

                Session["Questions"] = dt;
            }
        }

        private void EnsureAnswersList()
        {
            if (Session["Answers"] == null)
            {
                var dt = Session["Questions"] as DataTable;
                string[] answers = new string[dt.Rows.Count];
                Session["Answers"] = answers;
            }
        }

        private void ShowQuestion(int index)
        {
            var dt = Session["Questions"] as DataTable;
            if (dt == null || dt.Rows.Count == 0) return;

            if (index < 0) index = 0;
            if (index >= dt.Rows.Count) index = dt.Rows.Count - 1;

            DataRow row = dt.Rows[index];

            lblQuestionNumber.Text = string.Format("Question {0} of {1}", index + 1, dt.Rows.Count);
            lblQuestion.Text = row["QuestionText"].ToString();

            rblQuestion1.Items.Clear();
            rblQuestion1.Items.Add(row["OptionA"].ToString());
            rblQuestion1.Items.Add(row["OptionB"].ToString());
            rblQuestion1.Items.Add(row["OptionC"].ToString());
            rblQuestion1.Items.Add(row["OptionD"].ToString());

            ViewState["CorrectAnswer"] = row["CorrectAnswer"].ToString();

            // restore previously selected answer if any
            var answers = Session["Answers"] as string[];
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

            // update navigation button states
            btnPrev.Enabled = index > 0;
            btnNext.Enabled = index < dt.Rows.Count - 1;

            Session["CurrentQuestionIndex"] = index;
        }

        protected void btnNext_Click(object sender, EventArgs e)
        {
            SaveCurrentAnswer();
            int idx = Convert.ToInt32(Session["CurrentQuestionIndex"]);
            idx++;
            ShowQuestion(idx);
        }

        protected void btnPrev_Click(object sender, EventArgs e)
        {
            SaveCurrentAnswer();
            int idx = Convert.ToInt32(Session["CurrentQuestionIndex"]);
            idx--;
            ShowQuestion(idx);
        }

        private void SaveCurrentAnswer()
        {
            int idx = Convert.ToInt32(Session["CurrentQuestionIndex"]);
            var answers = Session["Answers"] as string[];
            if (answers == null) return;

            if (rblQuestion1.SelectedItem != null)
            {
                answers[idx] = rblQuestion1.SelectedItem.Text;
            }
            else
            {
                answers[idx] = null;
            }

            Session["Answers"] = answers;
        }

        protected void btnSubmit_Click(object sender, EventArgs e)
        {
            SaveCurrentAnswer();

            var dt = Session["Questions"] as DataTable;
            var answers = Session["Answers"] as string[];
            if (dt == null) return;

            int total = dt.Rows.Count;
            int score = 0;

            for (int i = 0; i < total; i++)
            {
                string correctLetter = dt.Rows[i]["CorrectAnswer"].ToString();
                string correctAnswer = "";
                switch (correctLetter)
                {
                    case "A":
                        correctAnswer = dt.Rows[i]["OptionA"].ToString();
                        break;
                    case "B":
                        correctAnswer = dt.Rows[i]["OptionB"].ToString();
                        break;
                    case "C":
                        correctAnswer = dt.Rows[i]["OptionC"].ToString();
                        break;
                    case "D":
                        correctAnswer = dt.Rows[i]["OptionD"].ToString();
                        break;
                }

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
            {
                string insertQuery = @"INSERT INTO QuizResults (UserID, QuizID, Score, AttemptDate) VALUES (@UserID, @QuizID, @Score, @AttemptDate)";
                SqlCommand cmd = new SqlCommand(insertQuery, conn);
                cmd.Parameters.AddWithValue("@UserID", userId);
                cmd.Parameters.AddWithValue("@QuizID", quizID);
                cmd.Parameters.AddWithValue("@Score", score);
                cmd.Parameters.AddWithValue("@AttemptDate", DateTime.Now);
                conn.Open();
                cmd.ExecuteNonQuery();
                conn.Close();
            }

Session["Score"] = score;
Session["TotalQuestions"] = total;
Response.Redirect("QuizResult.aspx");
        }
    }
}
