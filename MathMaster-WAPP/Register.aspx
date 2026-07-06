<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Register.aspx.cs" Inherits="Assignment.Register" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="UTF-8" />
    <meta http-equiv="X-UA-Compatible" content="IE=edge" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />

    <title>Register</title>

    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.1.2/css/all.min.css" />
    <link rel="stylesheet" href="css/style.css?v=20260706-readable" />
</head>

<body>
<form id="form1" runat="server">

<header class="header">
   <section class="flex">

      <a href="Home.aspx" class="logo">MathMaster</a>

      <div class="search-form">
         <asp:TextBox ID="txtSearch" runat="server" placeholder="search maths quizzes..." MaxLength="100"></asp:TextBox>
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
         <h3 class="name">Guest</h3>
         <p class="role">visitor</p>
         <a href="QuizList.aspx" class="btn">start quiz</a>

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
      <h3 class="name">Guest</h3>
      <p class="role">visitor</p>
      <a href="Profile.aspx" class="btn">view profile</a>
   </div>

   <nav class="navbar">
      <a href="Home.aspx"><i class="fas fa-home"></i><span>home</span></a>
      <a href="QuizList.aspx"><i class="fas fa-square-root-variable"></i><span>quizzes</span></a>
      <a href="AdminLogin.aspx"><i class="fas fa-user-shield"></i><span>admin</span></a>
      <a href="About.aspx"><i class="fas fa-question"></i><span>about</span></a>
      <a href="Contact.aspx"><i class="fas fa-headset"></i><span>contact us</span></a>
   </nav>

</div>

<section class="form-container">

   <div class="form-box">
      <h3>register now</h3>
      <p class="form-intro">Create a MathMaster student profile.</p>

      <p>your name <span>*</span></p>
      <asp:TextBox ID="txtName" runat="server" CssClass="box" placeholder="enter your name" MaxLength="50"></asp:TextBox>

      <p>your email <span>*</span></p>
      <asp:TextBox ID="txtEmail" runat="server" CssClass="box" placeholder="enter your email" TextMode="Email" MaxLength="50"></asp:TextBox>

      <p>your password <span>*</span></p>
      <asp:TextBox ID="txtPassword" runat="server" CssClass="box" placeholder="enter your password" TextMode="Password" MaxLength="20"></asp:TextBox>

      <p>confirm password <span>*</span></p>
      <asp:TextBox ID="txtConfirmPassword" runat="server" CssClass="box" placeholder="confirm your password" TextMode="Password" MaxLength="20"></asp:TextBox>

      <p>select profile <span>*</span></p>
      <asp:FileUpload ID="fuProfile" runat="server" CssClass="box" />

      <asp:Button ID="btnRegister" runat="server" Text="register now" CssClass="btn" OnClick="btnRegister_Click" />

      <br /><br />
      <asp:Label ID="lblMessage" runat="server" ForeColor="Red"></asp:Label>
   </div>

</section>

<footer class="footer">
   &copy; copyright @ 2026 by <span>MathMaster</span> | all rights reserved!
</footer>

</form>

<script src="script.js"></script>

</body>
</html>
