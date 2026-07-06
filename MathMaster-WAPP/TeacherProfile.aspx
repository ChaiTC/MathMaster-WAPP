<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="TeacherProfile.aspx.cs" Inherits="Assignment.TeacherProfile" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="UTF-8" />
    <meta http-equiv="X-UA-Compatible" content="IE=edge" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />

    <title>Tutor Profile</title>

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

<section class="teacher-profile">

   <h1 class="heading">profile details</h1>

   <div class="details">

      <div class="tutor">
         <asp:Image ID="imgTutor" runat="server" ImageUrl="~/images/pic-2.jpg" />
         <h3><asp:Label ID="lblTutorName" runat="server" Text="john deo"></asp:Label></h3>
         <span><asp:Label ID="lblTutorRole" runat="server" Text="developer"></asp:Label></span>
      </div>

      <div class="flex">
         <p>total playlists : <span><asp:Label ID="lblPlaylists" runat="server" Text="4"></asp:Label></span></p>
         <p>total videos : <span><asp:Label ID="lblVideos" runat="server" Text="18"></asp:Label></span></p>
         <p>total likes : <span><asp:Label ID="lblLikes" runat="server" Text="1208"></asp:Label></span></p>
         <p>total comments : <span><asp:Label ID="lblComments" runat="server" Text="52"></asp:Label></span></p>
      </div>

   </div>

</section>

<section class="courses">

   <h1 class="heading">our courses</h1>

   <div class="box-container">

      <div class="box">
         <div class="thumb">
            <img src="images/thumb-1.png" alt="" />
            <span>10 videos</span>
         </div>
         <h3 class="title">complete HTML tutorial</h3>
         <a href="Playlist.aspx" class="inline-btn">view playlist</a>
      </div>

      <div class="box">
         <div class="thumb">
            <img src="images/thumb-2.png" alt="" />
            <span>10 videos</span>
         </div>
         <h3 class="title">complete CSS tutorial</h3>
         <a href="Playlist.aspx" class="inline-btn">view playlist</a>
      </div>

      <div class="box">
         <div class="thumb">
            <img src="images/thumb-3.png" alt="" />
            <span>10 videos</span>
         </div>
         <h3 class="title">complete javascript tutorial</h3>
         <a href="Playlist.aspx" class="inline-btn">view playlist</a>
      </div>

      <div class="box">
         <div class="thumb">
            <img src="images/thumb-4.png" alt="" />
            <span>10 videos</span>
         </div>
         <h3 class="title">complete Bootstrap tutorial</h3>
         <a href="Playlist.aspx" class="inline-btn">view playlist</a>
      </div>

   </div>

</section>

<footer class="footer">
   &copy; copyright @ 2026 by <span>Educa Learning System</span> | all rights reserved!
</footer>

</form>

<script src="script.js"></script>

</body>
</html>
