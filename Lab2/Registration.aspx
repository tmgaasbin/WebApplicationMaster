<%@ Page Title="Lab 2 - CSS Registration Form" Language="C#" MasterPageFile="~/Lab5/lab5.Master" AutoEventWireup="true" %>
<asp:Content ID="TitleContent1" ContentPlaceHolderID="TitleContent" runat="server">Lab 2 - CSS Registration Form</asp:Content>
<asp:Content ID="HeadContent1" ContentPlaceHolderID="HeadContent" runat="server">
    <link rel="stylesheet" href="Registration.css">
    <style>
        h1 {
            color: #173d65;
            text-align: center;
        }

        .form-card {
            background-color: white;
            margin: 30px auto;
            max-width: 520px;
            padding: 24px;
        }
    </style>
</asp:Content>
<asp:Content ID="MainContent1" ContentPlaceHolderID="MainContent" runat="server">
    <main class="form-card">
        <h1>Registration Form</h1>
        <div>
            <label for="fullName">Full name:</label>
            <input type="text" id="fullName" name="fullName" required>

            <label for="email">Email:</label>
            <input type="email" id="email" name="email" required>

            <label for="course">Course:</label>
            <select id="course" name="course">
                <option>Web Development</option>
                <option>Database Management</option>
                <option>Software Development</option>
            </select>

            <label class="choice"><input type="checkbox" name="newsletter"> Subscribe to updates</label>
            <button type="submit" style="background-color: #2563a6;">Register</button>
        </div>
    </main>
</asp:Content>
