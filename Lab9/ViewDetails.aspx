<%@ Page Title="View Details" Language="C#" MasterPageFile="~/Lab5/lab5.Master" AutoEventWireup="true" CodeBehind="ViewDetails.aspx.cs" Inherits="WebApplicationMaster.Lab9.ViewDetails" %>
<asp:Content ID="TitleContent1" ContentPlaceHolderID="TitleContent" runat="server">GridView and DetailsView</asp:Content>
<asp:Content ID="HeadContent1" ContentPlaceHolderID="HeadContent" runat="server"></asp:Content>
<asp:Content ID="MainContent1" ContentPlaceHolderID="MainContent" runat="server">
    <h1>Registration Records</h1>
    <asp:Button ID="FetchButton" runat="server" Text="View / Fetch Records" OnClick="FetchButton_Click" />
    <p><asp:Label ID="MessageLabel" runat="server"></asp:Label></p>
    <asp:GridView ID="ProfilesGridView" runat="server" AutoGenerateColumns="False" DataKeyNames="UserId" AutoGenerateSelectButton="True" OnSelectedIndexChanged="ProfilesGridView_SelectedIndexChanged" EmptyDataText="No registration records found." CellPadding="6">
        <Columns>
            <asp:BoundField DataField="UserId" HeaderText="ID" />
            <asp:BoundField DataField="FullName" HeaderText="Name" />
            <asp:BoundField DataField="Username" HeaderText="Username" />
            <asp:BoundField DataField="Email" HeaderText="Email" />
            <asp:BoundField DataField="Role" HeaderText="Role" />
        </Columns>
    </asp:GridView>
    <h2>Full Record</h2>
    <asp:DetailsView ID="ProfileDetailsView" runat="server" AutoGenerateRows="True" EmptyDataText="Select a record to see its details." CellPadding="6"></asp:DetailsView>
</asp:Content>
