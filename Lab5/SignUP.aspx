<%@ Page Title="Sign Up" Language="C#" MasterPageFile="~/Lab5/lab5.Master" AutoEventWireup="true" CodeBehind="SignUP.aspx.cs" Inherits="WebApplicationMaster.Lab5.SignUP" %>

<asp:Content ID="TitleContent1" ContentPlaceHolderID="TitleContent" runat="server">
    Sign Up
</asp:Content>

<asp:Content ID="HeadContent1" ContentPlaceHolderID="HeadContent" runat="server">
</asp:Content>

<asp:Content ID="MainContent1" ContentPlaceHolderID="MainContent" runat="server">
    <asp:Label ID="HeadingLabel" runat="server" Font-Size="16pt" ForeColor="Black" Text="Sign Up"></asp:Label>
    <br /><br />

    <asp:Label ID="UsernameLabel" runat="server" AssociatedControlID="UsernameTextBox" Text="Username: "></asp:Label>
    <asp:TextBox ID="UsernameTextBox" runat="server" MaxLength="100"></asp:TextBox>
    <br /><br />

    <asp:Label ID="EmailLabel" runat="server" AssociatedControlID="EmailTextBox" Text="Email: "></asp:Label>
    <asp:TextBox ID="EmailTextBox" runat="server" TextMode="Email" MaxLength="254"></asp:TextBox>
    <br /><br />

    <asp:Label ID="PasswordLabel" runat="server" AssociatedControlID="PasswordTextBox" Text="Password: "></asp:Label>
    <asp:TextBox ID="PasswordTextBox" runat="server" TextMode="Password" MaxLength="255"></asp:TextBox>
    <br /><br />

    <asp:Label ID="ConfirmPasswordLabel" runat="server" AssociatedControlID="ConfirmPasswordTextBox" Text="Confirm password: "></asp:Label>
    <asp:TextBox ID="ConfirmPasswordTextBox" runat="server" TextMode="Password" MaxLength="255"></asp:TextBox>
    <br /><br />

    <asp:Label ID="UserTypeLabel" runat="server" AssociatedControlID="UserTypeDropDownList" Text="User type: "></asp:Label>
    <asp:DropDownList ID="UserTypeDropDownList" runat="server">
        <asp:ListItem Text="User" Value="User" Selected="True"></asp:ListItem>
        <asp:ListItem Text="Student" Value="Student"></asp:ListItem>
        <asp:ListItem Text="Teacher" Value="Teacher"></asp:ListItem>
        <asp:ListItem Text="Admin" Value="Admin"></asp:ListItem>
    </asp:DropDownList>
    <br /><br />

    <asp:Button ID="RegisterButton" runat="server" Text="Create Account" OnClick="RegisterButton_Click" />
    <br /><br />

    <asp:Label ID="LabelMessage" runat="server"></asp:Label>
    &nbsp;&nbsp;&nbsp;
    <asp:HyperLink ID="LoginLink" runat="server" NavigateUrl="~/Lab5/LoginPage.aspx" Text="Already registered? Log in"></asp:HyperLink>
    <br /><br />
</asp:Content>
