<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Dashboard.aspx.cs" Inherits="OnlineTest.Student.Dashboard" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Student Dashboard</title>

    <style>
        body {
            margin: 0;
            font-family: 'Segoe UI', sans-serif;
            background: linear-gradient(135deg, #e0f2fe, #f0f9ff);
        }

        .header {
            text-align: center;
            padding: 30px 20px 10px;
            color: #1e3a8a;
        }

        .header h1 {
            margin: 0;
            font-size: 34px;
        }

        .quote {
            font-style: italic;
            font-size: 14px;
            margin-top: 5px;
            color: #475569;
        }

        .welcome {
            text-align: center;
            margin-top: 15px;
            font-size: 18px;
            color: #334155;
        }

        .dashboard {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(240px, 1fr));
            gap: 25px;
            width: 80%;
            margin: 40px auto;
        }

        .card {
            background: white;
            padding: 30px;
            border-radius: 16px;
            text-align: center;
            cursor: pointer;
            transition: 0.3s;
            box-shadow: 0px 8px 20px rgba(0,0,0,0.08);
        }

        .card:hover {
            transform: translateY(-8px);
            box-shadow: 0px 12px 25px rgba(0,0,0,0.15);
        }

        .card h2 {
            margin-bottom: 10px;
            color: #1e40af;
        }

        .card p {
            color: #64748b;
        }

        a {
            text-decoration: none;
        }

        .logout {
            text-align: center;
            margin-top: 30px;
        }

        .logout-btn {
            padding: 10px 20px;
            background: #ef4444;
            color: white;
            border: none;
            border-radius: 8px;
            cursor: pointer;
        }

        .logout-btn:hover {
            background: #dc2626;
        }

        .footer {
            text-align: center;
            margin-top: 40px;
            font-size: 14px;
            color: #475569;
        }
    </style>
</head>

<body>

<form id="form1" runat="server">

    <div class="header">
        <h1>🎓 Student Dashboard</h1>
        <div class="quote">
            "Success is the sum of small efforts repeated daily."
        </div>
    </div>

    <div class="welcome">
        Welcome, <asp:Label ID="lblName" runat="server"></asp:Label>
    </div>

    <div class="dashboard">

        <a href="AvailableExams.aspx">
            <div class="card">
                <h2>📘 Available Exams</h2>
                <p>View and start exams</p>
            </div>
        </a>

        <a href="Result.aspx">
            <div class="card">
                <h2>📊 View Results</h2>
                <p>Check your performance</p>
            </div>
        </a>

    </div>

   <div class="logout">
    <asp:LinkButton ID="btnLogout" runat="server"
        CssClass="logout-btn" OnClick="btnLogout_Click">
        Logout
    </asp:LinkButton>
</div>


    <div class="footer">
        "Your future is created by what you do today."
    </div>

</form>

</body>
</html>
