<%@ Page Title="Lab 1 - Registration Form" Language="C#" MasterPageFile="~/Lab5/lab5.Master" AutoEventWireup="true" %>
<asp:Content ID="TitleContent1" ContentPlaceHolderID="TitleContent" runat="server">Lab 1 - Registration Form</asp:Content>
<asp:Content ID="HeadContent1" ContentPlaceHolderID="HeadContent" runat="server"></asp:Content>
<asp:Content ID="MainContent1" ContentPlaceHolderID="MainContent" runat="server">
    <h1>Registration Form</h1>
    <div>
        <p><label for="fullName">Full name:</label><br><input type="text" id="fullName" name="fullName" required></p>
        <p><label for="email">Email:</label><br><input type="email" id="email" name="email" required></p>
        <p><label for="password">Password:</label><br><input type="password" id="password" name="password" required></p>
        <p><label for="age">Age:</label><br><input type="number" id="age" name="age" min="1" max="120"></p>
        <p><label for="birthDate">Date of birth:</label><br><input type="date" id="birthDate" name="birthDate"></p>
        <p>Gender:<br>
            <label><input type="radio" name="gender" value="female"> Female</label>
            <label><input type="radio" name="gender" value="male"> Male</label>
            <label><input type="radio" name="gender" value="other"> Other</label>
        </p>
        <p><label><input type="checkbox" name="newsletter"> Subscribe to updates</label></p>
        <p><label for="course">Course:</label><br>
            <select id="course" name="course">
                <option value="">Choose a course</option>
                <option>Web Development</option>
                <option>Database Management</option>
                <option>Software Development</option>
            </select>
        </p>
        <p><label for="address">Address:</label><br><textarea id="address" name="address" rows="4"></textarea></p>
        <button type="submit">Register</button>
        <button type="reset">Clear</button>
    </div>
</asp:Content>
