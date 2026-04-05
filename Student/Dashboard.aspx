<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Dashboard.aspx.cs" Inherits="OnlineTest.Student.Dashboard" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Student Dashboard</title>

    <style>
        body {
            margin: 0;
            font-family: 'Segoe UI', sans-serif;
            background: linear-gradient(to right, #f5f5dc, #d2b48c);
            color: #4b2e2e;
            text-align: center;
        }

        .container {
            margin-top: 70px;
        }

        h1 {
            font-size: 38px;
            margin-bottom: 10px;
        }

        .quote {
            font-style: italic;
            font-size: 16px;
            margin-bottom: 20px;
            opacity: 0.8;
        }

        .welcome {
            font-size: 20px;
            margin-bottom: 40px;
        }

        .cards {
            display: flex;
            justify-content: center;
            gap: 40px;
            flex-wrap: wrap;
        }

        .card {
            background: #fffaf0;
            color: #4b2e2e;
            width: 240px;
            padding: 30px;
            border-radius: 15px;
            cursor: pointer;
            transition: all 0.3s ease;
            box-shadow: 0 8px 20px rgba(75,46,46,0.2);
        }

        .card:hover {
            transform: translateY(-12px) scale(1.05);
            box-shadow: 0 12px 25px rgba(75,46,46,0.3);
        }

        .card h2 {
            margin-bottom: 10px;
        }

        a {
            text-decoration: none;
            color: inherit;
        }

        .logout {
            margin-top: 60px;
        }

        .logout a {
            color: #4b2e2e;
            font-size: 16px;
            text-decoration: underline;
        }

        .footer-quote {
            margin-top: 40px;
            font-size: 14px;
            opacity: 0.8;
        }
    </style>
</head>

<body>
    <form id="form1" runat="server">

        <div class="container">

            <h1>Student Dashboard</h1>

            <div class="quote">
                "Success is the sum of small efforts repeated daily."
            </div>

            <div class="welcome">
                Welcome, <asp:Label ID="lblName" runat="server"></asp:Label>
            </div>

            <div class="cards">

                
                

                <a href="AvailableExams.aspx">

                    <div class="card">
                        <h2>📘 Available Exams</h2>
                        <p>View and start your exams</p>
                    </div>
                </a>

                <a href="Result.aspx">
                    <div class="card">
                        <h2>📊 View Result</h2>
                        <p>Check your performance</p>
                    </div>
                </a>

            </div>

            <div class="logout">
                <asp:LinkButton ID="btnLogout" runat="server" OnClick="btnLogout_Click">
                    Logout
                </asp:LinkButton>
            </div>

            <div class="footer-quote">
                "Your future is created by what you do today."
            </div>

        </div>

    </form>
</body>
</html>
