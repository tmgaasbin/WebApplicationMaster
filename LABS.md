# Web Application Labs

Open `Labs.aspx` or use the Labs menu in the shared master page to open the lab pages. Lab 3 is not included because its assignment instructions were not provided.

## Lab 1 - HTML5 Registration Form

`Lab1/Registration.aspx` uses the shared Lab 5 master page and contains labels, text and email inputs, a password input, number and date inputs, radio buttons, a checkbox, a dropdown, a text area, and submit/reset buttons. Browser validation checks required fields and basic input formats. It does not save to the database.

## Lab 2 - CSS

`Lab2/Registration.aspx` uses the shared Lab 5 master page and demonstrates inline styles on the Register button, internal styles in the page head, and external styles from `Lab2/Registration.css`.

## Lab 4 - Server Control Form Validation

`Lab4/Validation.aspx` uses the shared Lab 5 master page and ASP.NET RequiredFieldValidator, CompareValidator, RangeValidator, RegularExpressionValidator, CustomValidator, and ValidationSummary controls.

## Lab 5 - Master Page

The existing `Lab5/lab5.Master` provides the shared header, menu, content area, and footer. All implemented ASP.NET lab pages use this master page, and the Labs menu links to each available lab.

## Lab 6 - Form Authentication

`Lab5/LoginPage.aspx` checks the account with ADO.NET. Regular signed-in accounts go to `Lab6/Members.aspx`; administrators go to `Lab5/Admin.aspx`. Both pages check the session and account type before displaying their content. Run `Database/SetupLabs.sql` once to create the Users and UserProfiles tables and copy existing Customers accounts into Users.

## Lab 7 - Registration

`Lab7/Register.aspx` collects a name, username, email, password and confirmation, phone, age, city, and user type. ASP.NET validators check required fields, password matching, email format, age range, and phone format. The page uses parameterized ADO.NET commands and saves the account and profile in a transaction.

## Lab 8 - Update and Delete

`Lab8/Update_Delete.aspx` shows registered accounts in a GridView. An administrator can select a record, edit its details, update it, or delete it after a confirmation prompt. The page reports the result of each action.

## Lab 9 - GridView and DetailsView

`Lab9/ViewDetails.aspx` fetches registration profiles on request, displays them in a GridView, and shows all profile fields in a DetailsView when a row is selected. Lab 7 registration creates the profile records.

## Database

Run `Database/SetupLabs.sql` in SQL Server Management Studio against `WebAppA25DB` before using Labs 6-9. The Web.config connection string is set to `localhost\SQLEXPRESS` for this development computer; change it to your SQL Server instance if needed.
