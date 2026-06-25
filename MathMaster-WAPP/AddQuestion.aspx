<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="AddQuestion.aspx.cs" Inherits="MathMaster_WAPP.AddQuestion" %>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Add / Edit Question</title>
</head>
<body>
    <form id="form1" runat="server">
        <h2>Add / Edit Question</h2>
        <asp:Label ID="lblMsg" runat="server" ForeColor="Red"></asp:Label>
        <br />
        <asp:Label ID="lblQuiz" runat="server" Text="Quiz:"></asp:Label>
        <asp:DropDownList ID="ddlQuizSelect" runat="server"></asp:DropDownList>
        <br />
        <asp:Label ID="lblQ" runat="server" Text="Question:"></asp:Label>
        <asp:TextBox ID="txtQuestion" runat="server" TextMode="MultiLine" Rows="3" Columns="60"></asp:TextBox>
        <br />
        <asp:Label ID="lblA" runat="server" Text="Option A:"></asp:Label>
        <asp:TextBox ID="txtA" runat="server"></asp:TextBox>
        <br />
        <asp:Label ID="lblB" runat="server" Text="Option B:"></asp:Label>
        <asp:TextBox ID="txtB" runat="server"></asp:TextBox>
        <br />
        <asp:Label ID="lblC" runat="server" Text="Option C:"></asp:Label>
        <asp:TextBox ID="txtC" runat="server"></asp:TextBox>
        <br />
        <asp:Label ID="lblD" runat="server" Text="Option D:"></asp:Label>
        <asp:TextBox ID="txtD" runat="server"></asp:TextBox>
        <br />
        <asp:Label ID="lblCorrect" runat="server" Text="Correct (A/B/C/D):"></asp:Label>
        <asp:TextBox ID="txtCorrect" runat="server"></asp:TextBox>
        <br />
        <asp:Button ID="btnSave" runat="server" Text="Save" OnClick="btnSave_Click" />
        <asp:Button ID="btnCancel" runat="server" Text="Cancel" OnClick="btnCancel_Click" />
    </form>
</body>
</html>