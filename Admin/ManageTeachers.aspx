<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ManageTeachers.aspx.cs" Inherits="OnlineTest.Admin.ManageTeachers" %>

<form runat="server">

<h2>Manage Teachers</h2>

<!-- Add Teacher -->
<asp:TextBox ID="txtName" runat="server" Placeholder="Name"></asp:TextBox>
<asp:TextBox ID="txtEmail" runat="server" Placeholder="Email"></asp:TextBox>
<asp:TextBox ID="txtPassword" runat="server" Placeholder="Password"></asp:TextBox>

<asp:Button ID="btnAdd" runat="server" Text="Add Teacher" OnClick="btnAdd_Click" />

<br /><br />

<!-- Teacher List -->
<asp:GridView ID="gvTeachers" runat="server" AutoGenerateColumns="False" OnRowCommand="gvTeachers_RowCommand">

    <Columns>
        <asp:BoundField DataField="TeacherId" HeaderText="ID" />
        <asp:BoundField DataField="Name" HeaderText="Name" />
        <asp:BoundField DataField="Email" HeaderText="Email" />

        <asp:TemplateField>
            <ItemTemplate>
                <asp:Button runat="server" Text="Delete"
                    CommandName="DeleteTeacher"
                    CommandArgument='<%# Eval("TeacherId") %>' />
            </ItemTemplate>
        </asp:TemplateField>
    </Columns>

</asp:GridView>

</form>
