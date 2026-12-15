using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace WebApplicationMaster.Lab8
{
    public partial class Update_Delete : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!string.Equals(Session["UserType"] as string, "admin", StringComparison.OrdinalIgnoreCase))
            {
                Response.Redirect("~/Lab5/LoginPage.aspx", false);
                Context.ApplicationInstance.CompleteRequest();
                return;
            }

            if (!IsPostBack)
            {
                BindUsers();
            }
        }

        protected void UsersGridView_SelectedIndexChanged(object sender, EventArgs e)
        {
            int userId = Convert.ToInt32(UsersGridView.SelectedDataKey.Value);
            string query = "SELECT Username, FullName, Email, Phone, Age, City, [Type] FROM dbo.Users WHERE UserId = @UserId";

            using (SqlConnection connection = new SqlConnection(ConfigurationManager.ConnectionStrings["WebAppA25DB"].ConnectionString))
            using (SqlCommand command = new SqlCommand(query, connection))
            {
                command.Parameters.AddWithValue("@UserId", userId);
                connection.Open();
                using (SqlDataReader reader = command.ExecuteReader())
                {
                    if (reader.Read())
                    {
                        ViewState["UserId"] = userId;
                        UsernameLabel.Text = "Username: " + reader["Username"].ToString();
                        FullNameTextBox.Text = reader["FullName"] == DBNull.Value ? "" : reader["FullName"].ToString();
                        EmailTextBox.Text = reader["Email"] == DBNull.Value ? "" : reader["Email"].ToString();
                        PhoneTextBox.Text = reader["Phone"] == DBNull.Value ? "" : reader["Phone"].ToString();
                        AgeTextBox.Text = reader["Age"] == DBNull.Value ? "" : reader["Age"].ToString();
                        CityTextBox.Text = reader["City"] == DBNull.Value ? "" : reader["City"].ToString();
                        string userType = reader["Type"].ToString();
                        if (UserTypeDropDownList.Items.FindByValue(userType) == null)
                        {
                            UserTypeDropDownList.Items.Add(new ListItem(userType, userType));
                        }
                        UserTypeDropDownList.SelectedValue = userType;
                        MessageLabel.Text = "Selected user loaded.";
                    }
                }
            }
        }

        protected void UpdateButton_Click(object sender, EventArgs e)
        {
            if (ViewState["UserId"] == null)
            {
                MessageLabel.Text = "Select a user first.";
                return;
            }

            int age;
            if (FullNameTextBox.Text.Trim() == "" || EmailTextBox.Text.Trim() == "" || PhoneTextBox.Text.Trim() == "" || CityTextBox.Text.Trim() == "" || !int.TryParse(AgeTextBox.Text, out age) || age < 1 || age > 120)
            {
                MessageLabel.Text = "Fill in all fields and enter an age from 1 to 120.";
                return;
            }

            string query = "UPDATE dbo.Users SET FullName=@FullName, Email=@Email, Phone=@Phone, Age=@Age, City=@City, [Type]=@Type WHERE UserId=@UserId";
            using (SqlConnection connection = new SqlConnection(ConfigurationManager.ConnectionStrings["WebAppA25DB"].ConnectionString))
            {
                connection.Open();
                using (SqlTransaction transaction = connection.BeginTransaction())
                {
                    using (SqlCommand command = new SqlCommand(query, connection, transaction))
                    {
                        command.Parameters.AddWithValue("@FullName", FullNameTextBox.Text.Trim());
                        command.Parameters.AddWithValue("@Email", EmailTextBox.Text.Trim());
                        command.Parameters.AddWithValue("@Phone", PhoneTextBox.Text.Trim());
                        command.Parameters.AddWithValue("@Age", age);
                        command.Parameters.AddWithValue("@City", CityTextBox.Text.Trim());
                        command.Parameters.AddWithValue("@Type", UserTypeDropDownList.SelectedValue);
                        command.Parameters.AddWithValue("@UserId", ViewState["UserId"]);
                        command.ExecuteNonQuery();
                    }

                    const string profileQuery = "UPDATE dbo.UserProfiles SET FullName=@FullName, Email=@Email, Phone=@Phone, Age=@Age, City=@City, [Role]=@Type WHERE UserId=@UserId";
                    using (SqlCommand command = new SqlCommand(profileQuery, connection, transaction))
                    {
                        command.Parameters.AddWithValue("@FullName", FullNameTextBox.Text.Trim());
                        command.Parameters.AddWithValue("@Email", EmailTextBox.Text.Trim());
                        command.Parameters.AddWithValue("@Phone", PhoneTextBox.Text.Trim());
                        command.Parameters.AddWithValue("@Age", age);
                        command.Parameters.AddWithValue("@City", CityTextBox.Text.Trim());
                        command.Parameters.AddWithValue("@Type", UserTypeDropDownList.SelectedValue);
                        command.Parameters.AddWithValue("@UserId", ViewState["UserId"]);
                        command.ExecuteNonQuery();
                    }

                    transaction.Commit();
                }
            }

            BindUsers();
            MessageLabel.Text = "User updated.";
        }

        protected void DeleteButton_Click(object sender, EventArgs e)
        {
            if (ViewState["UserId"] == null)
            {
                MessageLabel.Text = "Select a user first.";
                return;
            }

            string query = "DELETE FROM dbo.Users WHERE UserId=@UserId";
            using (SqlConnection connection = new SqlConnection(ConfigurationManager.ConnectionStrings["WebAppA25DB"].ConnectionString))
            using (SqlCommand command = new SqlCommand(query, connection))
            {
                command.Parameters.AddWithValue("@UserId", ViewState["UserId"]);
                connection.Open();
                command.ExecuteNonQuery();
            }

            ViewState["UserId"] = null;
            ClearFields();
            BindUsers();
            MessageLabel.Text = "User deleted.";
        }

        private void BindUsers()
        {
            string query = "SELECT UserId, Username, FullName, Email, Phone, City, [Type] FROM dbo.Users ORDER BY Username";
            using (SqlConnection connection = new SqlConnection(ConfigurationManager.ConnectionStrings["WebAppA25DB"].ConnectionString))
            using (SqlDataAdapter adapter = new SqlDataAdapter(query, connection))
            {
                DataTable users = new DataTable();
                adapter.Fill(users);
                UsersGridView.DataSource = users;
                UsersGridView.DataBind();
            }
        }

        private void ClearFields()
        {
            UsernameLabel.Text = "Username:";
            FullNameTextBox.Text = "";
            EmailTextBox.Text = "";
            PhoneTextBox.Text = "";
            AgeTextBox.Text = "";
            CityTextBox.Text = "";
        }
    }
}
