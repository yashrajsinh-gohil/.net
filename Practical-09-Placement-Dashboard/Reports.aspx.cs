using System;
using System.Web.UI;
namespace PlacementDashboard
{
    public partial class ReportsPage : Page
    {
        protected void btnOpen_Click(object sender, EventArgs e)
        {
            // PlacementReport.aspx loads the .rpt file and streams it to the browser
            string url = "PlacementReport.aspx?dept=" +
            Server.UrlEncode(ddlDept.SelectedValue)
            + "&format=" + ddlFormat.SelectedValue;
            Response.Redirect(url);
        }
    }
}
