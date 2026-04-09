<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ManageStudents.aspx.cs" Inherits="OnlineTest.Admin.ManageStudents" %>

<form runat="server">

<h2>Manage Students</h2>

<!-- Add Student -->
<asp:TextBox ID="txtName" runat="server" Placeholder="Name"></asp:TextBox>
<asp:TextBox ID="txtEmail" runat="server" Placeholder="Email"></asp:TextBox>
<asp:TextBox ID="txtPassword" runat="server" Placeholder="Password"></asp:TextBox>

<asp:Button ID="btnAdd" runat="server" Text="Add Student" OnClick="btnAdd_Click" />

<br /><br />

<!-- Student List -->
<asp:GridView ID="gvStudents" runat="server" AutoGenerateColumns="False" OnRowCommand="gvStudents_RowCommand">

    <Columns>
        <asp:BoundField DataField="StudentId" HeaderText="ID" />
        <asp:BoundField DataField="Name" HeaderText="Name" />
        <asp:BoundField DataField="Email" HeaderText="Email" />

        <asp:TemplateField>
            <ItemTemplate>
                <asp:Button runat="server" Text="Delete"
                    CommandName="DeleteStudent"
                    CommandArgument='<%# Eval("StudentId") %>' />
            </ItemTemplate>
        </asp:TemplateField>
    </Columns><%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ManageStudents.aspx.cs" Inherits="OnlineTest.Admin.ManageStudents" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Manage Students</title>

    <style>
        body {
            font-family: Arial;
            background: #f4f6f9;
        }

        .container {
            width: 80%;
            margin: 40px auto;
        }

        h2 {
            text-align: center;
            color: #2c3e50;
        }

        .form-box {
            background: white;
            padding: 20px;
            border-radius: 10px;
            box-shadow: 0 0 10px #ccc;
            margin-bottom: 30px;
        }

        .form-box input {
            width: 30%;
            padding: 10px;
            margin: 10px;
            border-radius: 5px;
            border: 1px solid #ccc;
        }

        .btn {
            padding: 10px 20px;
            background: #2c3e50;
            color: white;
            border: none;
            border-radius: 5px;
            cursor: pointer;
        }

        .btn:hover {
            background: #1a252f;
        }

        .grid {
            background: white;
            padding: 20px;
            border-radius: 10px;
            box-shadow: 0 0 10px #ccc;
        }

        .grid th {
            background: #2c3e50;
            color: white;
            padding: 10px;
        }

        .grid td {
            padding: 10px;
            text-align: center;
        }

        .delete-btn {
            background: red;
            color: white;
            border: none;
            padding: 5px 10px;
            border-radius: 5px;
            cursor: pointer;
        }

        .delete-btn:hover {
            background: darkred;
        }
    </style>
</head>

<body>
<form runat="server">

<div class="container">

    <h2>👨‍🎓 Manage Students</h2>

    <!-- Add Student -->
    <div class="form-box">

        <asp:TextBox ID="TextBox1" runat="server" Placeholder="Enter Name"></asp:TextBox>

        <asp:TextBox ID="TextBox2" runat="server" Placeholder="Enter Email"></asp:TextBox>

        <asp:TextBox ID="TextBox3" runat="server" TextMode="Password" Placeholder="Enter Password"></asp:TextBox>

        <asp:Button ID="Button1" runat="server"
            Text="Add Student"
            CssClass="btn"
            OnClick="btnAdd_Click" />

    </div>

    <!-- Student List -->
    <div class="grid">

        <asp:GridView ID="GridView1" runat="server"
            AutoGenerateColumns="False"
            CssClass="table"
            OnRowCommand="gvStudents_RowCommand"
            GridLines="None">

            <Columns>
                <asp:BoundField DataField="StudentId" HeaderText="ID" />
                <asp:BoundField DataField="Name" HeaderText="Name" />
                <asp:BoundField DataField="Email" HeaderText="Email" />

                <asp:TemplateField HeaderText="Action">
                    <ItemTemplate>
                        <asp:Button runat="server"
                            Text="Delete"
                            CssClass="delete-btn"
                            CommandName="DeleteStudent"
                            CommandArgument='<%# Eval("StudentId") %>' />
                    </ItemTemplate>
                </asp:TemplateField>
            </Columns>

        </asp:GridView>

    </div>

</div>

</form>
</body>
</html>


</asp:GridView>

</form>
