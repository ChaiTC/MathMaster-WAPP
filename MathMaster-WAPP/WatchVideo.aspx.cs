using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Assignment
{
    public partial class WatchVideo : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnSearch_Click(object sender, EventArgs e)
        {
            Response.Redirect("Search.aspx?keyword=" + txtSearch.Text);
        }

        protected void btnLike_Click(object sender, EventArgs e)
        {
            lblMessage.Text = "Video liked successfully!";
        }

        protected void btnAddComment_Click(object sender, EventArgs e)
        {
            if (txtComment.Text == "")
            {
                lblMessage.Text = "Please enter your comment.";
            }
            else
            {
                lblMessage.Text = "Comment added successfully!";
                txtComment.Text = "";
            }
        }

        protected void btnEditComment_Click(object sender, EventArgs e)
        {
            lblMessage.Text = "Edit comment clicked.";
        }

        protected void btnDeleteComment_Click(object sender, EventArgs e)
        {
            lblMessage.Text = "Comment deleted successfully!";
        }
    }
}