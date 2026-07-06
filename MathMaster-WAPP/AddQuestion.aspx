<%@ Page Title="Add / Edit Question" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="AddQuestion.aspx.cs" Inherits="MathMaster_WAPP.AddQuestion" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">

    <h2>Add / Edit Question</h2>
    <p class="text-muted">Add a multiple-choice maths question to a quiz.</p>

    <div class="mb-3">
        <asp:Label ID="lblMsg" runat="server" CssClass="text-danger"></asp:Label>
    </div>

    <div class="mb-3">
        <asp:Label ID="lblQuiz" runat="server" AssociatedControlID="ddlQuizSelect" CssClass="form-label" Text="Quiz"></asp:Label>
        <asp:DropDownList ID="ddlQuizSelect" runat="server" CssClass="form-select"></asp:DropDownList>
    </div>

    <div class="mb-3">
        <asp:Label ID="lblQ" runat="server" AssociatedControlID="txtQuestion" CssClass="form-label" Text="Question"></asp:Label>
        <asp:TextBox ID="txtQuestion" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="3"></asp:TextBox>
    </div>

    <div class="row">
        <div class="col-md-6 mb-3">
            <asp:Label ID="lblA" runat="server" AssociatedControlID="txtA" CssClass="form-label" Text="Option A"></asp:Label>
            <asp:TextBox ID="txtA" runat="server" CssClass="form-control"></asp:TextBox>
        </div>
        <div class="col-md-6 mb-3">
            <asp:Label ID="lblB" runat="server" AssociatedControlID="txtB" CssClass="form-label" Text="Option B"></asp:Label>
            <asp:TextBox ID="txtB" runat="server" CssClass="form-control"></asp:TextBox>
        </div>
        <div class="col-md-6 mb-3">
            <asp:Label ID="lblC" runat="server" AssociatedControlID="txtC" CssClass="form-label" Text="Option C"></asp:Label>
            <asp:TextBox ID="txtC" runat="server" CssClass="form-control"></asp:TextBox>
        </div>
        <div class="col-md-6 mb-3">
            <asp:Label ID="lblD" runat="server" AssociatedControlID="txtD" CssClass="form-label" Text="Option D"></asp:Label>
            <asp:TextBox ID="txtD" runat="server" CssClass="form-control"></asp:TextBox>
        </div>
    </div>

    <div class="mb-3">
        <asp:Label ID="lblCorrect" runat="server" AssociatedControlID="ddlCorrect" CssClass="form-label" Text="Correct Answer"></asp:Label>
        <asp:DropDownList ID="ddlCorrect" runat="server" CssClass="form-select">
            <asp:ListItem Value="A">A</asp:ListItem>
            <asp:ListItem Value="B">B</asp:ListItem>
            <asp:ListItem Value="C">C</asp:ListItem>
            <asp:ListItem Value="D">D</asp:ListItem>
        </asp:DropDownList>
    </div>

    <asp:Button ID="btnSave" runat="server" CssClass="btn btn-primary" Text="Save" OnClick="btnSave_Click" />
    <asp:Button ID="btnCancel" runat="server" CssClass="btn btn-outline-secondary" Text="Cancel" OnClick="btnCancel_Click" CausesValidation="false" />

</asp:Content>
