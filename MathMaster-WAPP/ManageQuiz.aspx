<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ManageQuiz.aspx.cs" Inherits="MathMaster_WAPP.ManageQuiz" %>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Manage Quizzes</title>
</head>
<body>
    <form id="form1" runat="server">
        <h2>Manage Quizzes</h2>
        <asp:Button ID="btnAdd" runat="server" Text="Add New Quiz" OnClick="btnAdd_Click" />
        <br /><br />
        <asp:GridView ID="gvQuiz" runat="server" AutoGenerateColumns="False" OnRowCommand="gvQuiz_RowCommand">
            <Columns>
                <asp:BoundField DataField="QuizID" HeaderText="ID" />
                <asp:BoundField DataField="QuizTitle" HeaderText="Title" />
                <asp:BoundField DataField="Description" HeaderText="Description" />
                <asp:TemplateField HeaderText="Actions">
                    <ItemTemplate>
                        <asp:Button runat="server" Text="Edit" CommandName="EditQuiz" CommandArgument='<%# Eval("QuizID") %>' />
                        &nbsp;
                        <asp:Button runat="server" Text="Delete" CommandName="DeleteQuiz" CommandArgument='<%# Eval("QuizID") %>' />
                    </ItemTemplate>
                </asp:TemplateField>
            </Columns>
        </asp:GridView>
    </form>
</body>
</html>