<%@ Page Title="Add / Edit Quiz" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="AddQuiz.aspx.cs" Inherits="MathMaster_WAPP.AddQuiz" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">

    <h2>Add / Edit Quiz</h2>
    <p class="text-muted">Enter the maths quiz details students will see.</p>

    <div class="mb-3">
        <asp:Label ID="lblMsg" runat="server" CssClass="text-danger"></asp:Label>
    </div>

    <div class="mb-3">
        <asp:Label ID="lblTitle" runat="server" AssociatedControlID="txtTitle" CssClass="form-label" Text="Title"></asp:Label>
        <asp:TextBox ID="txtTitle" runat="server" CssClass="form-control"></asp:TextBox>
    </div>

    <div class="mb-3">
        <asp:Label ID="lblDesc" runat="server" AssociatedControlID="txtDesc" CssClass="form-label" Text="Description"></asp:Label>
        <asp:TextBox ID="txtDesc" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="4"></asp:TextBox>
    </div>

    <asp:Button ID="btnSave" runat="server" CssClass="btn btn-primary" Text="Save" OnClick="btnSave_Click" />
    <asp:Button ID="btnCancel" runat="server" CssClass="btn btn-outline-secondary" Text="Cancel" OnClick="btnCancel_Click" CausesValidation="false" />

</asp:Content>
