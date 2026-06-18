<%@ Page Title="Quiz List" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="QuizList.aspx.cs" Inherits="MathMaster_WAPP.QuizList" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">

    <h1>Available Quizzes</h1>

    <br />

    <table border="1" cellpadding="10">
        <tr>
            <th>Quiz Name</th>
            <th>Action</th>
        </tr>

        <tr>
            <td>Algebra Basics</td>
            <td>
                <asp:Button ID="btnQuiz1"
                    runat="server"
                    Text="Start Quiz"
                    OnClick="btnQuiz1_Click" />
            </td>
        </tr>

        <tr>
            <td>Geometry Fundamentals</td>
            <td>
                <asp:Button ID="btnQuiz2"
                    runat="server"
                    Text="Start Quiz"
                    OnClick="btnQuiz2_Click" />
            </td>
        </tr>

    </table>

</asp:Content>