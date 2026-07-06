using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Assignment
{
    public partial class Profile : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                string name = "Student Name";
                string role = "student";

                if (Session["email"] != null)
                {
                    name = Session["email"].ToString();
                }

                if (Session["role"] != null)
                {
                    role = Session["role"].ToString();
                }

                lblHeaderName.Text = name;
                lblSideName.Text = name;
                lblMainName.Text = name;

                lblHeaderRole.Text = role;
                lblSideRole.Text = role;
                lblMainRole.Text = role;
            }
        }

        protected void btnSearch_Click(object sender, EventArgs e)
        {
            Response.Redirect("Search.aspx?keyword=" + txtSearch.Text);
        }
    }
}