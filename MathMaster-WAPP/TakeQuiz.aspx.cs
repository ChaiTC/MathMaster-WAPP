using System;
using System.Configuration;
using System.Data.SqlClient;

namespace MathMaster_WAPP
{
    public partial class TakeQuiz : System.Web.UI.Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["MathMasterDB"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadQuestion();
            }
        }

        private void LoadQuestion()
        {
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                string query = "SELECT TOP 1 * FROM Questions";

                SqlCommand cmd = new SqlCommand(query, conn);

                conn.Open();

                SqlDataReader reader = cmd.ExecuteReader();

                if (reader.Read())
                {
                    lblQuestion.Text = reader["QuestionText"].ToString();

                    rblQuestion1.Items.Clear();

                    rblQuestion1.Items.Add(reader["OptionA"].ToString());
                    rblQuestion1.Items.Add(reader["OptionB"].ToString());
                    rblQuestion1.Items.Add(reader["OptionC"].ToString());
                    rblQuestion1.Items.Add(reader["OptionD"].ToString());

                    ViewState["CorrectAnswer"] = reader["CorrectAnswer"].ToString();
                }

                conn.Close();
            }
        }

        protected void btnSubmit_Click(object sender, EventArgs e)
        {
            int score = 0;

            string selectedAnswer = "";

            if (rblQuestion1.SelectedItem != null)
            {
                selectedAnswer = rblQuestion1.SelectedItem.Text;
            }

            string correctLetter = ViewState["CorrectAnswer"].ToString();

            string correctAnswer = "";

            switch (correctLetter)
            {
                case "A":
                    correctAnswer = rblQuestion1.Items[0].Text;
                    break;

                case "B":
                    correctAnswer = rblQuestion1.Items[1].Text;
                    break;

                case "C":
                    correctAnswer = rblQuestion1.Items[2].Text;
                    break;

                case "D":
                    correctAnswer = rblQuestion1.Items[3].Text;
                    break;
            }

            if (selectedAnswer == correctAnswer)
            {
                score = 1;
            }

            
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                string insertQuery = @"INSERT INTO QuizResults
                          (UserID, QuizID, Score, AttemptDate)
                          VALUES
                          (@UserID, @QuizID, @Score, @AttemptDate)";

                SqlCommand cmd = new SqlCommand(insertQuery, conn);

                cmd.Parameters.AddWithValue("@UserID", 1);
                cmd.Parameters.AddWithValue("@QuizID", 1);
                cmd.Parameters.AddWithValue("@Score", score);
                cmd.Parameters.AddWithValue("@AttemptDate", DateTime.Now);

                conn.Open();
                cmd.ExecuteNonQuery();
                conn.Close();
            }
            Session["Score"] = score;
            Response.Redirect("QuizResult.aspx");
        }
    }
}