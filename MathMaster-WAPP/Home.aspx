<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Home.aspx.cs" Inherits="Assignment.Home" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="UTF-8" />
    <meta http-equiv="X-UA-Compatible" content="IE=edge" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />

    <title>MathMaster Home</title>

    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.1.2/css/all.min.css" />
    <link rel="stylesheet" href="css/style.css?v=20260706-readable" />
</head>

<body>
<form id="form1" runat="server">

<header class="header">
   <section class="flex">

      <a href="Home.aspx" class="logo">MathMaster.</a>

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
         <h3 class="name">MathMaster</h3>
         <p class="role">student</p>
         <a href="QuizList.aspx" class="btn">start quiz</a>

         <div class="flex-btn">
            <a href="Login.aspx" class="option-btn">login</a>
            <a href="AdminLogin.aspx" class="option-btn">admin</a>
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
      <h3 class="name">MathMaster</h3>
      <p class="role">maths practice</p>
      <a href="QuizList.aspx" class="btn">start quiz</a>
   </div>

   <nav class="navbar">
      <a href="Home.aspx"><i class="fas fa-home"></i><span>home</span></a>
      <a href="QuizList.aspx"><i class="fas fa-square-root-variable"></i><span>quizzes</span></a>
      <a href="AdminLogin.aspx"><i class="fas fa-user-shield"></i><span>admin</span></a>
      <a href="About.aspx"><i class="fas fa-question"></i><span>about</span></a>
      <a href="Contact.aspx"><i class="fas fa-headset"></i><span>contact us</span></a>
   </nav>

</div>

<section class="home-grid">

   <h1 class="heading">quick options</h1>

   <div class="box-container">

      <div class="box">
         <h3 class="title">student practice</h3>
         <p class="likes">available maths quizzes : <span>start now</span></p>
         <a href="QuizList.aspx" class="inline-btn">view quizzes</a>

         <p class="likes">instant score : <span>after submit</span></p>
         <a href="QuizList.aspx" class="inline-btn">take quiz</a>
      </div>

      <div class="box">
         <h3 class="title">maths topics</h3>
         <div class="flex">
            <a href="QuizList.aspx"><i class="fas fa-calculator"></i><span>algebra</span></a>
            <a href="QuizList.aspx"><i class="fas fa-square-root-variable"></i><span>equations</span></a>
            <a href="QuizList.aspx"><i class="fas fa-chart-line"></i><span>graphs</span></a>
            <a href="QuizList.aspx"><i class="fas fa-divide"></i><span>fractions</span></a>
            <a href="QuizList.aspx"><i class="fas fa-percent"></i><span>percentage</span></a>
            <a href="QuizList.aspx"><i class="fas fa-shapes"></i><span>geometry</span></a>
         </div>
      </div>

      <div class="box">
         <h3 class="title">admin tools</h3>
         <p class="tutor">
            Admins can add quizzes, update questions, and keep maths content accurate.
         </p>
         <a href="AdminLogin.aspx" class="inline-btn">admin login</a>
      </div>

   </div>

</section>

<section class="courses">

   <h1 class="heading">maths quiz module</h1>

   <div class="box-container">

      <div class="box">
         <div class="tutor">
            <img src="images/pic-2.jpg" alt="" />
            <div class="info">
               <h3>MathMaster</h3>
               <span>quiz practice</span>
            </div>
         </div>

         <div class="thumb">
            <img src="images/thumb-7.png" alt="" />
            <span>multiple choice</span>
         </div>

         <h3 class="title">available maths quizzes</h3>
         <a href="QuizList.aspx" class="inline-btn">start quiz</a>
      </div>

      <div class="box">
         <div class="tutor">
            <img src="images/pic-3.jpg" alt="" />
            <div class="info">
               <h3>MathMaster</h3>
               <span>admin area</span>
            </div>
         </div>

         <div class="thumb">
            <img src="images/thumb-8.png" alt="" />
            <span>quiz content</span>
         </div>

         <h3 class="title">manage quizzes</h3>
         <a href="AdminLogin.aspx" class="inline-btn">open admin</a>
      </div>

      <div class="box">
         <div class="tutor">
            <img src="images/pic-4.jpg" alt="" />
            <div class="info">
               <h3>MathMaster</h3>
               <span>results</span>
            </div>
         </div>

         <div class="thumb">
            <img src="images/thumb-9.png" alt="" />
            <span>saved score</span>
         </div>

         <h3 class="title">quiz results</h3>
         <a href="QuizList.aspx" class="inline-btn">try now</a>
      </div>

   </div>

</section>

<footer class="footer">
   &copy; copyright @ 2026 by <span>MathMaster</span> | all rights reserved!
</footer>

</form>

<script src="script.js"></script>

</body>
</html>
