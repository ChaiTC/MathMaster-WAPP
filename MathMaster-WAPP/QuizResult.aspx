<%@ Page Title="Quiz Result" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="QuizResult.aspx.cs" Inherits="MathMaster_WAPP.QuizResult" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">

    <h1>Quiz Result</h1>

    <h2>
        Your Score:
        <asp:Label ID="lblScore" runat="server"></asp:Label>
    </h2>

    <p>Thank you for completing the quiz.</p>

    <asp:HyperLink ID="lnkQuizList" runat="server" CssClass="btn btn-primary" NavigateUrl="~/QuizList.aspx">Back to Quizzes</asp:HyperLink>

</asp:Content>
