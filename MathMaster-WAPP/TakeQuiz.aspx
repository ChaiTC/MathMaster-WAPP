<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="TakeQuiz.aspx.cs" Inherits="MathMaster_WAPP.TakeQuiz" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Take Quiz</title>
</head>
<body>
    <form id="form1" runat="server">

        <h1>Algebra Basics Quiz</h1>

        <hr />

        <h3>Question 1</h3>

        <p>What is 5 + 5 ?</p>

        <asp:RadioButtonList ID="rblQuestion1" runat="server">
            <asp:ListItem>8</asp:ListItem>
            <asp:ListItem>9</asp:ListItem>
            <asp:ListItem>10</asp:ListItem>
            <asp:ListItem>11</asp:ListItem>
        </asp:RadioButtonList>

        <br />

        <asp:Button ID="btnSubmit"
            runat="server"
            Text="Submit Quiz"
            OnClick="btnSubmit_Click" />

    </form>
</body>
</html>