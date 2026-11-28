using System;
using System.Web.UI;
using System.Web.UI.WebControls;
namespace PlacementDashboard
{
    public partial class PlacementsPage : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            txtDate.Text = DateTime.Today.ToString("yyyy-MM-dd");
        }
        protected void btnSave_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid)
            return;
            dsPlacements.Insert();
            // the student who was just placed must leave the drop-down
            ddlStudent.DataBind();
        }
        protected void dsPlacements_Inserted(object sender,
        SqlDataSourceStatusEventArgs e)
        {
            if (e.Exception != null)
            {
                e.ExceptionHandled = true;
                ShowMessage("Could not save. Check the values and try again.", false);
            }
            else
            {
                txtRole.Text = "";
                txtPackage.Text = "";
                ddlCompany.SelectedIndex = 0;
                ShowMessage("Placement recorded.", true);
            }
        }
        protected void gvPlacements_RowUpdated(object sender,
        GridViewUpdatedEventArgs e)
        {
            if (e.Exception != null)
            {
                e.ExceptionHandled = true;
                e.KeepInEditMode = true;
                ShowMessage("Could not update. Package must be a number above zero.",
                false);
            }
            else
            {
                ShowMessage("Placement updated.", true);
            }
        }
        protected void gvPlacements_RowDeleted(object sender,
        GridViewDeletedEventArgs e)
        {
            if (e.Exception != null)
            {
                e.ExceptionHandled = true;
                ShowMessage( "Could not remove the placement.", false);
            }
            else
            {
                // the student is available again
                ddlStudent.DataBind();
                ShowMessage("Placement removed.", true);
            }
        }
        private void ShowMessage(string text, bool success)
        {
            lblMsg.Text = text;
            lblMsg.CssClass = success ? "msg ok" : "msg err";
        }
    }
}
