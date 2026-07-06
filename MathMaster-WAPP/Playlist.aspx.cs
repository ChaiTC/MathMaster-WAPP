using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Assignment
{
    public partial class Playlist : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnSearch_Click(object sender, EventArgs e)
        {
            Response.Redirect("Search.aspx?keyword=" + txtSearch.Text);
        }

        protected void btnSavePlaylist_Click(object sender, EventArgs e)
        {
            Response.Write("<script>alert('Playlist saved successfully!');</script>");
        }
    }
}