using System;
using System.Configuration;
using System.Data;
using System.Data.SQLite;
using System.IO;
using System.Threading;
using System.Web.UI;
using CrystalDecisions.CrystalReports.Engine;
using CrystalDecisions.Shared;
namespace PlacementDashboard
{
    public partial class PlacementReportPage : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            string rptPath = Server.MapPath("~/Reports/PlacementReport.rpt");
            if (!File.Exists(rptPath))
            {
                lblMsg.Text = "Reports/PlacementReport.rpt was not found. " +
                "Design the report first (see README).";
                return;
            }
            string dept = Request.QueryString["dept"] ?? "";
            string format = (Request.QueryString["format"] ?? "pdf").ToLower();
            ReportDocument rpt = new ReportDocument();
            try
            {
                rpt.Load(rptPath);
                rpt.SetDataSource(GetReportData(dept));
                ExportFormatType type = ExportFormatType.PortableDocFormat;
                if (format == "excel") type = ExportFormatType.ExcelWorkbook ;
                if (format == "word") type = ExportFormatType.WordForWindows;
                // PDF opens in the browser, Excel and Word are downloaded
                rpt.ExportToHttpResponse(type, Response, format != "pdf",
                "PlacementReport");
            }
            catch (ThreadAbortException)
            {
                throw; // raised by Response.End inside ExportToHttpResponse
            }
            catch (Exception ex)
            {
                lblMsg.Text = "Could not create the report: " + ex.Message;
            }
            finally
            {
                rpt.Close();
                rpt.Dispose();
            }
        }
        // Push model: the data is read with ADO.NET and handed to the report
        private DataSet GetReportData(string dept)
        {
            DataTable dt = new DataTable("PlacementReport");
            dt.Columns.Add("EnrollmentNo", typeof(string));
            dt.Columns.Add("StudentName", typeof(string));
            dt.Columns.Add("Department", typeof(string));
            dt.Columns.Add("Cgpa", typeof(double));
            dt.Columns.Add("CompanyName", typeof(string));
            dt.Columns.Add("Role", typeof(string));
            dt.Columns.Add("PackageLpa", typeof(double));
            dt.Columns.Add("PlacementDate", typeof(string));
            string sql =
            @"SELECT s.EnrollmentNo, s.FullName, s.Department, s.Cgpa,
            c.CompanyName, p.Role, p.PackageLpa, p.PlacementDate
            FROM Placements p
            JOIN Students s ON s.StudentId = p.StudentId
            JOIN Companies c ON c.CompanyId = p.CompanyId
            WHERE (@dept = '' OR s.Department = @dept)
            ORDER BY s.Department, s.FullName";
            string cs =
            ConfigurationManager.ConnectionStrings["PlacementDb"].ConnectionString;
            using (SQLiteConnection con = new SQLiteConnection(cs))
            using (SQLiteCommand cmd = new SQLiteCommand(sql, con))
            {
                cmd.Parameters.AddWithValue("@dept", dept);
                con.Open();
                using (SQLiteDataReader r = cmd.ExecuteReader())
                {
                    while (r.Read())
                    {
                        dt.Rows.Add(r.GetString(0), r.GetString(1), r.GetString(2),
                        r.GetDouble(3), r.GetString(4), r.GetString(5),
                        r.GetDouble(6), r.GetString(7));
                    }
                }
            }
            DataSet ds = new DataSet("PlacementDataSet");
            ds.Tables.Add(dt);
            return ds;
        }
    }
}
