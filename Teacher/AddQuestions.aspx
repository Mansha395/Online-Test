<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="AddQuestions.aspx.cs" Inherits="OnlineTest.Teacher.AddQuestions" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">

<head runat="server">
    <title>Add Questions</title>

    <style>
        body {
            font-family: 'Segoe UI';
            background: linear-gradient(135deg, #eef2f3, #ffffff);
        }

        .box {
            width: 500px;
            margin: 40px auto;
            padding: 25px;
            background: white;
            border-radius: 10px;
            box-shadow: 0px 10px 25px rgba(0,0,0,0.1);
        }

        input, textarea, select {
            width: 95%;
            padding: 10px;
            margin: 8px 0;
        }

        .btn {
            padding: 10px 20px;
            background: #e67e22;
            color: white;
            border: none;
            border-radius: 6px;
            cursor: pointer;
        }

        .btn:hover {
            background: #ca6f1e;
        }
    </style>
</head>

<body>

<form id="form1" runat="server">

<div class="box">

    <h2>➕ Add Question</h2>

    <asp:DropDownList ID="ddlExam" runat="server"></asp:DropDownList>

    <asp:TextBox ID="txtQuestion" runat="server" TextMode="MultiLine" Placeholder="Enter Question"></asp:TextBox>

    <asp:TextBox ID="txtA" runat="server" Placeholder="Option A"></asp:TextBox>
    <asp:TextBox ID="txtB" runat="server" Placeholder="Option B"></asp:TextBox>
    <asp:TextBox ID="txtC" runat="server" Placeholder="Option C"></asp:TextBox>
    <asp:TextBox ID="txtD" runat="server" Placeholder="Option D"></asp:TextBox>

    <asp:DropDownList ID="ddlAnswer" runat="server">
        <asp:ListItem Text="Select Correct Answer" Value="" />
        <asp:ListItem Text="Option A" Value="A" />
        <asp:ListItem Text="Option B" Value="B" />
        <asp:ListItem Text="Option C" Value="C" />
        <asp:ListItem Text="Option D" Value="D" />
    </asp:DropDownList>

    <br />

    <asp:Button ID="btnAdd" runat="server" Text="Add Question"
        CssClass="btn" OnClick="btnAdd_Click" />

    <br /><br />

    <asp:Label ID="lblMsg" runat="server" ForeColor="Green"></asp:Label>

</div>

</form>

</body>
</html>
