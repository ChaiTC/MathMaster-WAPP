using System;
using System.Configuration;
using System.Data.SqlClient;

namespace MathMaster_WAPP
{
    public partial class AddQuiz : System.Web.UI.Page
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
                if (!string.IsNullOrEmpty(Request.QueryString["id"]))
                {
                    int id = Convert.ToInt32(Request.QueryString["id"]);
                    LoadQuiz(id);
                }
            }
        }

        private void LoadQuiz(int id)
        {
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                string q = "SELECT QuizTitle, Description FROM Quiz WHERE QuizID = @QuizID";
                SqlCommand cmd = new SqlCommand(q, conn);
                cmd.Parameters.AddWithValue("@QuizID", id);
                conn.Open();
                var reader = cmd.ExecuteReader();
                if (reader.Read())
                {
                    txtTitle.Text = reader["QuizTitle"].ToString();
                    txtDesc.Text = reader["Description"].ToString();
                }
                conn.Close();
            }
        }

        protected void btnSave_Click(object sender, EventArgs e)
        {
            if (string.IsNullOrWhiteSpace(txtTitle.Text))
            {
                lblMsg.Text = "Title is required.";
                return;
            }

            using (SqlConnection conn = new SqlConnection(connStr))
            {
                if (!string.IsNullOrEmpty(Request.QueryString["id"]))
                {
                    int id = Convert.ToInt32(Request.QueryString["id"]);
                    string upd = "UPDATE Quiz SET QuizTitle = @Title, Description = @Desc WHERE QuizID = @QuizID";
                    SqlCommand cmd = new SqlCommand(upd, conn);
                    cmd.Parameters.AddWithValue("@Title", txtTitle.Text.Trim());
                    cmd.Parameters.AddWithValue("@Desc", txtDesc.Text.Trim());
                    cmd.Parameters.AddWithValue("@QuizID", id);
                    conn.Open();
                    cmd.ExecuteNonQuery();
                    conn.Close();
                }
                else
                {
                    string ins = "INSERT INTO Quiz (QuizTitle, Description) VALUES (@Title, @Desc)";
                    SqlCommand cmd = new SqlCommand(ins, conn);
                    cmd.Parameters.AddWithValue("@Title", txtTitle.Text.Trim());
                    cmd.Parameters.AddWithValue("@Desc", txtDesc.Text.Trim());
                    conn.Open();
                    cmd.ExecuteNonQuery();
                    conn.Close();
                }
            }
            Response.Redirect("ManageQuiz.aspx");
        }

        protected void btnCancel_Click(object sender, EventArgs e)
        {
            Response.Redirect("ManageQuiz.aspx");
        }
    }
}
