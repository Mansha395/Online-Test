<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="TakeExam.aspx.cs" Inherits="OnlineTest.Student.TakeExam" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">

<head runat="server">
    <title>Take Exam</title>

    <style>
        body {
            font-family: 'Segoe UI', sans-serif;
            background: linear-gradient(135deg, #e3f2fd, #ffffff);
            margin: 0;
        }

        .header {
            text-align: center;
            padding: 20px;
            font-size: 26px;
            font-weight: bold;
            color: #2c3e50;
        }

        .container {
            width: 65%;
            margin: 20px auto;
            background: white;
            padding: 30px;
            border-radius: 12px;
            box-shadow: 0 8px 25px rgba(0,0,0,0.1);
        }

        .question {
            font-size: 20px;
            font-weight: 600;
            margin-bottom: 20px;
            color: #333;
        }

        .options {
            margin-bottom: 25px;
        }

        .options input {
            margin-right: 10px;
        }

        .options label {
            font-size: 16px;
        }

        .btn {
            padding: 10px 20px;
            background: linear-gradient(135deg, #3498db, #2980b9);
            color: white;
            border: none;
            border-radius: 6px;
            cursor: pointer;
            margin-right: 10px;
            transition: 0.3s;
        }

        .btn:hover {
            background: linear-gradient(135deg, #2980b9, #1f6391);
        }

        .footer {
            text-align: right;
        }
    </style>
</head>

<body>

<form id="form1" runat="server">

    <div class="header">📝 Online Exam</div>

    <div class="container">

        <!-- Question -->
        <asp:Label ID="lblQuestion" runat="server" CssClass="question"></asp:Label>

        <!-- Options -->
        <div class="options">
            <asp:RadioButtonList ID="rblOptions" runat="server" RepeatDirection="Vertical"></asp:RadioButtonList>
        </div>

        <!-- Buttons -->
        <div class="footer">
            <asp:Button ID="btnNext" runat="server" Text="Next ➜"
                CssClass="btn" OnClick="btnNext_Click" />

            <asp:Button ID="btnSubmit" runat="server" Text="Submit Exam ✔"
                CssClass="btn" OnClick="btnSubmit_Click" Visible="false" />
        </div>

    </div>

</form>

</body>
</html>
