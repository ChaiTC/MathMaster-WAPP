<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="WatchVideo.aspx.cs" Inherits="Assignment.WatchVideo" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
   <meta charset="UTF-8" />
   <meta http-equiv="X-UA-Compatible" content="IE=edge" />
   <meta name="viewport" content="width=device-width, initial-scale=1.0" />

   <title>Watch Video</title>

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

<section class="watch-video">

   <div class="video-container">

      <div class="video">
         <video src="images/vid-1.mp4" controls poster="images/post-1-1.png" id="video"></video>
      </div>

      <h3 class="title">complete HTML tutorial (part 01)</h3>

      <div class="info">
         <p class="date"><i class="fas fa-calendar"></i><span>22-10-2022</span></p>
         <p class="date"><i class="fas fa-heart"></i><span>44 likes</span></p>
      </div>

      <div class="tutor">
         <img src="images/pic-2.jpg" alt="" />
         <div>
            <h3>john deo</h3>
            <span>developer</span>
         </div>
      </div>

      <div class="flex">
         <a href="Playlist.aspx" class="inline-btn">view playlist</a>

         <asp:LinkButton ID="btnLike" runat="server" OnClick="btnLike_Click">
            <i class="far fa-heart"></i><span>like</span>
         </asp:LinkButton>
      </div>

      <p class="description">
         Lorem ipsum dolor, sit amet consectetur adipisicing elit. Itaque labore ratione,
         hic exercitationem mollitia obcaecati culpa dolor placeat provident porro.
         Lorem, ipsum dolor sit amet consectetur adipisicing elit. Aliquid iure autem non
         fugit sint. A, sequi rerum architecto dolor fugiat illo, iure velit nihil laboriosam
         cupiditate voluptatum facere cumque nemo!
      </p>

   </div>

</section>

<section class="comments">

   <h1 class="heading">5 comments</h1>

   <div class="add-comment">
      <h3>add comments</h3>

      <asp:TextBox ID="txtComment" runat="server"
         TextMode="MultiLine"
         placeholder="enter your comment"
         MaxLength="1000"
         Rows="10"></asp:TextBox>

      <asp:Button ID="btnAddComment" runat="server"
         Text="add comment"
         CssClass="inline-btn"
         OnClick="btnAddComment_Click" />

      <br /><br />
      <asp:Label ID="lblMessage" runat="server" ForeColor="Green"></asp:Label>
   </div>

   <h1 class="heading">user comments</h1>

   <div class="box-container">

      <div class="box">
         <div class="user">
            <img src="images/pic-1.jpg" alt="" />
            <div>
               <h3>shaikh anas</h3>
               <span>22-10-2022</span>
            </div>
         </div>

         <div class="comment-box">this is a comment from shaikh anas</div>

         <div class="flex-btn">
            <asp:Button ID="btnEditComment" runat="server"
               Text="edit comment"
               CssClass="inline-option-btn"
               OnClick="btnEditComment_Click" />

            <asp:Button ID="btnDeleteComment" runat="server"
               Text="delete comment"
               CssClass="inline-delete-btn"
               OnClick="btnDeleteComment_Click" />
         </div>
      </div>

      <div class="box">
         <div class="user">
            <img src="images/pic-2.jpg" alt="" />
            <div>
               <h3>john deo</h3>
               <span>22-10-2022</span>
            </div>
         </div>
         <div class="comment-box">awesome tutorial! keep going!</div>
      </div>

      <div class="box">
         <div class="user">
            <img src="images/pic-3.jpg" alt="" />
            <div>
               <h3>john deo</h3>
               <span>22-10-2022</span>
            </div>
         </div>
         <div class="comment-box">amazing way of teaching! thank you so much!</div>
      </div>

      <div class="box">
         <div class="user">
            <img src="images/pic-4.jpg" alt="" />
            <div>
               <h3>john deo</h3>
               <span>22-10-2022</span>
            </div>
         </div>
         <div class="comment-box">loved it, thanks for the tutorial!</div>
      </div>

      <div class="box">
         <div class="user">
            <img src="images/pic-5.jpg" alt="" />
            <div>
               <h3>john deo</h3>
               <span>22-10-2022</span>
            </div>
         </div>
         <div class="comment-box">this is what I have been looking for! thank you so much!</div>
      </div>

      <div class="box">
         <div class="user">
            <img src="images/pic-2.jpg" alt="" />
            <div>
               <h3>john deo</h3>
               <span>22-10-2022</span>
            </div>
         </div>
         <div class="comment-box">
            thanks for the tutorial! how to download source code file?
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
