<%@ Page Title="Update and Delete" Language="C#" MasterPageFile="~/Lab5/lab5.Master" AutoEventWireup="true" CodeBehind="Update_Delete.aspx.cs" Inherits="WebApplicationMaster.Lab8.Update_Delete" %>
<asp:Content ID="TitleContent1" ContentPlaceHolderID="TitleContent" runat="server">Update and Delete</asp:Content>
<asp:Content ID="HeadContent1" ContentPlaceHolderID="HeadContent" runat="server"></asp:Content>
<asp:Content ID="MainContent1" ContentPlaceHolderID="MainContent" runat="server">
    <h1>Update and Delete Users</h1>
    <asp:GridView ID="UsersGridView" runat="server" AutoGenerateColumns="False" DataKeyNames="UserId" AutoGenerateSelectButton="True" OnSelectedIndexChanged="UsersGridView_SelectedIndexChanged" EmptyDataText="No users found." CellPadding="6">
        <Columns>
            <asp:BoundField DataField="UserId" HeaderText="ID" />
            <asp:BoundField DataField="Username" HeaderText="Username" />
            <asp:BoundField DataField="FullName" HeaderText="Name" />
            <asp:BoundField DataField="Email" HeaderText="Email" />
            <asp:BoundField DataField="Phone" HeaderText="Phone" />
            <asp:BoundField DataField="City" HeaderText="City" />
            <asp:BoundField DataField="Type" HeaderText="Role" />
        </Columns>
    </asp:GridView>
    <h2>Edit selected user</h2>
    <p><asp:Label ID="UsernameLabel" runat="server" Text="Username:"></asp:Label></p>
    <p><asp:Label ID="FullNameLabel" runat="server" AssociatedControlID="FullNameTextBox" Text="Name:"></asp:Label> <asp:TextBox ID="FullNameTextBox" runat="server" MaxLength="150"></asp:TextBox></p>
    <p><asp:Label ID="EmailLabel" runat="server" AssociatedControlID="EmailTextBox" Text="Email:"></asp:Label> <asp:TextBox ID="EmailTextBox" runat="server" TextMode="Email" MaxLength="254"></asp:TextBox></p>
    <p><asp:Label ID="PhoneLabel" runat="server" AssociatedControlID="PhoneTextBox" Text="Phone:"></asp:Label> <asp:TextBox ID="PhoneTextBox" runat="server" MaxLength="20"></asp:TextBox></p>
    <p><asp:Label ID="AgeLabel" runat="server" AssociatedControlID="AgeTextBox" Text="Age:"></asp:Label> <asp:TextBox ID="AgeTextBox" runat="server" TextMode="Number"></asp:TextBox></p>
    <p><asp:Label ID="CityLabel" runat="server" AssociatedControlID="CityTextBox" Text="City:"></asp:Label> <asp:TextBox ID="CityTextBox" runat="server" MaxLength="100"></asp:TextBox></p>
    <p><asp:Label ID="UserTypeLabel" runat="server" AssociatedControlID="UserTypeDropDownList" Text="Role:"></asp:Label>
        <asp:DropDownList ID="UserTypeDropDownList" runat="server">
            <asp:ListItem Text="User" Value="User"></asp:ListItem>
            <asp:ListItem Text="Student" Value="Student"></asp:ListItem>
            <asp:ListItem Text="Teacher" Value="Teacher"></asp:ListItem>
            <asp:ListItem Text="Admin" Value="Admin"></asp:ListItem>
        </asp:DropDownList>
    </p>
    <asp:Button ID="UpdateButton" runat="server" Text="Update" OnClick="UpdateButton_Click" />
    <asp:Button ID="DeleteButton" runat="server" Text="Delete" OnClick="DeleteButton_Click" OnClientClick="return confirm('Delete this user?');" />
    <p><asp:Label ID="MessageLabel" runat="server"></asp:Label></p>
</asp:Content>
