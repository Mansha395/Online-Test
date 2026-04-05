<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Exams.aspx.cs" Inherits="OnlineTest.Teacher.Exams" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Manage Exams</title>

    <style>
        body {
            font-family: 'Segoe UI';
            background: #eef2ff;
        }

        .container {
            width: 80%;
            margin: 40px auto;
            background: white;
            padding: 25px;
            border-radius: 10px;
            box-shadow: 0px 10px 25px rgba(0,0,0,0.1);
        }

        h2 {
            text-align: center;
            color: #1e3a8a;
        }

        .btn {
            padding: 8px 14px;
            border: none;
            border-radius: 6px;
            cursor: pointer;
            color: white;
        }

        .edit { background: #3b82f6; }
        .delete { background: #ef4444; }

        .add-btn {
            margin-top: 20px;
            background: #2563eb;
            padding: 12px;
            width: 200px;
        }

        table {
            width: 100%;
            margin-top: 20px;
            border-collapse: collapse;
        }

        th, td {
            padding: 12px;
            border-bottom: 1px solid #ddd;
            text-align: center;
        }
    </style>
</head>

<body>

<form id="form1" runat="server">

<div class="container">

    <h2>📘 Manage Exams</h2>

    <asp:GridView ID="gvExams" runat="server" AutoGenerateColumns="False"
        OnRowCommand="gvExams_RowCommand" DataKeyNames="ExamId">

        <Columns>
            <asp:BoundField DataField="ExamId" HeaderText="ID" />
            <asp:BoundField DataField="ExamName" HeaderText="Exam Name" />
            <asp:BoundField DataField="TotalQuestions" HeaderText="Questions" />

            <asp:TemplateField HeaderText="Actions">
                <ItemTemplate>
                    <asp:Button ID="btnEdit" runat="server" Text="Edit"
                        CssClass="btn edit"
                        CommandName="EditExam"
                        CommandArgument='<%# Eval("ExamId") %>' />

                    <asp:Button ID="btnDelete" runat="server" Text="Delete"
                        CssClass="btn delete"
                        CommandName="DeleteExam"
                        CommandArgument='<%# Eval("ExamId") %>'
                        OnClientClick="return confirm('Are you sure?');" />
                </ItemTemplate>
            </asp:TemplateField>
        </Columns>

    </asp:GridView>

    <asp:Button ID="btnAddNew" runat="server" Text="➕ Add New Exam"
        CssClass="btn add-btn" PostBackUrl="CreateExam.aspx" />

    <br /><br />

    <asp:Label ID="lblMsg" runat="server" ForeColor="Green"></asp:Label>

</div>

</form>

</body>
</html>
