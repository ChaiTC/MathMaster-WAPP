<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ManageQuestions.aspx.cs" Inherits="MathMaster_WAPP.ManageQuestions" %>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Manage Questions</title>
</head>
<body>
    <form id="form1" runat="server">
        <h2>Manage Questions</h2>
        <asp:Label ID="lblQuiz" runat="server"></asp:Label>
        <asp:DropDownList ID="ddlQuizzes" runat="server" AutoPostBack="true" OnSelectedIndexChanged="ddlQuizzes_SelectedIndexChanged"></asp:DropDownList>
        <br /><br />
        <asp:Button ID="btnAddQ" runat="server" Text="Add Question" OnClick="btnAddQ_Click" />
        <br /><br />
        <asp:GridView ID="gvQuestions" runat="server" AutoGenerateColumns="False" OnRowCommand="gvQuestions_RowCommand">
            <Columns>
                <asp:BoundField DataField="QuestionID" HeaderText="ID" />
                <asp:BoundField DataField="QuestionText" HeaderText="Question" />
                <asp:BoundField DataField="OptionA" HeaderText="A" />
                <asp:BoundField DataField="OptionB" HeaderText="B" />
            </Columns>
        </asp:GridView>
    </form>
</body>
</html>