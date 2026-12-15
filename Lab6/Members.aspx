<%@ Page Title="Members" Language="C#" MasterPageFile="~/Lab5/lab5.Master" AutoEventWireup="true" CodeBehind="Members.aspx.cs" Inherits="WebApplicationMaster.Lab6.Members" %>
<asp:Content ID="TitleContent1" ContentPlaceHolderID="TitleContent" runat="server">Members</asp:Content>
<asp:Content ID="HeadContent1" ContentPlaceHolderID="HeadContent" runat="server"></asp:Content>
<asp:Content ID="MainContent1" ContentPlaceHolderID="MainContent" runat="server">
    <h1>Members Only</h1>
    <p>Welcome, <asp:Label ID="UsernameLabel" runat="server"></asp:Label>.</p>
    <p>This page is available to signed-in members.</p>
</asp:Content>
