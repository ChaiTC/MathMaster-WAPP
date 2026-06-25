<%@ Page Title="Quiz List" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="QuizList.aspx.cs" Inherits="MathMaster_WAPP.QuizList" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">

    <h2>Available Quizzes</h2>

    <asp:GridView ID="gvQuiz"
        runat="server"
        AutoGenerateColumns="False"
        CellPadding="8"
        GridLines="Both"
        OnRowCommand="gvQuiz_RowCommand">

        <Columns>

            <asp:BoundField DataField="QuizID" HeaderText="Quiz ID" />

            <asp:BoundField DataField="QuizTitle" HeaderText="Quiz Title" />

            <asp:BoundField DataField="Description" HeaderText="Description" />

            <asp:TemplateField HeaderText="Action">
                <ItemTemplate>

                    <asp:Button
                        ID="btnStart"
                        runat="server"
                        Text="Start Quiz"
                        CommandName="StartQuiz"
                        CommandArgument='<%# Eval("QuizID") %>' />

                </ItemTemplate>
            </asp:TemplateField>

        </Columns>

    </asp:GridView>

</asp:Content>