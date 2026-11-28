<%@ Page Title="Companies" Language="C#" MasterPageFile="~/Site.Master"
AutoEventWireup="true" CodeBehind="Companies.aspx.cs"
Inherits="PlacementDashboard.CompaniesPage" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
 <h1 class="page-title">Companies</h1>
 <p class="page-sub">Recruiting companies that visit the campus.</p>
 <asp:Label ID="lblMsg" runat="server" EnableViewState="false"></asp:Label>
 <asp:SqlDataSource ID="dsCompanies" runat="server"
 ConnectionString="<%$ ConnectionStrings:PlacementDb %>"
 ProviderName="<%$ ConnectionStrings:PlacementDb.ProviderName %>"
 SelectCommand="SELECT CompanyId, CompanyName, Sector, Location,
 (SELECT COUNT(*) FROM Placements p WHERE p.CompanyId =
Companies.CompanyId) AS Hires
 FROM Companies ORDER BY CompanyName"
 InsertCommand="INSERT INTO Companies (CompanyName, Sector, Location)
 VALUES (@CompanyName, @Sector, @Location)"
 UpdateCommand="UPDATE Companies SET CompanyName = @CompanyName, Sector =
@Sector,
 Location = @Location WHERE CompanyId = @CompanyId"
 DeleteCommand="DELETE FROM Companies WHERE CompanyId = @CompanyId"
 OnInserted="dsCompanies_Inserted">
 <InsertParameters>
 <asp:ControlParameter Name="CompanyName" ControlID="txtCompany"
 PropertyName="Text" Type="String" />
 <asp:ControlParameter Name="Sector" ControlID="txtSector"
 PropertyName="Text" Type="String" />
 <asp:ControlParameter Name="Location" ControlID="txtLocation"
 PropertyName="Text" Type="String" />
 </InsertParameters>
 </asp:SqlDataSource>
 <%-- ============ Add company ============ --%>
 <div class="panel">
 <h2>Add Company</h2>
 <div class="filters">
 <asp:TextBox ID="txtCompany" runat="server" CssClass="input"
 placeholder="Company name" MaxLength="100"></asp:TextBox>
 <asp:TextBox ID="txtSector" runat="server" CssClass="input"
 placeholder="Sector" MaxLength="60"></asp:TextBox>
 <asp:TextBox ID="txtLocation" runat="server" CssClass="input"
 placeholder="Location" MaxLength="60"></asp:TextBox>
 <asp:Button ID="btnAdd" runat="server" Text="Add Company" CssClass="btn btn-primary"
 ValidationGroup="addCompany" OnClick="btnAdd_Click" />
 </div>
 <asp:RequiredFieldValidator runat="server" ControlToValidate="txtCompany"
 ValidationGroup="addCompany" ErrorMessage="Company name is required."
 CssClass="text-error" Display="Dynamic" />
 </div>
 <%-- ============ Company list ============ --%>
 <div class="panel">
 <asp:GridView ID="gvCompanies" runat="server" DataSourceID="dsCompanies"
 DataKeyNames="CompanyId" AutoGenerateColumns="False" GridLines="None"
 CssClass="grid" AllowPaging="True" PageSize="8"
 EmptyDataText="No companies added yet."
 OnRowUpdated="gvCompanies_RowUpdated"
OnRowDeleted="gvCompanies_RowDeleted">
 <PagerStyle CssClass="pager" />
 <Columns>
 <asp:BoundField DataField="CompanyName" HeaderText="Company" />
 <asp:BoundField DataField="Sector" HeaderText="Sector" />
 <asp:BoundField DataField="Location" HeaderText="Location" />
 <asp:BoundField DataField="Hires" HeaderText="Hires" ReadOnly="True"
/>
 <asp:CommandField ShowEditButton="True" ButtonType="Link" />
 <asp:TemplateField>
 <ItemTemplate>
 <asp:LinkButton ID="lnkDelete" runat="server"
CommandName="Delete"
 Text="Delete" CssClass="link-danger"
 OnClientClick="return confirm('Delete this company?');">
 </asp:LinkButton>
 </ItemTemplate>
 </asp:TemplateField>
 </Columns>
 </asp:GridView>
 </div>
</asp:Content>
