<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="AdminLogin.aspx.cs" Inherits="OnlineTest.Admin.AdminLogin" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Admin Login</title>

    <style>
        body { font-family: Arial; background: #f4f6f9; }
        .box {
            width: 300px;
            margin: 100px auto;
            padding: 25px;
            background: white;
            box-shadow: 0 0 10px #ccc;
            border-radius: 10px;
        }
        input { width: 100%; padding: 10px; margin: 10px 0; }
        .btn { background: #2c3e50; color: white; border: none; cursor: pointer; }
        .msg { color: red; }
    </style>
</head>

<body>
<form runat="server">
    <div class="box">
        <h2>Admin Login</h2>

        <asp:TextBox ID="txtUsername" runat="server" Placeholder="Username"></asp:TextBox>
        <asp:TextBox ID="txtPassword" runat="server" TextMode="Password" Placeholder="Password"></asp:TextBox>

        <asp:Button ID="btnLogin" runat="server" Text="Login"
            CssClass="btn" OnClick="btnLogin_Click" />

        <asp:Label ID="lblMsg" runat="server" CssClass="msg"></asp:Label>
    </div>
</form>
</body>
</html>
