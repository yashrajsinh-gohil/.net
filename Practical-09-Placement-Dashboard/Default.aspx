<%@ Page Title="Dashboard" Language="C#" MasterPageFile="~/Site.Master"
AutoEventWireup="true" CodeBehind="Default.aspx.cs"
Inherits="PlacementDashboard._Default" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
 <h1 class="page-title">Placement Dashboard</h1>
 <p class="page-sub">Live summary of students, companies and placements.</p>
 <%-- ============ Summary cards (FormView) ============ --%>
 <asp:SqlDataSource ID="dsStats" runat="server"
 ConnectionString="<%$ ConnectionStrings:PlacementDb %>"
 ProviderName="<%$ ConnectionStrings:PlacementDb.ProviderName %>"
 SelectCommand="SELECT
 (SELECT COUNT(*) FROM Students) AS TotalStudents,
 (SELECT COUNT(*) FROM Placements) AS PlacedStudents,
 (SELECT COUNT(*) FROM Students) - (SELECT COUNT(*) FROM Placements) AS
UnplacedStudents,
 (SELECT COUNT(*) FROM Companies) AS TotalCompanies,
 CASE WHEN (SELECT COUNT( *) FROM Students) = 0 THEN 0
 ELSE CAST(ROUND(100.0 * (SELECT COUNT(*) FROM Placements)
 / (SELECT COUNT(*) FROM Students)) AS INTEGER) END AS
PlacementPercent,
 IFNULL((SELECT MAX(PackageLpa) FROM Placements), 0) AS HighestPackage,
 IFNULL((SELECT ROUND(AVG(PackageLpa), 2) FROM Placements), 0) AS
AveragePackage">
 </asp:SqlDataSource>
 <asp:FormView ID="fvStats" runat="server" DataSourceID="dsStats"
RenderOuterTable="false">
 <ItemTemplate>
 <div class="cards">
 <a class="card" href="Students.aspx">
 <span class="card-label">Total Students</span>
 <span class="card-value"><%#: Eval("TotalStudents") %></span>
 </a>
 <a class="card green" href="Placements.aspx">
 <span class="card-label">Placed</span>
 <span class="card-value"><%#: Eval("PlacedStudents") %></span>
 </a>
 <a class="card orange" href="Students.aspx">
 <span class="card-label">Not Placed</span>
 <span class="card-value"><%#: Eval("UnplacedStudents") %></span>
 </a>
 <a class="card purple" href="Companies.aspx">
 <span class="card-label">Companies</span>
 <span class="card-value"><%#: Eval("TotalCompanies") %></span>
 </a>
 <div class="card teal">
 <span class="card-label">Placement %</span>
 <span class="card-value"><%#: Eval("PlacementPercent") %>%</span>
 </div>
 <div class="card green">
 <span class="card-label">Highest Package</span>
 <span class="card-value"><%#: Eval("HighestPackage", "{0:N2}") %>
LPA</span>
 </div>
 <div class="card">
 <span class="card-label">Average Package</span>
 <span class="card-value"><%#: Eval("AveragePackage", "{0:N2}") %>
LPA</span>
 </div>
 </div>
 </ItemTemplate>
 </asp:FormView>
 <div class="two-col">
 <%-- ============ Department-wise progress (Repeater) ============ --%>
 <div class="panel">
 <h2>Department-wise Placement</h2>
 <asp:SqlDataSource ID="dsDept" runat="server"
 ConnectionString="<%$ ConnectionStrings:PlacementDb %>"
 ProviderName="<%$ ConnectionStrings:PlacementDb.ProviderName %>"
 SelectCommand="SELECT s.Department,
 COUNT(*) AS TotalStudents,
 COUNT(p.PlacementId) AS PlacedStudents,
 CAST(ROUND(100.0 * COUNT(p.PlacementId) / COUNT(*)) AS INTEGER)
AS PlacedPercent
 FROM Students s
 LEFT JOIN Placements p ON p.StudentId = s.StudentId
 GROUP BY s.Department
 ORDER BY s.Department">
 </asp:SqlDataSource>
 <asp:Repeater ID="rptDept" runat="server" DataSourceID="dsDept">
 <ItemTemplate>
 <div class="bar-row">
 <div class="bar-head">
 <span><%#: Eval("Department") %></span>
 <span><%#: Eval("PlacedStudents") %> / <%#: Eval("TotalStudents") %>
 (<%#: Eval("PlacedPercent") %>%)</span>
 </div>
 <div class="bar">
 <div class="bar-fill" style="width:<%#: Eval("PlacedPercent") %>%"></div>
 </div>
 </div>
 </ItemTemplate>
 </asp:Repeater>
 </div>
 <%-- ============ Top recruiters (GridView) ============ --%>
 <div class="panel">
 <h2>Top Recruiters</h2>
 <asp:SqlDataSource ID="dsRecruiters" runat="server"
 ConnectionString="<%$ ConnectionStrings:PlacementDb %>"
 ProviderName="<%$ ConnectionStrings:PlacementDb.ProviderName %>"
 SelectCommand="SELECT c.CompanyName,
 COUNT(p.PlacementId) AS Hires,
 ROUND(AVG(p.PackageLpa), 2) AS AvgPackage,
 MAX(p.PackageLpa) AS MaxPackage
 FROM Companies c
 JOIN Placements p ON p.CompanyId = c.CompanyId
 GROUP BY c.CompanyId, c.CompanyName
 ORDER BY Hires DESC, MaxPackage DESC
 LIMIT 5">
 </asp:SqlDataSource>
 <asp:GridView ID="gvRecruiters" runat="server"
DataSourceID="dsRecruiters"
 AutoGenerateColumns="False" GridLines="None" CssClass="grid"
 EmptyDataText="No placements recorded yet.">
 <Columns>
 <asp:BoundField DataField="CompanyName" HeaderText="Company" />
 <asp:BoundField DataField="Hires" HeaderText="Hires" />
 <asp:BoundField DataField="AvgPackage" HeaderText="Avg (LPA)"
DataFormatString="{0:N2}" />
 <asp:BoundField DataField="MaxPackage" HeaderText="Max (LPA)"
DataFormatString="{0:N2}" />
 </Columns>
 </asp:GridView>
 </div>
 </div>
 <%-- ============ Recent placements (GridView) ============ --%>
 <div class="panel">
 <h2>Recent Placements</h2>
 <asp:SqlDataSource ID="dsRecent" runat="server"
 ConnectionString="<%$ ConnectionStrings:PlacementDb %>"
 ProviderName="<%$ ConnectionStrings:PlacementDb.ProviderName %>"
 SelectCommand="SELECT s.FullName, s.Department, c.CompanyName,
 p.Role, p.PackageLpa, p.PlacementDate
 FROM Placements p
 JOIN Students s ON s.StudentId = p.StudentId
 JOIN Companies c ON c.CompanyId = p.CompanyId
 ORDER BY p.PlacementDate DESC, p.PlacementId DESC
 LIMIT 5">
 </asp:SqlDataSource>
 <asp:GridView ID="gvRecent" runat="server" DataSourceID="dsRecent"
 AutoGenerateColumns="False" GridLines="None" CssClass="grid"
 EmptyDataText="No placements recorded yet.">
 <Columns>
 <asp:BoundField DataField="FullName" HeaderText="Student" />
 <asp:BoundField DataField="Department" HeaderText="Department" />
 <asp:BoundField DataField="CompanyName" HeaderText="Company" />
 <asp:BoundField DataField="Role" HeaderText="Role" />
 <asp:BoundField DataField="PackageLpa" HeaderText="Package (LPA)"
DataFormatString="{0:N2}" />
 <asp:BoundField DataField="PlacementDate" HeaderText="Date" />
 </Columns>
 </asp:GridView>
 </div>
 <p>
 <a class="btn btn-primary" href="Placements.aspx">Record a Placement</a>
 <a class="btn" href="Reports.aspx">Crystal Report</a>
 </p>
</asp:Content>
