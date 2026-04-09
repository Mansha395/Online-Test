<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="AdminDashboard.aspx.cs" Inherits="OnlineTest.Admin.AdminDashboard" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Admin Dashboard</title>

    <style>
        body { font-family: Arial; background: #f4f6f9; }

        .topbar {
            background: #2c3e50;
            color: white;
            padding: 15px;
            text-align: right;
        }

        .topbar span {
            float: left;
            font-weight: bold;
        }

        .container {
            width: 70%;
            margin: 60px auto;
            text-align: center;
        }

        .card {
            display: inline-block;
            width: 220px;
            padding: 25px;
            margin: 20px;
            background: white;
            box-shadow: 0 0 10px #ccc;
            border-radius: 10px;
            transition: 0.3s;
        }

        .card:hover {
            transform: scale(1.05);
        }

        a {
            text-decoration: none;
            font-weight: bold;
            color: #2c3e50;
        }

        .btnLogout {
            background: red;
            color: white;
            border: none;
            padding: 8px 15px;
            cursor: pointer;
            border-radius: 5px;
        }
    </style>
</head>

<body>
<form runat="server">

    <!-- Top Bar -->
    <div class="topbar">
        <span>Welcome, <asp:Label ID="lblAdmin" runat="server"></asp:Label></span>

        <asp:Button ID="btnLogout" runat="server"
            Text="Logout"
            CssClass="btnLogout"
            OnClick="btnLogout_Click" />
    </div>

    <!-- Dashboard -->
    <div class="container">
        <h2>Admin Dashboard</h2>

        <div class="card">
            <a href="ManageStudents.aspx">👨‍🎓 Manage Students</a>
        </div>

        <div class="card">
            <a href="ManageTeachers.aspx">👩‍🏫 Manage Teachers</a>
        </div>

        <div class="card">
            <a href="ManageExams.aspx">📝 Manage Exams</a>
        </div>
    </div>

</form>
</body>
</html>
