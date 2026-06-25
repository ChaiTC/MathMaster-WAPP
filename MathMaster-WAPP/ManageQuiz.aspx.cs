using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;

namespace MathMaster_WAPP
{
    public partial class ManageQuiz : System.Web.UI.Page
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
                string query = "SELECT QuizID, QuizTitle, Description FROM Quiz";
                SqlDataAdapter da = new SqlDataAdapter(query, conn);
                DataTable dt = new DataTable();
                da.Fill(dt);
                gvQuiz.DataSource = dt;
                gvQuiz.DataBind();
            }
        }

        protected void btnAdd_Click(object sender, EventArgs e)
        {
            Response.Redirect("AddQuiz.aspx");
        }

        protected void gvQuiz_RowCommand(object sender, System.Web.UI.WebControls.GridViewCommandEventArgs e)
        {
            int id = Convert.ToInt32(e.CommandArgument);
            if (e.CommandName == "EditQuiz")
            {
                Response.Redirect("AddQuiz.aspx?id=" + id);
            }
            else if (e.CommandName == "DeleteQuiz")
            {
                using (SqlConnection conn = new SqlConnection(connStr))
                {
                    string deleteQ = "DELETE FROM Quiz WHERE QuizID = @QuizID";
                    SqlCommand cmd = new SqlCommand(deleteQ, conn);
                    cmd.Parameters.AddWithValue("@QuizID", id);
                    conn.Open();
                    cmd.ExecuteNonQuery();
                    conn.Close();
                }
                LoadQuizzes();
            }
        }
    }
}
