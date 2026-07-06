using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Assignment
{
    public partial class Teachers : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnSearch_Click(object sender, EventArgs e)
        {
            Response.Redirect("Search.aspx?keyword=" + txtSearch.Text);
        }

        protected void btnTutorSearch_Click(object sender, EventArgs e)
        {
            Response.Redirect("Teachers.aspx?search=" + txtTutorSearch.Text);
        }
    }
}