<%@ Page Title="Home" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="MathMaster_WAPP._Default" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">

    <main>
        <section class="row align-items-center mb-4" aria-labelledby="mathMasterTitle">
            <div class="col-md-8">
                <h1 id="mathMasterTitle">MathMaster</h1>
                <p class="lead">Interactive mathematics quizzes for students to practise, submit answers, and review scores.</p>
                <p>
                    <a href="QuizList.aspx" class="btn btn-primary btn-md">Start a Quiz</a>
                    <a href="AdminLogin.aspx" class="btn btn-outline-secondary btn-md">Admin Login</a>
                </p>
            </div>
        </section>

        <div class="row">
            <section class="col-md-4" aria-labelledby="practiceTitle">
                <h2 id="practiceTitle">Practise Maths</h2>
                <p>Choose from available maths quizzes and answer multiple-choice questions.</p>
            </section>
            <section class="col-md-4" aria-labelledby="scoreTitle">
                <h2 id="scoreTitle">Instant Scores</h2>
                <p>Submit a quiz and see your score immediately after completion.</p>
            </section>
            <section class="col-md-4" aria-labelledby="adminTitle">
                <h2 id="adminTitle">Admin Control</h2>
                <p>Admins can create quizzes, update questions, and remove outdated maths content.</p>
            </section>
        </div>
    </main>

</asp:Content>
