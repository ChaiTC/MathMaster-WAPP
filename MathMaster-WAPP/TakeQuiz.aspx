<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="TakeQuiz.aspx.cs" Inherits="MathMaster_WAPP.TakeQuiz" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Take Quiz</title>
</head>
<body>
    <form id="form1" runat="server">

        <h1>Quiz</h1>

        <hr />

        <asp:Label ID="lblQuestionNumber" runat="server" Font-Size="Small"></asp:Label>
        <br />
        <asp:Label ID="lblQuestion" runat="server" Font-Size="Large"></asp:Label>

        <br /><br />

        <asp:RadioButtonList ID="rblQuestion1" runat="server">
        </asp:RadioButtonList>

        <br />

        <asp:Button ID="btnPrev" runat="server" Text="Previous" OnClick="btnPrev_Click" />
        &nbsp;
        <asp:Button ID="btnNext" runat="server" Text="Next" OnClick="btnNext_Click" />
        &nbsp;
        <asp:Button ID="btnSubmit" runat="server" Text="Submit Quiz" OnClick="btnSubmit_Click" />

    </form>
</body>
</html>
