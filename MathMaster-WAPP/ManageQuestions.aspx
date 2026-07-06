<%@ Page Title="Manage Questions" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="ManageQuestions.aspx.cs" Inherits="MathMaster_WAPP.ManageQuestions" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">

    <div class="d-flex justify-content-between align-items-center mb-3">
        <div>
            <h2>Manage Questions</h2>
            <p class="text-muted mb-0">Choose a maths quiz, then edit its questions.</p>
        </div>
        <asp:Button ID="btnAddQ" runat="server" CssClass="btn btn-primary" Text="Add Question" OnClick="btnAddQ_Click" />
    </div>

    <asp:Label ID="lblMsg" runat="server" CssClass="text-danger"></asp:Label>

    <div class="mb-3">
        <asp:Label ID="lblQuiz" runat="server" AssociatedControlID="ddlQuizzes" CssClass="form-label" Text="Quiz"></asp:Label>
        <asp:DropDownList ID="ddlQuizzes" runat="server" CssClass="form-select" AutoPostBack="true" OnSelectedIndexChanged="ddlQuizzes_SelectedIndexChanged"></asp:DropDownList>
    </div>

    <asp:GridView ID="gvQuestions"
        runat="server"
        AutoGenerateColumns="False"
        CssClass="table table-striped table-bordered"
        GridLines="None"
        OnRowCommand="gvQuestions_RowCommand">
        <Columns>
            <asp:BoundField DataField="QuestionID" HeaderText="ID" />
            <asp:BoundField DataField="QuestionText" HeaderText="Question" />
            <asp:BoundField DataField="OptionA" HeaderText="A" />
            <asp:BoundField DataField="OptionB" HeaderText="B" />
            <asp:BoundField DataField="OptionC" HeaderText="C" />
            <asp:BoundField DataField="OptionD" HeaderText="D" />
            <asp:BoundField DataField="CorrectAnswer" HeaderText="Correct" />
            <asp:TemplateField HeaderText="Actions">
                <ItemTemplate>
                    <asp:Button runat="server" CssClass="btn btn-sm btn-outline-primary" Text="Edit" CommandName="EditQuestion" CommandArgument='<%# Eval("QuestionID") %>' />
                    <asp:Button runat="server" CssClass="btn btn-sm btn-outline-danger" Text="Delete" CommandName="DeleteQuestion" CommandArgument='<%# Eval("QuestionID") %>' OnClientClick="return confirm('Delete this question?');" />
                </ItemTemplate>
            </asp:TemplateField>
        </Columns>
    </asp:GridView>

    <a href="AdminDashboard.aspx" class="btn btn-outline-secondary">Back to Dashboard</a>

</asp:Content>
