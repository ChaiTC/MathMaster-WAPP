using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.IO;

namespace Assignment
{
    public partial class Update : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                if (Session["name"] != null)
                {
                    txtName.Text = Session["name"].ToString();
                }

                if (Session["email"] != null)
                {
                    txtEmail.Text = Session["email"].ToString();
                }
            }
        }

        protected void btnSearch_Click(object sender, EventArgs e)
        {
            Response.Redirect("Search.aspx?keyword=" + txtSearch.Text);
        }

        protected void btnUpdate_Click(object sender, EventArgs e)
        {
            if (txtNewPassword.Text != "" || txtConfirmPassword.Text != "")
            {
                if (txtNewPassword.Text != txtConfirmPassword.Text)
                {
                    lblMessage.Text = "New password and confirm password do not match!";
                    return;
                }
            }

            if (fuProfile.HasFile)
            {
                string fileName = Path.GetFileName(fuProfile.FileName);
                string imagePath = "~/uploads/" + fileName;

                fuProfile.SaveAs(Server.MapPath(imagePath));
                Session["profileImage"] = imagePath;
            }

            Session["name"] = txtName.Text;
            Session["email"] = txtEmail.Text;

            Response.Write("<script>alert('Profile updated successfully!'); window.location='Profile.aspx';</script>");
        }
    }
}