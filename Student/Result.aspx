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

        .container {
            margin-top: 80px;
        }

        .card {
            background: white;
            color: #333;
            width: 350px;
            margin: auto;
            padding: 30px;
            border-radius: 15px;
            box-shadow: 0 10px 25px rgba(0,0,0,0.3);
        }

        h2 {
            margin-bottom: 20px;
        }

        .score {
            font-size: 28px;
            margin-bottom: 10px;
        }

        .percentage {
            font-size: 20px;
            margin-bottom: 20px;
        }

        .progress {
            width: 100%;
            background: #ddd;
            border-radius: 20px;
            overflow: hidden;
            height: 20px;
            margin-bottom: 20px;
        }

        .progress-bar {
            height: 100%;
            background: #36d1dc;
            width: 0%;
            transition: width 1s ease-in-out;
        }

        .message {
            font-size: 18px;
            margin-bottom: 20px;
        }

        .btn {
            padding: 10px 20px;
            background: #667eea;
            color: white;
            border: none;
            border-radius: 8px;
            cursor: pointer;
        }

        .btn:hover {
            background: #4b5fd1;
        }
    </style>
</head>

<body>
    <form id="form1" runat="server">

        <div class="container">

            <div class="card">

                <h2>🎉 Your Result</h2>

                <div class="score">
                    <asp:Label ID="lblScore" runat="server"></asp:Label>
                </div>

                <div class="percentage">
                    <asp:Label ID="lblPercentage" runat="server"></asp:Label>
                </div>

                <div class="progress">
                    <div class="progress-bar" id="progressBar" runat="server"></div>
                </div>

                <div class="message">
                    <asp:Label ID="lblMessage" runat="server"></asp:Label>
                </div>

                <asp:Button ID="btnBack" runat="server" Text="Back to Dashboard" CssClass="btn" OnClick="btnBack_Click" />

            </div>

        </div>

    </form>
</body>
</html>
