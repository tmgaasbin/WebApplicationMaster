<%@ Page Title="Lab 4 - Form Validation" Language="C#" MasterPageFile="~/Lab5/lab5.Master" AutoEventWireup="true" CodeBehind="Validation.aspx.cs" Inherits="WebApplicationMaster.Lab4.Validation" %>
<asp:Content ID="TitleContent1" ContentPlaceHolderID="TitleContent" runat="server">Lab 4 - Form Validation</asp:Content>
<asp:Content ID="HeadContent1" ContentPlaceHolderID="HeadContent" runat="server"></asp:Content>
<asp:Content ID="MainContent1" ContentPlaceHolderID="MainContent" runat="server">
    <h1>Form Validation</h1>
    <asp:ValidationSummary ID="ValidationSummary1" runat="server" ForeColor="Red" HeaderText="Please correct these fields:" />
    <p>
        <asp:Label ID="NameLabel" runat="server" AssociatedControlID="NameTextBox" Text="Name:"></asp:Label>
        <asp:TextBox ID="NameTextBox" runat="server"></asp:TextBox>
        <asp:RequiredFieldValidator ID="NameRequired" runat="server" ControlToValidate="NameTextBox" ErrorMessage="Name is required." ForeColor="Red" Text="*" />
    </p>
    <p>
        <asp:Label ID="EmailLabel" runat="server" AssociatedControlID="EmailTextBox" Text="Email:"></asp:Label>
        <asp:TextBox ID="EmailTextBox" runat="server"></asp:TextBox>
        <asp:RegularExpressionValidator ID="EmailValidator" runat="server" ControlToValidate="EmailTextBox" ValidationExpression="^[^\s@]+@[^\s@]+\.[^\s@]+$" ErrorMessage="Enter a valid email address." ForeColor="Red" Text="*" />
    </p>
    <p>
        <asp:Label ID="AgeLabel" runat="server" AssociatedControlID="AgeTextBox" Text="Age (18-100):"></asp:Label>
        <asp:TextBox ID="AgeTextBox" runat="server"></asp:TextBox>
        <asp:RangeValidator ID="AgeValidator" runat="server" ControlToValidate="AgeTextBox" Type="Integer" MinimumValue="18" MaximumValue="100" ErrorMessage="Age must be between 18 and 100." ForeColor="Red" Text="*" />
    </p>
    <p>
        <asp:Label ID="PasswordLabel" runat="server" AssociatedControlID="PasswordTextBox" Text="Password:"></asp:Label>
        <asp:TextBox ID="PasswordTextBox" runat="server" TextMode="Password"></asp:TextBox>
    </p>
    <p>
        <asp:Label ID="ConfirmPasswordLabel" runat="server" AssociatedControlID="ConfirmPasswordTextBox" Text="Confirm password:"></asp:Label>
        <asp:TextBox ID="ConfirmPasswordTextBox" runat="server" TextMode="Password"></asp:TextBox>
        <asp:CompareValidator ID="PasswordValidator" runat="server" ControlToValidate="ConfirmPasswordTextBox" ControlToCompare="PasswordTextBox" ErrorMessage="Passwords must match." ForeColor="Red" Text="*" />
        <asp:CustomValidator ID="PasswordLengthValidator" runat="server" ControlToValidate="PasswordTextBox" OnServerValidate="PasswordLengthValidator_ServerValidate" ErrorMessage="Password must contain at least 6 characters." ForeColor="Red" Text="*" />
    </p>
    <asp:Button ID="SubmitButton" runat="server" Text="Submit" OnClick="SubmitButton_Click" />
    <p><asp:Label ID="MessageLabel" runat="server"></asp:Label></p>
</asp:Content>
