<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="OnlineTest.Default" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Online Test System</title>

    <style>
        body {
            margin: 0;
            font-family: 'Segoe UI', sans-serif;
            background: linear-gradient(to right, #667eea, #764ba2);
            color: white;
            text-align: center;
        }

        .container {
            margin-top: 80px;
        }

        h1 {
            font-size: 40px;
            margin-bottom: 10px;
        }

        .quote {
            font-size: 18px;
            margin-bottom: 50px;
            font-style: italic;
            opacity: 0.9;
        }

        .card-container {
            display: flex;
            justify-content: center;
            gap: 40px;
        }

        .card {
            background: white;
            color: #333;
            width: 200px;
            padding: 30px 20px;
            border-radius: 15px;
            cursor: pointer;
            transition: 0.3s;
            box-shadow: 0 8px 20px rgba(0,0,0,0.2);
        }

        .card:hover {
            transform: translateY(-10px) scale(1.05);
            background: #f5f5f5;
        }

        .card h2 {
            margin-bottom: 10px;
        }

        .footer {
            margin-top: 80px;
            font-size: 16px;
            opacity: 0.8;
        }

        a {
            text-decoration: none;
            color: inherit;
        }
    </style>
</head>

<body>
    <form id="form1" runat="server">
        <div class="container">

            <h1>Online Test System</h1>

            <div class="quote">
                "Success is the sum of small efforts, repeated day in and day out."
            </div>

            <div class="card-container">

                <a href="Admin/AdminLogin.aspx">
                    <div class="card">
                        <h2>Admin</h2>
                        <p>Manage system</p>
                    </div>
                </a>

                <a href="Student/StudentLogin.aspx">
                    <div class="card">
                        <h2>Student</h2>
                        <p>Take exams</p>
                    </div>
                </a>

                <a href="Teacher/TeacherLogin.aspx">
                    <div class="card">
                        <h2>Teacher</h2>
                        <p>Create exams</p>
                    </div>
                </a>

            </div>

            <div class="footer">
                "Push yourself, because no one else is going to do it for you."
            </div>

        </div>
    </form>
</body>
</html>
