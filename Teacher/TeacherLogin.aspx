<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="TeacherLogin.aspx.cs" Inherits="OnlineTest.Teacher.TeacherLogin" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">

<head runat="server">
    <title>Teacher Login</title>

    <style>
        body {
            font-family: 'Segoe UI';
            background: linear-gradient(135deg, #dfe9f3, #ffffff);
        }

        .login-box {
            width: 350px;
            margin: 100px auto;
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
            background: #3498db;
            color: white;
            border: none;
            cursor: pointer;
            border-radius: 6px;
        }

        .btn:hover {
            background: #2980b9;
        }

        .title {
            font-size: 22px;
            margin-bottom: 15px;
        }
    </style>
</head>

<body>

<form id="form1" runat="server">

    <div class="login-box">

        <div class="title">👨‍🏫 Teacher Login</div>

        <asp:TextBox ID="txtUsername" runat="server" Placeholder="Username"></asp:TextBox>
        <asp:TextBox ID="txtPassword" runat="server" TextMode="Password" Placeholder="Password"></asp:TextBox>

        <br />

        <asp:Button ID="btnLogin" runat="server" Text="Login"
            CssClass="btn" OnClick="btnLogin_Click" />

        <br /><br />

        <asp:Label ID="lblMsg" runat="server" ForeColor="Red"></asp:Label>

    </div>

</form>

</body>
</html>
