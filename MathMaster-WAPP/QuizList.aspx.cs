using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;

namespace MathMaster_WAPP
{
    public partial class QuizList : System.Web.UI.Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["MathMasterDB"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadQuiz();
            }
        }

        private void LoadQuiz()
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

        protected void gvQuiz_RowCommand(object sender, System.Web.UI.WebControls.GridViewCommandEventArgs e)
        {
            if (e.CommandName == "StartQuiz")
            {
                int quizID = Convert.ToInt32(e.CommandArgument);

                // enforce login: redirect to Login.aspx if UserID not present
                if (Session["UserID"] == null)
                {
                    Response.Redirect("Login.aspx?returnUrl=TakeQuiz.aspx&quizId=" + quizID);
                    return;
                }

                Session["QuizID"] = quizID;

                Response.Redirect("TakeQuiz.aspx");
            }
        }
    }
}