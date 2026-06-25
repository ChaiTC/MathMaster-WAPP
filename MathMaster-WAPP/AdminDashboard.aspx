<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="AdminDashboard.aspx.cs" Inherits="MathMaster_WAPP.AdminDashboard" %>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Admin Dashboard</title>
</head>
<body>
    <form id="form1" runat="server">
        <h2>Admin Dashboard</h2>
        <asp:Button ID="btnManageQuiz" runat="server" Text="Manage Quizzes" OnClick="btnManageQuiz_Click" />
        <br /><br />
        <asp:Button ID="btnManageQuestions" runat="server" Text="Manage Questions" OnClick="btnManageQuestions_Click" />
    </form>
</body>
</html>