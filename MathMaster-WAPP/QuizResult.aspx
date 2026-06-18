<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="QuizResult.aspx.cs" Inherits="MathMaster_WAPP.QuizResult" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Quiz Result</title>
</head>
<body>
    <form id="form1" runat="server">

        <h1>Quiz Result</h1>

        <h2>
            Your Score:
            <asp:Label ID="lblScore" runat="server"></asp:Label>
        </h2>

        <p>Thank you for completing the quiz.</p>

    </form>
</body>
</html>