using System;
using System.Web.UI;
using System.Web.UI.WebControls;
namespace PlacementDashboard
{
    public partial class CompaniesPage : Page
    {
        protected void btnAdd_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid)
            return;
            dsCompanies.Insert();
        }
        protected void dsCompanies_Inserted(object sender,
        SqlDataSourceStatusEventArgs e)
        {
            if (e.Exception != null)
            {
                e.ExceptionHandled = true;
                ShowMessage( "Could not add the company. The name may already exist.",
                false);
            }
            else
            {
                txtCompany.Text = "";
                txtSector.Text = "";
                txtLocation.Text = "";
                ShowMessage("Company added.", true);
            }
        }
        protected void gvCompanies_RowUpdated(object sender, GridViewUpdatedEventArgs
        e)
        {
            if (e.Exception != null)
            {
                e.ExceptionHandled = true;
                e.KeepInEditMode = true;
                ShowMessage("Could not update. The name is required and must be unique.", false);
            }
            else
            {
                ShowMessage("Company updated.", true);
            }
        }
        protected void gvCompanies_RowDeleted(object sender, GridViewDeletedEventArgs
        e)
        {
            if (e.Exception != null)
            {
                e.ExceptionHandled = true;
                ShowMessage( "This company has placements, so it cannot be deleted.",
                false);
            }
            else
            {
                ShowMessage("Company deleted.", true);
            }
        }
        private void ShowMessage(string text, bool success)
        {
            lblMsg.Text = text;
            lblMsg.CssClass = success ? "msg ok" : "msg err";
        }
    }
}
