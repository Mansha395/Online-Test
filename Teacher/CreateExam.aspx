<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="CreateExam.aspx.cs" Inherits="OnlineTest.Teacher.CreateExam" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">

<head runat="server">
    <title>Create Exam</title>

    <style>
        body {
            font-family: 'Segoe UI';
            background: linear-gradient(135deg, #eef2f3, #ffffff);
        }

        .box {
            width: 400px;
            margin: 80px auto;
            padding: 30px;
            background: white;
            border-radius: 12px;
            box-shadow: 0px 10px 25px rgba(0,0,0,0.1);
            text-align: center;
        }

        input {
            width: 90%;
            padding: 10px;
            margin: 10px 0;
        }

        .btn {
            padding: 10px 20px;
            background: #27ae60;
            color: white;
            border: none;
            border-radius: 6px;
            cursor: pointer;
        }

        .btn:hover {
            background: #219150;
        }
    </style>
</head>

<body>

<form id="form1" runat="server">

    <div class="box">

        <h2>➕ Create Exam</h2>

        <asp:TextBox ID="txtExamName" runat="server" Placeholder="Exam Name"></asp:TextBox>
        <asp:TextBox ID="txtTotalQ" runat="server" Placeholder="Total Questions"></asp:TextBox>

        <br />

        <asp:Button ID="btnCreate" runat="server" Text="Create Exam"
            CssClass="btn" OnClick="btnCreate_Click" />

        <br /><br />

        <asp:Label ID="lblMsg" runat="server" ForeColor="Green"></asp:Label>

    </div>

</form>

</body>
</html>
