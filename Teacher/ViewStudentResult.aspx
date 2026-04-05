<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ViewStudentResult.aspx.cs" Inherits="OnlineTest.Teacher.ViewStudentResult" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">

<head runat="server">
    <title>Student Results</title>

    <style>
        body {
            font-family: 'Segoe UI';
            background: linear-gradient(135deg, #f5f7fa, #c3cfe2);
        }

        .header {
            text-align: center;
            font-size: 26px;
            margin-top: 20px;
        }

        .container {
            width: 80%;
            margin: 30px auto;
            background: white;
            padding: 25px;
            border-radius: 12px;
            box-shadow: 0px 10px 25px rgba(0,0,0,0.1);
        }

        table {
            width: 100%;
        }

        th {
            background: #2c3e50;
            color: white;
            padding: 10px;
        }

        td {
            padding: 10px;
            text-align: center;
        }
    </style>
</head>

<body>

<form id="form1" runat="server">

    <div class="header">📊 Student Results</div>

    <div class="container">

        <asp:GridView ID="gvResult" runat="server" AutoGenerateColumns="true"></asp:GridView>

    </div>

</form>

</body>
</html>
