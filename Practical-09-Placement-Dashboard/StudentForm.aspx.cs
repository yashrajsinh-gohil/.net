using System;
using System.Web.UI;
using System.Web.UI.WebControls;
namespace PlacementDashboard
{
    public partial class StudentFormPage : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (! IsPostBack)
            {
                // ?id=5 opens the form in Edit mode, no id opens it in Insert mode
                bool isEdit = Request.QueryString["id"] != null;
                dvStudent.ChangeMode(isEdit ? DetailsViewMode.Edit :
                DetailsViewMode.Insert);
                litTitle.Text = isEdit ? "Edit Student" : "Add Student";
            }
        }
        protected void dvStudent_ModeChanging(object sender, DetailsViewModeEventArgs
        e)
        {
            // Cancel button - > back to the list
            if (e.CancelingEdit)
            Response.Redirect("Students.aspx");
        }
        protected void dvStudent_ItemInserted(object sender,
        DetailsViewInsertedEventArgs e)
        {
            if (e.Exception != null)
            {
                e.ExceptionHandled = true;
                e.KeepInInsertMode = true;
                ShowError();
            }
            else
            {
                Response.Redirect("Students.aspx");
            }
        }
        protected void dvStudent_ItemUpdated(object sender,
        DetailsViewUpdatedEventArgs e)
        {
            if (e.Exception != null)
            {
                e.ExceptionHandled = true;
                e.KeepInEditMode = true;
                ShowError();
            }
            else
            {
                Response.Redirect("Students.aspx");
            }
        }
        private void ShowError()
        {
            lblMsg.Text = "Could not save. The enrollment number must be unique " +
            "and the CGPA must be between 0 and 10.";
            lblMsg.CssClass = "msg err";
        }
    }
}
