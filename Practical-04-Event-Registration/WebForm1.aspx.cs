using System;
using System.Collections.Generic;
using System.Web.UI;
using System.Web.UI.WebControls;
namespace practical4
{
    public partial class WebForm1 : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // Disables unobtrusive validation requiring external jQuery scripts
            ValidationSettings.UnobtrusiveValidationMode =
            UnobtrusiveValidationMode.None;
        }
        // Server-side validation for Department selection
        protected void cvDept_ServerValidate(object source,
        ServerValidateEventArgs args)
        {
            args.IsValid = (rbComputer != null && rbComputer.Checked)
            || (rbMechanical != null && rbMechanical.Checked)
            || (rbChemical != null && rbChemical.Checked);
        }
        // Server-side validation for Terms & Conditions
        protected void cvTerms_ServerValidate(object source,
        ServerValidateEventArgs args)
        {
            args.IsValid = chkTerms != null && chkTerms.Checked;
        }
        // Action when Submit button is clicked
        protected void btnSubmit_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid)
            {
                lblMessage.ForeColor = System.Drawing.Color.Red;
                lblMessage.Text = "Please correct the errors and try again.";
                return;
            }
            // Extract Department Selection
            string department = "Not Specified";
            if (rbComputer.Checked) department = rbComputer.Text;
            else if (rbMechanical.Checked) department = rbMechanical.Text;
            else if (rbChemical.Checked) department = rbChemical.Text;
            // Extract Gender Selection
            string gender = "Not Specified";
            if (rbMale.Checked) gender = rbMale.Text;
            else if (rbFemale.Checked) gender = rbFemale.Text;
            // Extract Skills Selected
            List<string> skillsList = new List<string>();
            if (chkCSharp.Checked) skillsList.Add(chkCSharp.Text);
            if (chkPython.Checked) skillsList.Add(chkPython.Text);
            if (chkAI.Checked) skillsList.Add(chkAI.Text);
            string skills = skillsList.Count > 0 ? string.Join(", ", skillsList) :
            "None";
            // Output confirmation message
            lblMessage.ForeColor = System.Drawing.Color.Green;
            lblMessage.Text = $@"<strong>Registration Successful!</strong><br />
            Name: {txtName.Text}<br />
            Email: {txtEmail.Text}<br />
            Contact: {txtContact.Text}<br />
            College: {txtCollege.Text}<br />
            Department: {department}<br />
            Event: {(string.IsNullOrEmpty(ddlEvent.SelectedValue) ? "None" : ddlEvent.SelectedValue)}<br />
            Gender: {gender}<br />
            Skills: {skills}<br />
            Address: {txtAddress.Text}";
        }
    }
}
