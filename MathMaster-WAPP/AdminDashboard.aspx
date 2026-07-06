<%@ Page Title="Admin Dashboard" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="AdminDashboard.aspx.cs" Inherits="MathMaster_WAPP.AdminDashboard" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">

    <h2>Admin Dashboard</h2>
    <p class="text-muted">Manage the maths quiz content shown to students.</p>

    <div class="row">
        <div class="col-md-6 mb-3">
            <div class="border rounded p-3 h-100">
                <h3>Quizzes</h3>
                <p>Create, edit, and delete maths quizzes.</p>
                <asp:Button ID="btnManageQuiz" runat="server" CssClass="btn btn-primary" Text="Manage Quizzes" OnClick="btnManageQuiz_Click" />
            </div>
        </div>
        <div class="col-md-6 mb-3">
            <div class="border rounded p-3 h-100">
                <h3>Questions</h3>
                <p>Add, update, and remove questions for each quiz.</p>
                <asp:Button ID="btnManageQuestions" runat="server" CssClass="btn btn-primary" Text="Manage Questions" OnClick="btnManageQuestions_Click" />
            </div>
        </div>
    </div>

</asp:Content>
