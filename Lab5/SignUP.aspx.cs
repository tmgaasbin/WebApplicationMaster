using System;
using System.Configuration;
using System.Data.SqlClient;
using System.Web.UI;

namespace WebApplicationMaster.Lab5
{
    public partial class SignUP : Page
    {
        protected void RegisterButton_Click(object sender, EventArgs e)
        {
            string username = UsernameTextBox.Text.Trim();
            string email = EmailTextBox.Text.Trim();
            string password = PasswordTextBox.Text;
            string confirmPassword = ConfirmPasswordTextBox.Text;
            string userType = UserTypeDropDownList.SelectedValue;

            if (username == "" || email == "" || password == "" || confirmPassword == "")
            {
                LabelMessage.Text = "Please fill in all fields.";
                return;
            }

            if (password != confirmPassword)
            {
                LabelMessage.Text = "Passwords do not match.";
                return;
            }

            if (userType != "User" && userType != "Student" && userType != "Teacher" && userType != "Admin")
            {
                LabelMessage.Text = "Please select a valid user type.";
                return;
            }

            if (userType == "Admin" && !string.Equals(Session["UserType"] as string, "admin", StringComparison.OrdinalIgnoreCase))
            {
                LabelMessage.Text = "Only an admin can create an admin account.";
                return;
            }

            string connectionString = ConfigurationManager.ConnectionStrings["WebAppA25DB"].ConnectionString;
            string query = "INSERT INTO dbo.Customers (Username, Email, [Password], [Type]) VALUES (@Username, @Email, @Password, @Type)";

            using (SqlConnection connection = new SqlConnection(connectionString))
            using (SqlCommand command = new SqlCommand(query, connection))
            {
                command.Parameters.AddWithValue("@Username", username);
                command.Parameters.AddWithValue("@Email", email);
                command.Parameters.AddWithValue("@Password", password);
                command.Parameters.AddWithValue("@Type", userType);

                try
                {
                    connection.Open();
                    command.ExecuteNonQuery();
                    LabelMessage.ForeColor = System.Drawing.Color.Green;
                    LabelMessage.Text = "Registration successful. You can now log in.";
                }
                catch (SqlException ex) when (ex.Number == 2601 || ex.Number == 2627)
                {
                    LabelMessage.Text = "That username is already registered.";
                }
            }
        }
    }
}
