using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.IO;

namespace Assignment
{
    public partial class Register : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnSearch_Click(object sender, EventArgs e)
        {
            Response.Redirect("Search.aspx?keyword=" + txtSearch.Text);
        }

        protected void btnRegister_Click(object sender, EventArgs e)
        {
            if (txtPassword.Text != txtConfirmPassword.Text)
            {
                lblMessage.Text = "Password and confirm password do not match!";
                return;
            }

            string imagePath = "";

            if (fuProfile.HasFile)
            {
                string fileName = Path.GetFileName(fuProfile.FileName);
                imagePath = "~/images/" + fileName;
                fuProfile.SaveAs(Server.MapPath(imagePath));
            }

            Session["name"] = txtName.Text;
            Session["email"] = txtEmail.Text;
            Session["role"] = "Student";
            Session["profileImage"] = imagePath;

            Response.Write("<script>alert('Register successful!'); window.location='Login.aspx';</script>");
        }
    }
}