<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="MathMaster_WAPP.Login" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Login</title>
</head>
<body>
    <form id="form1" runat="server">
        <h2>Login / Test User</h2>

        <asp:Label ID="lblMessage" runat="server" ForeColor="Red"></asp:Label>
        <br />

        <asp:Label ID="lblUserId" runat="server" Text="Enter User ID:"></asp:Label>
        <asp:TextBox ID="txtUserId" runat="server"></asp:TextBox>
        <asp:Button ID="btnLogin" runat="server" Text="Login" OnClick="btnLogin_Click" />
        <br /><br />
        <asp:Button ID="btnTestUser" runat="server" Text="Continue as Test User" OnClick="btnTestUser_Click" />

    </form>
</body>
</html>