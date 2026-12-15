<%@ Page Title="Admin" Language="C#" MasterPageFile="~/Lab5/lab5.Master" AutoEventWireup="true" CodeBehind="Admin.aspx.cs" Inherits="WebApplicationMaster.Lab5.Admin" %>
<asp:Content ID="Content1" ContentPlaceHolderID="TitleContent" runat="server">
    Admin
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="HeadContent" runat="server">
</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="MainContent" runat="server">
    <h1>Admin Dashboard</h1>
    <p>Signed in as <asp:Label ID="UsernameLabel" runat="server"></asp:Label></p>

    <h2>Registered Users</h2>
    <asp:GridView ID="UsersGridView" runat="server" AutoGenerateColumns="False" EmptyDataText="No users found." CellPadding="6">
        <Columns>
            <asp:BoundField DataField="Username" HeaderText="Username" />
            <asp:BoundField DataField="Type" HeaderText="Account Type" />
        </Columns>
    </asp:GridView>
</asp:Content>
