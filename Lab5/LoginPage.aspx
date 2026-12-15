<%@ Page Title="Login" Language="C#" MasterPageFile="~/Lab5/lab5.Master" AutoEventWireup="true" CodeBehind="LoginPage.aspx.cs" Inherits="WebApplicationMaster.Lab5.LoginPage" %>

<asp:Content ID="Content1" ContentPlaceHolderID="TitleContent" runat="server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="HeadContent" runat="server">
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="MainContent" runat="server">
    <asp:Label ID="Label1" runat="server" Font-Size="16pt" ForeColor="Black" Text="Login"></asp:Label>
    <br /><br />

    <asp:Label ID="Label2" runat="server" Text="Username: "></asp:Label>
    <asp:TextBox ID="TextBox1" runat="server"></asp:TextBox>
    <br /><br />

    <asp:Label ID="Label3" runat="server" Text="Password: "></asp:Label>
    <asp:TextBox ID="TextBox2" runat="server" TextMode="Password"></asp:TextBox>
    <br /><br />

    <asp:Button ID="Button1" runat="server" Text="Login" OnClick="Button1_Click" />
    <br /><br />

    <asp:Label ID="LabelMessage" runat="server" Text=""></asp:Label>
</asp:Content>