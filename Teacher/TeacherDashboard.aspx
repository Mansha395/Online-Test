<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="TeacherDashboard.aspx.cs" Inherits="OnlineTest.Teacher.TeacherDashboard" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">

<head runat="server">
    <title>Teacher Dashboard</title>

    <style>
        body {
            font-family: 'Segoe UI';
            margin: 0;
            background: linear-gradient(135deg, #dbeafe, #eff6ff);
        }

        .header {
            text-align: center;
            font-size: 30px;
            padding: 25px;
            font-weight: bold;
            color: #1e3a8a;
        }

        .dashboard {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));
            gap: 25px;
            width: 80%;
            margin: auto;
        }

        .card {
            height: 150px;
            border-radius: 12px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 18px;
            font-weight: bold;
            color: white;
            cursor: pointer;
            transition: 0.3s;
            text-align: center;
        }

        .card:hover {
            transform: translateY(-5px);
            box-shadow: 0px 10px 20px rgba(0,0,0,0.2);
        }

        /* Different Blue Shades */
        .c1 { background: #2563eb; }  /* strong blue */
        .c2 { background: #3b82f6; }
        .c3 { background: #60a5fa; }
        .c4 { background: #1e40af; }

        .btn-link {
            width: 100%;
            height: 100%;
            background: transparent;
            border: none;
            color: white;
            font-size: 18px;
            font-weight: bold;
            cursor: pointer;
        }
    </style>
</head>

<body>

<form id="form1" runat="server">

    <div class="header">📊 Teacher Dashboard</div>

    <div class="dashboard">

        <div class="card c1">
            <asp:Button ID="btnCreateExam" runat="server" Text="📝 View Exams"
                CssClass="btn-link" PostBackUrl="Exams.aspx" />
        </div>

        <div class="card c2">
            <asp:Button ID="btnAddQuestion" runat="server" Text="➕ Add Questions"
                CssClass="btn-link" PostBackUrl="AddQuestions.aspx" />
        </div>

        <div class="card c3">
            <asp:Button ID="btnViewResults" runat="server" Text="📊 View Results"
                CssClass="btn-link" PostBackUrl="ViewStudentResult.aspx" />
        </div>

        <div class="card c4">
            <asp:Button ID="btnLogout" runat="server" Text="🚪 Logout"
                CssClass="btn-link" PostBackUrl="TeacherLogout.aspx" />
        </div>

    </div>

</form>

</body>
</html>
