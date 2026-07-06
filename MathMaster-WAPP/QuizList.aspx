<%@ Page Title="Quiz List" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="QuizList.aspx.cs" Inherits="MathMaster_WAPP.QuizList" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">

    <h2>Available Quizzes</h2>

    <asp:Repeater ID="rptQuiz" runat="server">
    <ItemTemplate>

        <div class="quiz-card">

            <div class="quiz-info">

                <h3><%# Eval("QuizTitle") %></h3>

                <p><%# Eval("Description") %></p>

            </div>

            <div class="quiz-action">

                <asp:Button
                    ID="btnStart"
                    runat="server"
                    Text="Start Quiz"
                    CssClass="start-btn"
                    CommandName="StartQuiz"
                    CommandArgument='<%# Eval("QuizID") %>'
                    OnCommand="btnStart_Command" />

            </div>

        </div>

    </ItemTemplate>
</asp:Repeater>

</asp:Content>
