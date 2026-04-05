<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="AvailableExams.aspx.cs" Inherits="OnlineTest.Student.AvailableExams" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">

<head runat="server">
    <title>Available Exams</title>

    <style>
        body {
            font-family: 'Segoe UI', sans-serif;
            background: linear-gradient(135deg, #f5f7fa, #c3cfe2);
            margin: 0;
        }

        .header {
            text-align: center;
            padding: 25px;
            font-size: 28px;
            font-weight: bold;
            color: #2c3e50;
        }

        .card {
            width: 75%;
            margin: auto;
            background: white;
            padding: 30px;
            border-radius: 15px;
            box-shadow: 0px 10px 25px rgba(0,0,0,0.1);
        }

        .subheading {
            text-align: left;
            color: #555;
            margin-bottom: 15px;
            font-size: 18px;
        }

        table {
            width: 100%;
            border-collapse: collapse;
        }

        th {
            background-color: #2c3e50;
            color: white;
            padding: 12px;
            text-align: center;
        }

        td {
            padding: 12px;
            text-align: center;
            border-bottom: 1px solid #ddd;
        }

        tr:hover {
            background-color: #f2f2f2;
        }

        .btn {
            background: linear-gradient(135deg, #3498db, #2980b9);
            color: white;
            border: none;
            padding: 8px 16px;
            border-radius: 6px;
            cursor: pointer;
        }

        .btn:hover {
            background: linear-gradient(135deg, #2980b9, #1f6391);
        }

        .btn-disabled {
            background: gray !important;
            cursor: not-allowed !important;
        }

        .done {
            color: green;
            font-weight: bold;
        }

        .pending {
            color: orange;
            font-weight: bold;
        }
    </style>
</head>

<body>

<form id="form1" runat="server">

    <div class="header">📘 Available Exams</div>

    <div class="card">

        <!-- FIXED: moved outside CSS -->
        <h3 class="subheading">Choose an exam to begin</h3>

        <asp:GridView ID="gvExam" runat="server"
            AutoGenerateColumns="false"
            OnRowDataBound="gvExam_RowDataBound">

            <Columns>

                <asp:BoundField DataField="ExamId" HeaderText="Exam ID" />
                <asp:BoundField DataField="ExamName" HeaderText="Exam Name" />
                <asp:BoundField DataField="TotalQuestions" HeaderText="Questions" />

                <asp:TemplateField HeaderText="Status">
                    <ItemTemplate>
                        <asp:Label ID="lblStatus" runat="server"></asp:Label>
                    </ItemTemplate>
                </asp:TemplateField>

                <asp:TemplateField HeaderText="Action">
                    <ItemTemplate>
                        <asp:Button ID="btnStart" runat="server"
                            Text="Start"
                            CssClass="btn"
                            CommandArgument='<%# Eval("ExamId") %>'
                            OnClick="btnStart_Click" />
                    </ItemTemplate>
                </asp:TemplateField>

            </Columns>

        </asp:GridView>

    </div>

</form>

</body>
</html>
