using System;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace WebApplicationMaster.Lab4
{
    public partial class Validation : Page
    {
        protected void PasswordLengthValidator_ServerValidate(object source, ServerValidateEventArgs args)
        {
            args.IsValid = args.Value.Length >= 6;
        }

        protected void SubmitButton_Click(object sender, EventArgs e)
        {
            if (Page.IsValid)
            {
                MessageLabel.Text = "All fields are valid.";
            }
        }
    }
}
