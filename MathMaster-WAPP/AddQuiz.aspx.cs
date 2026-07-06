using System;
using System.Configuration;
using System.Data.SqlClient;

namespace MathMaster_WAPP
{
    public partial class AddQuiz : System.Web.UI.Page
    {
        private readonly string connStr = ConfigurationManager.ConnectionStrings["MathMasterDB"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            EnsureAdmin();

            if (!IsPostBack)
            {
                int id;
                if (int.TryParse(Request.QueryString["id"], out id))
                {
                    LoadQuiz(id);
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

        private void LoadQuiz(int id)
        {
            using (SqlConnection conn = new SqlConnection(connStr))
            using (SqlCommand cmd = new SqlCommand("SELECT QuizTitle, Description FROM Quiz WHERE QuizID = @QuizID", conn))
            {
                cmd.Parameters.AddWithValue("@QuizID", id);

                conn.Open();
                using (SqlDataReader reader = cmd.ExecuteReader())
                {
                    if (reader.Read())
                    {
                        txtTitle.Text = reader["QuizTitle"].ToString();
                        txtDesc.Text = reader["Description"].ToString();
                    }
                }
            }
        }

        protected void btnSave_Click(object sender, EventArgs e)
        {
            if (string.IsNullOrWhiteSpace(txtTitle.Text))
            {
                lblMsg.Text = "Title is required.";
                return;
            }

            int id;
            bool isEdit = int.TryParse(Request.QueryString["id"], out id);

            using (SqlConnection conn = new SqlConnection(connStr))
            using (SqlCommand cmd = new SqlCommand(isEdit
                ? "UPDATE Quiz SET QuizTitle = @Title, Description = @Description WHERE QuizID = @QuizID"
                : "INSERT INTO Quiz (QuizTitle, Description) VALUES (@Title, @Description)", conn))
            {
                cmd.Parameters.AddWithValue("@Title", txtTitle.Text.Trim());
                cmd.Parameters.AddWithValue("@Description", txtDesc.Text.Trim());

                if (isEdit)
                {
                    cmd.Parameters.AddWithValue("@QuizID", id);
                }

                conn.Open();
                cmd.ExecuteNonQuery();
            }

            Response.Redirect("ManageQuiz.aspx");
        }

        protected void btnCancel_Click(object sender, EventArgs e)
        {
            Response.Redirect("ManageQuiz.aspx");
        }
    }
}
