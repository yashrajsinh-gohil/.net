using System;
using System.Web.UI;
using System.Web.UI.WebControls;
namespace PlacementDashboard
{
    public partial class StudentsPage : Page
    {
        protected void btnSearch_Click(object sender, EventArgs e)
        {
            gvStudents.PageIndex = 0;
        }
        protected void btnClear_Click(object sender, EventArgs e)
        {
            txtSearch.Text = "";
            ddlDept.SelectedIndex = 0;
            gvStudents.PageIndex = 0;
        }
        protected void gvStudents_RowDeleted(object sender, GridViewDeletedEventArgs
        e)
        {
            if (e.Exception != null)
            {
                e.ExceptionHandled = true;
                ShowMessage("Could not delete the student.", false);
            }
            else
            {
                ShowMessage("Student deleted.", true);
            }
        }
        private void ShowMessage(string text, bool success)
        {
            lblMsg.Text = text;
            lblMsg.CssClass = success ? "msg ok" : "msg err";
        }
    }
}
