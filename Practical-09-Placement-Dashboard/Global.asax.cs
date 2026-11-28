using System;
using PlacementDashboard.Data;
namespace PlacementDashboard
{
    public class Global : System.Web.HttpApplication
    {
        protected void Application_Start(object sender, EventArgs e)
        {
            // Creates placement.db (tables + sample data) on first run
            DbSetup.Initialize();
        }
    }
}
