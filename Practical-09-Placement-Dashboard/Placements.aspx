<%@ Page Title="Placements" Language="C#" MasterPageFile="~/Site.Master"
AutoEventWireup="true" CodeBehind="Placements.aspx.cs"
Inherits="PlacementDashboard.PlacementsPage" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
 <h1 class="page-title">Placements</h1>
 <p class="page-sub">Record which student was placed in which company.</p>
 <asp:Label ID="lblMsg" runat="server" EnableViewState="false"></asp:Label>
 <%-- Drop-down sources: only students without a placement are listed --%>
 <asp:SqlDataSource ID="dsFreeStudents" runat="server"
 ConnectionString ="<%$ ConnectionStrings:PlacementDb %>"
 ProviderName="<%$ ConnectionStrings:PlacementDb.ProviderName %>"
 SelectCommand="SELECT 0 AS SortKey, 0 AS StudentId, ' -- Select Student -- ' AS
Display
 UNION ALL
 SELECT 1, StudentId, FullName || ' (' || EnrollmentNo || ')'
 FROM Students
 WHERE StudentId NOT IN (SELECT StudentId FROM Placements)
 ORDER BY SortKey, Display">
 </asp:SqlDataSource>
 <asp:SqlDataSource ID="dsCompanyList" runat="server"
 ConnectionString="<%$ ConnectionStrings:PlacementDb %>"
 ProviderName="<%$ ConnectionStrings:PlacementDb.ProviderName %>"
 SelectCommand="SELECT 0 AS SortKey, 0 AS CompanyId, ' -- Select Company -- ' AS
CompanyName
 UNION ALL
 SELECT 1, CompanyId, CompanyName FROM Companies
 ORDER BY SortKey, CompanyName">
 </asp:SqlDataSource>
 <asp:SqlDataSource ID="dsPlacements" runat="server"
 ConnectionString="<%$ ConnectionStrings:PlacementDb %>"
 ProviderName="<%$ ConnectionStrings:PlacementDb.ProviderName %>"
 SelectCommand="SELECT p.PlacementId, s.FullName, s.Department, c.CompanyName,
 p.Role, p.PackageLpa, p.PlacementDate
 FROM Placements p
 JOIN Students s ON s.StudentId = p.StudentId
 JOIN Companies c ON c.CompanyId = p.CompanyId
 ORDER BY p.PlacementDate DESC, p.PlacementId DESC"
 InsertCommand="INSERT INTO Placements (StudentId, CompanyId, Role, PackageLpa,
PlacementDate)
 VALUES (@StudentId, @CompanyId, @Role, @PackageLpa,
@PlacementDate)"
 UpdateCommand="UPDATE Placements SET Role = @Role, PackageLpa = @PackageLpa,
 PlacementDate = @PlacementDate WHERE PlacementId =
@PlacementId"
 DeleteCommand="DELETE FROM Placements WHERE PlacementId = @PlacementId"
 OnInserted="dsPlacements_Inserted">
 <InsertParameters>
 <asp:ControlParameter Name="StudentId" ControlID="ddlStudent"
 PropertyName="SelectedValue" Type="Int32" />
 <asp:ControlParameter Name="CompanyId" ControlID="ddlCompany"
 PropertyName="SelectedValue" Type="Int32" />
 <asp:ControlParameter Name="Role" ControlID="txtRole"
 PropertyName="Text" Type="String" />
 <asp:ControlParameter Name="PackageLpa" ControlID="txtPackage"
 PropertyName="Text" Type="Double" />
 <asp:ControlParameter Name="PlacementDate" ControlID="txtDate"
 PropertyName="Text" Type="String" />
 </InsertParameters>
 </asp:SqlDataSource>
 <%-- ============ Record placement ============ --%>
 <div class="panel">
 <h2>Record Placement</h2>
 <div class="filters">
 <asp:DropDownList ID="ddlStudent" runat="server" CssClass="input"
 DataSourceID="dsFreeStudents" DataTextField="Display"
 DataValueField="StudentId"></asp:DropDownList>
 <asp:DropDownList ID="ddlCompany" runat="server" CssClass="input"
 DataSourceID="dsCompanyList" DataTextField="CompanyName"
 DataValueField="CompanyId"></asp:DropDownList>
 <asp:TextBox ID="txtRole" runat="server" CssClass="input"
 placeholder="Role / Designation" MaxLength="60"></asp:TextBox>
 <asp:TextBox ID="txtPackage" runat="server" CssClass="input"
 placeholder="Package (LPA)" MaxLength="6"></asp:TextBox>
 <asp:TextBox ID="txtDate" runat="server" CssClass="input"
 TextMode="Date"></asp:TextBox>
 <asp:Button ID="btnSave" runat="server" Text="Save Placement"
 CssClass="btn btn-primary" ValidationGroup="rec"
OnClick="btnSave_Click" />
 </div>
 <asp:RequiredFieldValidator runat="server" ControlToValidate="ddlStudent"
 InitialValue="0" ValidationGroup="rec" ErrorMessage="Select a student. "
 CssClass="text-error" Display="Dynamic" />
 <asp:RequiredFieldValidator runat="server" ControlToValidate="ddlCompany"
 InitialValue="0" ValidationGroup="rec" ErrorMessage="Select a company. "
 CssClass="text-error" Display="Dynamic" />
 <asp:RequiredFieldValidator runat="server" ControlToValidate="txtRole"
 ValidationGroup="rec" ErrorMessage="Enter the role. "
 CssClass="text-error" Display="Dynamic" />
 <asp:RequiredFieldValidator runat="server" ControlToValidate="txtPackage"
 ValidationGroup="rec" ErrorMessage="Enter the package. "
 CssClass="text-error" Display="Dynamic" />
 <asp:RangeValidator runat="server" ControlToValidate="txtPackage"
 ValidationGroup="rec" Type="Double" MinimumValue="0.1" MaximumValue="500"
 ErrorMessage="Package must be a number between 0.1 and 500. "
 CssClass="text-error" Display="Dynamic" />
 <asp:RequiredFieldValidator runat="server" ControlToValidate="txtDate"
 ValidationGroup="rec" ErrorMessage="Select the date. "
 CssClass="text-error" Display="Dynamic" />
 </div>
 <%-- ============ Placement list ============ --%>
 <div class="panel">
 <asp:GridView ID="gvPlacements" runat="server" DataSourceID="dsPlacements"
 DataKeyNames="PlacementId" AutoGenerateColumns="False" GridLines="None"
 CssClass="grid" AllowPaging="True" PageSize="8" AllowSorting="True"
 EmptyDataText="No placements recorded yet."
 OnRowUpdated="gvPlacements_RowUpdated"
OnRowDeleted="gvPlacements_RowDeleted">
 <PagerStyle CssClass="pager" />
 <Columns>
 <asp:BoundField DataField="FullName" HeaderText="Student"
 SortExpression="FullName" ReadOnly="True" />
 <asp:BoundField DataField="Department" HeaderText="Department"
 SortExpression="Department" ReadOnly="True" />
 <asp:BoundField DataField="CompanyName" HeaderText="Company"
 SortExpression="CompanyName" ReadOnly="True" />
 <asp:BoundField DataField="Role" HeaderText="Role"
SortExpression="Role" />
 <asp:BoundField DataField="PackageLpa" HeaderText="Package (LPA)"
 SortExpression="PackageLpa" DataFormatString="{0:N2}" />
 <asp:BoundField DataField="PlacementDate" HeaderText="Date"
 SortExpression="PlacementDate" />
 <asp:CommandField ShowEditButton="True" ButtonType="Link" />
 <asp:TemplateField>
 <ItemTemplate>
 <asp:LinkButton ID="lnkDelete" runat="server"
CommandName="Delete"
 Text="Remove" CssClass="link-danger"
 OnClientClick="return confirm('Remove this placement?');">
 </asp:LinkButton>
 </ItemTemplate>
 </asp:TemplateField>
 </Columns>
 </asp:GridView>
 </div>
</asp:Content>
