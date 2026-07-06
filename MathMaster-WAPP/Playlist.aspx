<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Playlist.aspx.cs" Inherits="Assignment.Playlist" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="UTF-8" />
    <meta http-equiv="X-UA-Compatible" content="IE=edge" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />

    <title>Video Playlist</title>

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

<section class="playlist-details">

   <h1 class="heading">playlist details</h1>

   <div class="row">

      <div class="column">

         <asp:LinkButton ID="btnSavePlaylist" runat="server" CssClass="save-playlist" OnClick="btnSavePlaylist_Click">
            <i class="far fa-bookmark"></i> <span>save playlist</span>
         </asp:LinkButton>

         <div class="thumb">
            <img src="images/thumb-1.png" alt="" />
            <span>10 videos</span>
         </div>

      </div>

      <div class="column">

         <div class="tutor">
            <img src="images/pic-2.jpg" alt="" />
            <div>
               <h3>john deo</h3>
               <span>21-10-2022</span>
            </div>
         </div>

         <div class="details">
            <h3>complete HTML tutorial</h3>
            <p>
               Lorem ipsum dolor sit amet, consectetur adipisicing elit.
               Illum minus reiciendis, error sunt veritatis exercitationem
               deserunt velit doloribus itaque voluptate.
            </p>
            <a href="TeacherProfile.aspx" class="inline-btn">view profile</a>
         </div>

      </div>

   </div>

</section>

<section class="playlist-videos">

   <h1 class="heading">playlist videos</h1>

   <div class="box-container">

      <a class="box" href="WatchVideo.aspx">
         <i class="fas fa-play"></i>
         <img src="images/post-1-1.png" alt="" />
         <h3>complete HTML tutorial (part 01)</h3>
      </a>

      <a class="box" href="WatchVideo.aspx">
         <i class="fas fa-play"></i>
         <img src="images/post-1-2.png" alt="" />
         <h3>complete HTML tutorial (part 02)</h3>
      </a>

      <a class="box" href="WatchVideo.aspx">
         <i class="fas fa-play"></i>
         <img src="images/post-1-3.png" alt="" />
         <h3>complete HTML tutorial (part 03)</h3>
      </a>

      <a class="box" href="WatchVideo.aspx">
         <i class="fas fa-play"></i>
         <img src="images/post-1-4.png" alt="" />
         <h3>complete HTML tutorial (part 04)</h3>
      </a>

      <a class="box" href="WatchVideo.aspx">
         <i class="fas fa-play"></i>
         <img src="images/post-1-5.png" alt="" />
         <h3>complete HTML tutorial (part 05)</h3>
      </a>

      <a class="box" href="WatchVideo.aspx">
         <i class="fas fa-play"></i>
         <img src="images/post-1-6.png" alt="" />
         <h3>complete HTML tutorial (part 06)</h3>
      </a>

   </div>

</section>

<footer class="footer">
   &copy; copyright @ 2026 by <span>Educa Learning System</span> | all rights reserved!
</footer>

</form>

<script src="script.js"></script>

</body>
</html>
