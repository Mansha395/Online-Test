<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="StudentRegister.aspx.cs" Inherits="OnlineTest.Student.StudentRegister" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Student Register</title>

    <style>
        body {
            font-family: Arial;
            background: #f5f7fa;
        }

        .box {
            width: 350px;
            margin: 80px auto;
            background: white;
            padding: 25px;
            border-radius: 10px;
            box-shadow: 0 0 10px #ccc;
        }

        input {
            width: 100%;
            padding: 10px;
            margin: 10px 0;
        }

        .btn {
            background: #3498db;
            color: white;
            border: none;
            cursor: pointer;
        }

        .msg {
            color: red;
        }
    </style>
</head>

<body>
<form id="form1" runat="server">
    <div class="box">
        <h2>Student Register</h2>

        <asp:TextBox ID="txtName" runat="server" Placeholder="Full Name"></asp:TextBox>
        <asp:TextBox ID="txtEmail" runat="server" Placeholder="Email"></asp:TextBox>
        <asp:TextBox ID="txtPassword" runat="server" TextMode="Password" Placeholder="Password"></asp:TextBox>

        <asp:Button ID="btnRegister" runat="server" Text="Register"
            CssClass="btn" OnClick="btnRegister_Click" />

        <asp:Label ID="lblMsg" runat="server" CssClass="msg"></asp:Label>
    </div>
</form>
</body>
</html>
