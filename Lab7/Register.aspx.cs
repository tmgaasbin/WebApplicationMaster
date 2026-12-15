using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;

namespace WebApplicationMaster.Lab7
{
    public partial class Register : Page
    {
        protected void RegisterButton_Click(object sender, EventArgs e)
        {
            Page.Validate();
            if (!Page.IsValid)
            {
                return;
            }

            int age;
            if (!int.TryParse(AgeTextBox.Text, out age) || age < 1 || age > 120)
            {
                MessageLabel.Text = "Enter an age from 1 to 120.";
                return;
            }

            string userType = UserTypeDropDownList.SelectedValue;
            if (userType != "User" && userType != "Student" && userType != "Teacher")
            {
                MessageLabel.Text = "Choose a valid user type.";
                return;
            }

            string connectionString = ConfigurationManager.ConnectionStrings["WebAppA25DB"].ConnectionString;
            string query = "INSERT INTO dbo.Users (Username, [Password], Email, [Type], FullName, Phone, Age, City) VALUES (@Username, @Password, @Email, @Type, @FullName, @Phone, @Age, @City); SELECT CAST(SCOPE_IDENTITY() AS int);";

            using (SqlConnection connection = new SqlConnection(connectionString))
            {
                connection.Open();
                SqlTransaction transaction = connection.BeginTransaction();

                try
                {
                    int userId;
                    using (SqlCommand command = new SqlCommand(query, connection, transaction))
                    {
                        command.Parameters.Add("@Username", SqlDbType.NVarChar, 100).Value = UsernameTextBox.Text.Trim();
                        command.Parameters.Add("@Password", SqlDbType.NVarChar, 255).Value = PasswordTextBox.Text;
                        command.Parameters.Add("@Email", SqlDbType.NVarChar, 254).Value = EmailTextBox.Text.Trim();
                        command.Parameters.Add("@Type", SqlDbType.NVarChar, 50).Value = userType;
                        command.Parameters.Add("@FullName", SqlDbType.NVarChar, 150).Value = FullNameTextBox.Text.Trim();
                        command.Parameters.Add("@Phone", SqlDbType.NVarChar, 20).Value = PhoneTextBox.Text.Trim();
                        command.Parameters.Add("@Age", SqlDbType.Int).Value = age;
                        command.Parameters.Add("@City", SqlDbType.NVarChar, 100).Value = CityTextBox.Text.Trim();
                        userId = (int)command.ExecuteScalar();
                    }

                    string profileQuery = "INSERT INTO dbo.UserProfiles (UserId, FullName, Email, Phone, Age, City, [Role]) VALUES (@UserId, @FullName, @Email, @Phone, @Age, @City, @Role)";
                    using (SqlCommand command = new SqlCommand(profileQuery, connection, transaction))
                    {
                        command.Parameters.Add("@UserId", SqlDbType.Int).Value = userId;
                        command.Parameters.Add("@FullName", SqlDbType.NVarChar, 150).Value = FullNameTextBox.Text.Trim();
                        command.Parameters.Add("@Email", SqlDbType.NVarChar, 254).Value = EmailTextBox.Text.Trim();
                        command.Parameters.Add("@Phone", SqlDbType.NVarChar, 20).Value = PhoneTextBox.Text.Trim();
                        command.Parameters.Add("@Age", SqlDbType.Int).Value = age;
                        command.Parameters.Add("@City", SqlDbType.NVarChar, 100).Value = CityTextBox.Text.Trim();
                        command.Parameters.Add("@Role", SqlDbType.NVarChar, 50).Value = userType;
                        command.ExecuteNonQuery();
                    }

                    transaction.Commit();
                    MessageLabel.ForeColor = System.Drawing.Color.Green;
                    MessageLabel.Text = "Registration complete.";
                }
                catch (SqlException ex)
                {
                    transaction.Rollback();
                    if (ex.Number == 2601 || ex.Number == 2627)
                    {
                        MessageLabel.Text = "That username is already registered.";
                    }
                    else
                    {
                        MessageLabel.Text = "Registration failed: " + ex.Message;
                    }
                }
            }
        }
    }
}
