<%@ Page Title="" Language="C#" MasterPageFile="~/Lab5/lab5.Master" AutoEventWireup="true" CodeBehind="homepage.aspx.cs" Inherits="WebApplicationMaster.Webform2.homepage" %>
<asp:Content ID="Content1" ContentPlaceHolderID="TitleContent" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="HeadContent" runat="server">
</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="MainContent" runat="server">
    <asp:Label ID="Label3" runat="server" Font-Size="Larger" ForeColor="Blue" Text="Login"></asp:Label>
    <br />
    <asp:Label ID="Label1" runat="server" ForeColor="Blue" Text="Username:"></asp:Label>
&nbsp;
    <asp:TextBox ID="TextBox1" runat="server"></asp:TextBox>
    <br />
    <asp:Label ID="Label2" runat="server" ForeColor="Blue" Text="Password:"></asp:Label>
&nbsp;
    <asp:TextBox ID="TextBox2" runat="server"></asp:TextBox>
    <br />
    <br />
    <asp:Button ID="Button1" runat="server" OnClick="Button1_Click" Text="Login" />
    <br />
    <br />
    <asp:Label ID="Label5" runat="server"></asp:Label>
    <br />
    <br />
</asp:Content>
