<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Update.aspx.cs" Inherits="Assignment.Update" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
   <meta charset="UTF-8" />
   <meta http-equiv="X-UA-Compatible" content="IE=edge" />
   <meta name="viewport" content="width=device-width, initial-scale=1.0" />

   <title>Update Profile</title>

   <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.1.2/css/all.min.css" />
    <link rel="stylesheet" href="css/style.css?v=20260706-readable" />
</head>

<body>
<form id="form1" runat="server">

<header class="header">
   <section class="flex">

      <a href="Home.aspx" class="logo">Educa.</a>

      <div class="search-form">
         <asp:TextBox ID="txtSearch" runat="server" placeholder="search courses..." MaxLength="100"></asp:TextBox>
         <asp:Button ID="btnSearch" runat="server" CssClass="fas fa-search" Text="" OnClick="btnSearch_Click" />
      </div>

      <div class="icons">
         <div id="menu-btn" class="fas fa-bars"></div>
         <div id="search-btn" class="fas fa-search"></div>
         <div id="user-btn" class="fas fa-user"></div>
         <div id="toggle-btn" class="fas fa-sun"></div>
      </div>

      <div class="profile">
         <img src="images/pic-1.jpg" class="image" alt="" />
         <h3 class="name">Student Name</h3>
         <p class="role">student</p>
         <a href="Profile.aspx" class="btn">view profile</a>

         <div class="flex-btn">
            <a href="Login.aspx" class="option-btn">login</a>
            <a href="Register.aspx" class="option-btn">register</a>
         </div>
      </div>

   </section>
</header>

<div class="side-bar">

   <div id="close-btn">
      <i class="fas fa-times"></i>
   </div>

   <div class="profile">
      <img src="images/pic-1.jpg" class="image" alt="" />
      <h3 class="name">Student Name</h3>
      <p class="role">student</p>
      <a href="Profile.aspx" class="btn">view profile</a>
   </div>

   <nav class="navbar">
      <a href="Home.aspx"><i class="fas fa-home"></i><span>home</span></a>
      <a href="About.aspx"><i class="fas fa-question"></i><span>about</span></a>
      <a href="Courses.aspx"><i class="fas fa-graduation-cap"></i><span>courses</span></a>
      <a href="Teachers.aspx"><i class="fas fa-chalkboard-user"></i><span>teachers</span></a>
      <a href="Contact.aspx"><i class="fas fa-headset"></i><span>contact us</span></a>
   </nav>

</div>

<section class="form-container">

   <div>
      <h3>update profile</h3>

      <p>update name</p>
      <asp:TextBox ID="txtName" runat="server" CssClass="box" placeholder="enter your name" MaxLength="50"></asp:TextBox>

      <p>update email</p>
      <asp:TextBox ID="txtEmail" runat="server" CssClass="box" placeholder="enter your email" TextMode="Email" MaxLength="50"></asp:TextBox>

      <p>previous password</p>
      <asp:TextBox ID="txtOldPassword" runat="server" CssClass="box" placeholder="enter your old password" TextMode="Password" MaxLength="20"></asp:TextBox>

      <p>new password</p>
      <asp:TextBox ID="txtNewPassword" runat="server" CssClass="box" placeholder="enter your new password" TextMode="Password" MaxLength="20"></asp:TextBox>

      <p>confirm password</p>
      <asp:TextBox ID="txtConfirmPassword" runat="server" CssClass="box" placeholder="confirm your new password" TextMode="Password" MaxLength="20"></asp:TextBox>

      <p>update pic</p>
      <asp:FileUpload ID="fuProfile" runat="server" CssClass="box" />

      <asp:Button ID="btnUpdate" runat="server" Text="update profile" CssClass="btn" OnClick="btnUpdate_Click" />

      <br /><br />
      <asp:Label ID="lblMessage" runat="server" ForeColor="Red"></asp:Label>
   </div>

</section>

<footer class="footer">
   &copy; copyright @ 2026 by <span>Educa Learning System</span> | all rights reserved!
</footer>

</form>

<script src="script.js"></script>

</body>
</html>
