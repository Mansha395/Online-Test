<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Result.aspx.cs" Inherits="OnlineTest.Student.Result" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Exam Result</title>

    <style>
        body {
            margin: 0;
            font-family: 'Segoe UI';
            background: linear-gradient(to right, #667eea, #764ba2);
            color: white;
            text-align: center;
        }

        .card {
            background: white;
            color: #333;
            width: 350px;
            margin: 40px auto;
            padding: 30px;
            border-radius: 15px;
        }

        .table {
            width: 80%;
            margin: auto;
            background: white;
            color: black;
            border-radius: 10px;
            overflow: hidden;
        }

        .table th {
            background: #667eea;
            color: white;
        }

        .table td, .table th {
            padding: 10px;
            text-align: center;
        }
    </style>
</head>

<body>
<form runat="server">

    <div class="card">
        <h2>🎉 Latest Result</h2>

        <asp:Label ID="lblScore" runat="server"></asp:Label><br />
        <asp:Label ID="lblPercentage" runat="server"></asp:Label><br />
        <asp:Label ID="lblMessage" runat="server"></asp:Label><br /><br />

        <asp:Button ID="btnBack" runat="server" Text="Back"
            OnClick="btnBack_Click" />
    </div>

    <h2>📊 All Results</h2>

    <asp:GridView ID="gvResults" runat="server" CssClass="table" AutoGenerateColumns="False">
        <Columns>
            <asp:BoundField DataField="ExamId" HeaderText="Exam ID" />
            <asp:BoundField DataField="TotalQuestions" HeaderText="Total" />
            <asp:BoundField DataField="Attempted" HeaderText="Attempted" />
            <asp:BoundField DataField="Correct" HeaderText="Correct" />
            <asp:BoundField DataField="Wrong" HeaderText="Wrong" />
            <asp:BoundField DataField="Skipped" HeaderText="Skipped" />
            <asp:BoundField DataField="Percentage" HeaderText="%" />
        </Columns>
    </asp:GridView>

</form>
</body>
</html>
