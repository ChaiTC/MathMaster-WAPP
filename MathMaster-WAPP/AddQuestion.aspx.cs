using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;

namespace MathMaster_WAPP
{
    public partial class AddQuestion : System.Web.UI.Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["MathMasterDB"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["IsAdmin"] == null || !(Session["IsAdmin"] is bool) || !(bool)Session["IsAdmin"]) {
                Response.Redirect("AdminLogin.aspx");
                return;
            }

            if (!IsPostBack)
            {
                LoadQuizzes();
                if (!string.IsNullOrEmpty(Request.QueryString["id"]))
                {
                    int id = Convert.ToInt32(Request.QueryString["id"]);
                    LoadQuestion(id);
                }
            }
        }

        private void LoadQuizzes()
        {
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                string q = "SELECT QuizID, QuizTitle FROM Quiz";
                SqlDataAdapter da = new SqlDataAdapter(q, conn);
                DataTable dt = new DataTable();
                da.Fill(dt);
                ddlQuizSelect.DataSource = dt;
                ddlQuizSelect.DataTextField = "QuizTitle";
                ddlQuizSelect.DataValueField = "QuizID";
                ddlQuizSelect.DataBind();
            }
        }

        private void LoadQuestion(int id)
        {
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                string q = "SELECT QuizID, QuestionText, OptionA, OptionB, OptionC, OptionD, CorrectAnswer FROM Questions WHERE QuestionID = @QID";
                SqlCommand cmd = new SqlCommand(q, conn);
                cmd.Parameters.AddWithValue("@QID", id);
                conn.Open();
                var reader = cmd.ExecuteReader();
                if (reader.Read())
                {
                    ddlQuizSelect.SelectedValue = reader["QuizID"].ToString();
                    txtQuestion.Text = reader["QuestionText"].ToString();
                    txtA.Text = reader["OptionA"].ToString();
                    txtB.Text = reader["OptionB"].ToString();
                    txtC.Text = reader["OptionC"].ToString();
                    txtD.Text = reader["OptionD"].ToString();
                    txtCorrect.Text = reader["CorrectAnswer"].ToString();
                }
                conn.Close();
            }
        }

        protected void btnSave_Click(object sender, EventArgs e)
        {
            if (string.IsNullOrWhiteSpace(txtQuestion.Text))
            {
                lblMsg.Text = "Question text required.";
                return;
            }

            int quizId = Convert.ToInt32(ddlQuizSelect.SelectedValue);
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                if (!string.IsNullOrEmpty(Request.QueryString["id"]))
                {
                    int id = Convert.ToInt32(Request.QueryString["id"]);
                    string upd = "UPDATE Questions SET QuizID=@QuizID, QuestionText=@Q, OptionA=@A, OptionB=@B, OptionC=@C, OptionD=@D, CorrectAnswer=@Corr WHERE QuestionID=@QID";
                    SqlCommand cmd = new SqlCommand(upd, conn);
                    cmd.Parameters.AddWithValue("@QuizID", quizId);
                    cmd.Parameters.AddWithValue("@Q", txtQuestion.Text.Trim());
                    cmd.Parameters.AddWithValue("@A", txtA.Text.Trim());
                    cmd.Parameters.AddWithValue("@B", txtB.Text.Trim());
                    cmd.Parameters.AddWithValue("@C", txtC.Text.Trim());
                    cmd.Parameters.AddWithValue("@D", txtD.Text.Trim());
                    cmd.Parameters.AddWithValue("@Corr", txtCorrect.Text.Trim());
                    cmd.Parameters.AddWithValue("@QID", id);
                    conn.Open();
                    cmd.ExecuteNonQuery();
                    conn.Close();
                }
                else
                {
                    string ins = "INSERT INTO Questions (QuizID, QuestionText, OptionA, OptionB, OptionC, OptionD, CorrectAnswer) VALUES (@QuizID, @Q, @A, @B, @C, @D, @Corr)";
                    SqlCommand cmd = new SqlCommand(ins, conn);
                    cmd.Parameters.AddWithValue("@QuizID", quizId);
                    cmd.Parameters.AddWithValue("@Q", txtQuestion.Text.Trim());
                    cmd.Parameters.AddWithValue("@A", txtA.Text.Trim());
                    cmd.Parameters.AddWithValue("@B", txtB.Text.Trim());
                    cmd.Parameters.AddWithValue("@C", txtC.Text.Trim());
                    cmd.Parameters.AddWithValue("@D", txtD.Text.Trim());
                    cmd.Parameters.AddWithValue("@Corr", txtCorrect.Text.Trim());
                    conn.Open();
                    cmd.ExecuteNonQuery();
                    conn.Close();
                }
            }
            Response.Redirect("ManageQuestions.aspx");
        }

        protected void btnCancel_Click(object sender, EventArgs e)
        {
            Response.Redirect("ManageQuestions.aspx");
        }
    }
}
