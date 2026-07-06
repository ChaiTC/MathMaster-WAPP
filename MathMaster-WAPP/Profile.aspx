<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Profile.aspx.cs" Inherits="Assignment.Profile" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="UTF-8" />
    <meta http-equiv="X-UA-Compatible" content="IE=edge" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />

    <title>Profile</title>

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
         <asp:Image ID="imgHeaderProfile" runat="server" ImageUrl="~/images/pic-1.jpg" CssClass="image" />
         <h3 class="name"><asp:Label ID="lblHeaderName" runat="server" Text="Student Name"></asp:Label></h3>
         <p class="role"><asp:Label ID="lblHeaderRole" runat="server" Text="student"></asp:Label></p>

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
      <asp:Image ID="imgSideProfile" runat="server" ImageUrl="~/images/pic-1.jpg" CssClass="image" />
      <h3 class="name"><asp:Label ID="lblSideName" runat="server" Text="Student Name"></asp:Label></h3>
      <p class="role"><asp:Label ID="lblSideRole" runat="server" Text="student"></asp:Label></p>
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

<section class="user-profile">

   <h1 class="heading">your profile</h1>

   <div class="info">

      <div class="user">
         <asp:Image ID="imgMainProfile" runat="server" ImageUrl="~/images/pic-1.jpg" />
         <h3><asp:Label ID="lblMainName" runat="server" Text="Student Name"></asp:Label></h3>
         <p><asp:Label ID="lblMainRole" runat="server" Text="student"></asp:Label></p>
         <a href="Update.aspx" class="inline-btn">update profile</a>
      </div>

      <div class="box-container">

         <div class="box">
            <div class="flex">
               <i class="fas fa-bookmark"></i>
               <div>
                  <span>4</span>
                  <p>saved playlist</p>
               </div>
            </div>
            <a href="#" class="inline-btn">view playlists</a>
         </div>

         <div class="box">
            <div class="flex">
               <i class="fas fa-heart"></i>
               <div>
                  <span>33</span>
                  <p>videos liked</p>
               </div>
            </div>
            <a href="#" class="inline-btn">view liked</a>
         </div>

         <div class="box">
            <div class="flex">
               <i class="fas fa-comment"></i>
               <div>
                  <span>12</span>
                  <p>videos comments</p>
               </div>
            </div>
            <a href="#" class="inline-btn">view comments</a>
         </div>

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
