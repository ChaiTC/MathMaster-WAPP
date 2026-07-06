<%@ Page Title="About" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="About.aspx.cs" Inherits="Assignment.About" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">

    <section class="math-section">
        <h1 class="heading">about MathMaster</h1>

        <div class="admin-grid">
            <div class="math-box">
                <h3>Maths Practice</h3>
                <p class="math-muted">Students can attempt maths quizzes built from multiple-choice questions.</p>
            </div>
            <div class="math-box">
                <h3>Quiz Results</h3>
                <p class="math-muted">Scores are calculated immediately and saved for each quiz attempt.</p>
            </div>
            <div class="math-box">
                <h3>Admin Tools</h3>
                <p class="math-muted">Admins can maintain quizzes and questions through a protected admin area.</p>
            </div>
        </div>
    </section>

</asp:Content>
