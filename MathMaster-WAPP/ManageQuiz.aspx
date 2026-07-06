<%@ Page Title="Manage Quizzes" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="ManageQuiz.aspx.cs" Inherits="MathMaster_WAPP.ManageQuiz" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">

    <div class="d-flex justify-content-between align-items-center mb-3">
        <div>
            <h2>Manage Quizzes</h2>
            <p class="text-muted mb-0">Create and maintain maths quiz sets.</p>
        </div>
        <asp:Button ID="btnAdd" runat="server" CssClass="btn btn-primary" Text="Add New Quiz" OnClick="btnAdd_Click" />
    </div>

    <asp:Label ID="lblMsg" runat="server" CssClass="text-danger"></asp:Label>

    <asp:GridView ID="gvQuiz"
        runat="server"
        AutoGenerateColumns="False"
        CssClass="table table-striped table-bordered"
        GridLines="None"
        OnRowCommand="gvQuiz_RowCommand">
        <Columns>
            <asp:BoundField DataField="QuizID" HeaderText="ID" />
            <asp:BoundField DataField="QuizTitle" HeaderText="Title" />
            <asp:BoundField DataField="Description" HeaderText="Description" />
            <asp:TemplateField HeaderText="Actions">
                <ItemTemplate>
                    <asp:Button runat="server" CssClass="btn btn-sm btn-outline-primary" Text="Edit" CommandName="EditQuiz" CommandArgument='<%# Eval("QuizID") %>' />
                    <asp:Button runat="server" CssClass="btn btn-sm btn-outline-danger" Text="Delete" CommandName="DeleteQuiz" CommandArgument='<%# Eval("QuizID") %>' OnClientClick="return confirm('Delete this quiz and its questions/results?');" />
                </ItemTemplate>
            </asp:TemplateField>
        </Columns>
    </asp:GridView>

    <a href="AdminDashboard.aspx" class="btn btn-outline-secondary">Back to Dashboard</a>

</asp:Content>
