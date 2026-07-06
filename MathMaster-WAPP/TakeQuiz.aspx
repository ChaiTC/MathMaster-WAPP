<%@ Page Title="Take Quiz" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="TakeQuiz.aspx.cs" Inherits="MathMaster_WAPP.TakeQuiz" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">

    <h1>Quiz</h1>

    <hr />

    <asp:Label ID="lblMessage" runat="server" CssClass="text-danger"></asp:Label>
    <br />

    <asp:Label ID="lblQuestionNumber" runat="server" Font-Size="Small"></asp:Label>
    <br />
    <asp:Label ID="lblQuestion" runat="server" Font-Size="Large"></asp:Label>

    <br /><br />

    <asp:RadioButtonList ID="rblQuestion1" runat="server">
    </asp:RadioButtonList>

    <br />

    <asp:Button ID="btnPrev" runat="server" CssClass="btn btn-secondary" Text="Previous" OnClick="btnPrev_Click" />
    &nbsp;
    <asp:Button ID="btnNext" runat="server" CssClass="btn btn-primary" Text="Next" OnClick="btnNext_Click" />
    &nbsp;
    <asp:Button ID="btnSubmit" runat="server" CssClass="btn btn-success" Text="Submit Quiz" OnClick="btnSubmit_Click" />

</asp:Content>
