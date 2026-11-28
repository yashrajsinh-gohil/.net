<%@ Page Title="Reports" Language="C#" MasterPageFile ="~/Site.Master"
AutoEventWireup="true" CodeBehind="Reports.aspx.cs"
Inherits="PlacementDashboard.ReportsPage" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
 <h1 class="page-title">Placement Report</h1>
 <p class="page-sub">Preview the data, then open it as a Crystal Report.</p>
 <div class="filters">
 <asp:DropDownList ID="ddlDept" runat="server" CssClass="input"
AutoPostBack="True">
 <asp:ListItem Value="">All Departments</asp:ListItem>
 <asp:ListItem>Computer Engineering</asp:ListItem>
 <asp:ListItem>Information Technology</asp:ListItem>
 <asp:ListItem>Electrical Engineering</asp:ListItem>
 <asp:ListItem>Mechanical Engineering</asp:ListItem>
 <asp:ListItem>Civil Engineering</asp:ListItem>
 </asp:DropDownList>
 <asp:DropDownList ID="ddlFormat" runat="server" CssClass="input">
 <asp:ListItem Value="pdf">PDF</asp:ListItem>
 <asp:ListItem Value="excel">Excel</asp:ListItem>
 <asp:ListItem Value="word">Word</asp:ListItem>
 </asp:DropDownList>
 <asp:Button ID="btnOpen" runat="server" Text="Open Crystal Report"
 CssClass="btn btn-primary" OnClick="btnOpen_Click" />
 </div>
 <asp:SqlDataSource ID="dsPreview" runat="server"
 ConnectionString="<%$ ConnectionStrings:PlacementDb %>"
 ProviderName="<%$ ConnectionStrings:PlacementDb.ProviderName %>"
 SelectCommand="SELECT s.EnrollmentNo, s.FullName AS StudentName, s.Department,
s.Cgpa,
 c.CompanyName, p.Role, p.PackageLpa, p.PlacementDate
 FROM Placements p
 JOIN Students s ON s.StudentId = p.StudentId
 JOIN Companies c ON c.CompanyId = p.CompanyId
 WHERE (@dept = '' OR s.Department = @dept)
 ORDER BY s.Department, s.FullName">
 <SelectParameters>
 <asp:ControlParameter Name="dept" ControlID="ddlDept"
PropertyName="SelectedValue"
 Type="String" DefaultValue="" ConvertEmptyStringToNull="false" />
 </SelectParameters>
 </asp:SqlDataSource>
 <div class="panel">
 <h2>Report Preview</h2>
 <asp:GridView ID="gvPreview" runat="server" DataSourceID="dsPreview"
 AutoGenerateColumns="False" GridLines="None" CssClass="grid"
 AllowPaging="True" PageSize="10" EmptyDataText="No placements found.">
 <PagerStyle CssClass="pager" />
 <Columns>
 <asp:BoundField DataField="EnrollmentNo" HeaderText="Enrollment No"
/>
 <asp:BoundField DataField="StudentName" HeaderText="Student" />
 <asp:BoundField DataField="Department" HeaderText="Department" />
 <asp:BoundField DataField="Cgpa" HeaderText="CGPA"
DataFormatString="{0:0.00}" />
 <asp:BoundField DataField="CompanyName" HeaderText="Company" />
 <asp:BoundField DataField="Role" HeaderText ="Role" />
 <asp:BoundField DataField="PackageLpa" HeaderText="Package (LPA)"
 DataFormatString="{0:N2}" />
 <asp:BoundField DataField="PlacementDate" HeaderText="Date" />
 </Columns>
 </asp:GridView>
 </div>
</asp:Content>
