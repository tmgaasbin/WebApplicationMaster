<%@ Page Title="Registration" Language="C#" MasterPageFile="~/Lab5/lab5.Master" AutoEventWireup="true" CodeBehind="Register.aspx.cs" Inherits="WebApplicationMaster.Lab7.Register" %>
<asp:Content ID="TitleContent1" ContentPlaceHolderID="TitleContent" runat="server">Registration</asp:Content>
<asp:Content ID="HeadContent1" ContentPlaceHolderID="HeadContent" runat="server"></asp:Content>
<asp:Content ID="MainContent1" ContentPlaceHolderID="MainContent" runat="server">
    <h1>Registration</h1>
    <asp:ValidationSummary ID="ValidationSummary1" runat="server" ForeColor="Red" />
    <p>
        <asp:Label ID="FullNameLabel" runat="server" AssociatedControlID="FullNameTextBox" Text="Full name:"></asp:Label>
        <asp:TextBox ID="FullNameTextBox" runat="server" MaxLength="150"></asp:TextBox>
        <asp:RequiredFieldValidator ID="FullNameRequired" runat="server" ControlToValidate="FullNameTextBox" ErrorMessage="Enter your full name." ForeColor="Red" Text="*" />
    </p>
    <p>
        <asp:Label ID="UsernameLabel" runat="server" AssociatedControlID="UsernameTextBox" Text="Username:"></asp:Label>
        <asp:TextBox ID="UsernameTextBox" runat="server" MaxLength="100"></asp:TextBox>
        <asp:RequiredFieldValidator ID="UsernameRequired" runat="server" ControlToValidate="UsernameTextBox" ErrorMessage="Enter a username." ForeColor="Red" Text="*" />
    </p>
    <p>
        <asp:Label ID="EmailLabel" runat="server" AssociatedControlID="EmailTextBox" Text="Email:"></asp:Label>
        <asp:TextBox ID="EmailTextBox" runat="server" TextMode="Email" MaxLength="254"></asp:TextBox>
        <asp:RequiredFieldValidator ID="EmailRequired" runat="server" ControlToValidate="EmailTextBox" ErrorMessage="Enter an email address." ForeColor="Red" Text="*" />
        <asp:RegularExpressionValidator ID="EmailValidator" runat="server" ControlToValidate="EmailTextBox" ValidationExpression="^[^\s@]+@[^\s@]+\.[^\s@]+$" ErrorMessage="Enter a valid email address." ForeColor="Red" Text="*" />
    </p>
    <p>
        <asp:Label ID="PasswordLabel" runat="server" AssociatedControlID="PasswordTextBox" Text="Password:"></asp:Label>
        <asp:TextBox ID="PasswordTextBox" runat="server" TextMode="Password" MaxLength="255"></asp:TextBox>
        <asp:RequiredFieldValidator ID="PasswordRequired" runat="server" ControlToValidate="PasswordTextBox" ErrorMessage="Enter a password." ForeColor="Red" Text="*" />
    </p>
    <p>
        <asp:Label ID="ConfirmPasswordLabel" runat="server" AssociatedControlID="ConfirmPasswordTextBox" Text="Confirm password:"></asp:Label>
        <asp:TextBox ID="ConfirmPasswordTextBox" runat="server" TextMode="Password" MaxLength="255"></asp:TextBox>
        <asp:CompareValidator ID="PasswordCompare" runat="server" ControlToValidate="ConfirmPasswordTextBox" ControlToCompare="PasswordTextBox" ErrorMessage="Passwords must match." ForeColor="Red" Text="*" />
    </p>
    <p>
        <asp:Label ID="PhoneLabel" runat="server" AssociatedControlID="PhoneTextBox" Text="Phone (digits only):"></asp:Label>
        <asp:TextBox ID="PhoneTextBox" runat="server" TextMode="Number" MaxLength="20"></asp:TextBox>
        <asp:RequiredFieldValidator ID="PhoneRequired" runat="server" ControlToValidate="PhoneTextBox" ErrorMessage="Enter a phone number." ForeColor="Red" Text="*" />
        <asp:RegularExpressionValidator ID="PhoneValidator" runat="server" ControlToValidate="PhoneTextBox" ValidationExpression="^[0-9]{7,20}$" ErrorMessage="Phone must contain 7 to 20 digits." ForeColor="Red" Text="*" />
    </p>
    <p>
        <asp:Label ID="AgeLabel" runat="server" AssociatedControlID="AgeTextBox" Text="Age:"></asp:Label>
        <asp:TextBox ID="AgeTextBox" runat="server" TextMode="Number"></asp:TextBox>
        <asp:RequiredFieldValidator ID="AgeRequired" runat="server" ControlToValidate="AgeTextBox" ErrorMessage="Enter your age." ForeColor="Red" Text="*" />
        <asp:RangeValidator ID="AgeValidator" runat="server" ControlToValidate="AgeTextBox" Type="Integer" MinimumValue="1" MaximumValue="120" ErrorMessage="Age must be between 1 and 120." ForeColor="Red" Text="*" />
    </p>
    <p>
        <asp:Label ID="CityLabel" runat="server" AssociatedControlID="CityTextBox" Text="City:"></asp:Label>
        <asp:TextBox ID="CityTextBox" runat="server" MaxLength="100"></asp:TextBox>
        <asp:RequiredFieldValidator ID="CityRequired" runat="server" ControlToValidate="CityTextBox" ErrorMessage="Enter your city." ForeColor="Red" Text="*" />
    </p>
    <p>
        <asp:Label ID="UserTypeLabel" runat="server" AssociatedControlID="UserTypeDropDownList" Text="User type:"></asp:Label>
        <asp:DropDownList ID="UserTypeDropDownList" runat="server">
            <asp:ListItem Text="User" Value="User" Selected="True"></asp:ListItem>
            <asp:ListItem Text="Student" Value="Student"></asp:ListItem>
            <asp:ListItem Text="Teacher" Value="Teacher"></asp:ListItem>
        </asp:DropDownList>
    </p>
    <asp:Button ID="RegisterButton" runat="server" Text="Register" OnClick="RegisterButton_Click" />
    <p><asp:Label ID="MessageLabel" runat="server"></asp:Label></p>
</asp:Content>
