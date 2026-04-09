<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ManageExams.aspx.cs" Inherits="OnlineTest.Admin.ManageExams" %>

<form runat="server">

<h2>Manage Exams</h2>

<!-- Add Exam -->
<asp:TextBox ID="txtExamName" runat="server" Placeholder="Exam Name"></asp:TextBox>

<asp:Button ID="btnAddExam" runat="server" Text="Add Exam" OnClick="btnAddExam_Click" />

<br /><br />

<!-- Exam List -->
<asp:GridView ID="gvExams" runat="server" AutoGenerateColumns="False" OnRowCommand="gvExams_RowCommand">

    <Columns>
        <asp:BoundField DataField="ExamId" HeaderText="ID" />
        <asp:BoundField DataField="ExamName" HeaderText="Exam Name" />

        <asp:TemplateField>
            <ItemTemplate>
                <asp:Button runat="server" Text="Delete"
                    CommandName="DeleteExam"
                    CommandArgument='<%# Eval("ExamId") %>' />
            </ItemTemplate>
        </asp:TemplateField>
    </Columns>

</asp:GridView>

</form>
