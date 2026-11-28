<%@ Page Title="Students" Language="C#" MasterPageFile="~/Site.Master"
AutoEventWireup="true" CodeBehind="Students.aspx.cs"
Inherits="PlacementDashboard.StudentsPage" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
 <div class="toolbar">
 <h1 class="page-title">Students</h1>
 <a href="StudentForm.aspx" class="btn btn-primary">+ Add Student</a>
 </div>
 <asp:Label ID="lblMsg" runat="server" EnableViewState="false"></asp:Label>
 <div class="filters">
 <asp:TextBox ID="txtSearch" runat="server" CssClass="input"
 placeholder="Search name or enrollment no"></asp:TextBox>
 <asp:DropDownList ID="ddlDept" runat="server" CssClass="input">
 <asp:ListItem Value="">All Departments</asp:ListItem>
 <asp:ListItem>Computer Engineering</asp:ListItem>
 <asp:ListItem>Information Technology</asp:ListItem>
 <asp:ListItem>Electrical Engineering</asp:ListItem>
 <asp:ListItem>Mechanical Engineering</asp:ListItem>
 <asp:ListItem>Civil Engineering</asp:ListItem>
 </asp:DropDownList>
 <asp:Button ID="btnSearch" runat="server" Text="Search" CssClass="btn btn-primary"
 OnClick="btnSearch_Click" />
 <asp:Button ID="btnClear" runat="server" Text="Clear" CssClass="btn"
 OnClick="btnClear_Click" />
 </div>
 <asp:SqlDataSource ID="dsStudents" runat="server"
 ConnectionString="<%$ ConnectionStrings:PlacementDb %>"
 ProviderName="<%$ ConnectionStrings:PlacementDb.ProviderName %>"
 SelectCommand="SELECT StudentId, EnrollmentNo, FullName, Department, Cgpa,
 CASE WHEN EXISTS (SELECT 1 FROM Placements p WHERE p.StudentId =
Students.StudentId)
 THEN 'Placed' ELSE 'Not Placed' END AS Status
 FROM Students
 WHERE (@dept = '' OR Department = @dept)
 AND (@q = '' OR FullName LIKE '%' || @q || '%'
 OR EnrollmentNo LIKE '%' || @q || '%')
 ORDER BY FullName"
 DeleteCommand="DELETE FROM Students WHERE StudentId = @StudentId">
 <SelectParameters>
 <asp:ControlParameter Name="dept" ControlID="ddlDept"
PropertyName="SelectedValue"
 Type="String" DefaultValue="" ConvertEmptyStringToNull="false" />
 <asp:ControlParameter Name="q" ControlID="txtSearch" PropertyName="Text"
 Type="String" DefaultValue="" ConvertEmptyStringToNull="false" />
 </SelectParameters>
 </asp:SqlDataSource>
 <div class="panel">
 <asp:GridView ID="gvStudents" runat="server" DataSourceID="dsStudents"
 DataKeyNames="StudentId" AutoGenerateColumns="False" GridLines="None"
 CssClass="grid" AllowPaging="True" PageSize="8" AllowSorting="True"
 EmptyDataText="No students found." OnRowDeleted="gvStudents_RowDeleted">
 <PagerStyle CssClass="pager" />
 <Columns>
 <asp:BoundField DataField="EnrollmentNo" HeaderText="Enrollment No"
 SortExpression="EnrollmentNo" />
 <asp:BoundField DataField="FullName" HeaderText="Name"
SortExpression="FullName" />
 <asp:BoundField DataField="Department" HeaderText="Department"
 SortExpression="Department" />
 <asp:BoundField DataField="Cgpa" HeaderText="CGPA"
SortExpression="Cgpa"
 DataFormatString="{0:0.00}" />
 <asp:TemplateField HeaderText="Status" SortExpression="Status">
 <ItemTemplate>
 <span class='<%# Eval("Status").ToString() == "Placed" ? "badge ok" : "badge no" %>'><%#: Eval("Status") %></span>
 </ItemTemplate>
 </asp:TemplateField>
 <asp:HyperLinkField Text="Edit" DataNavigateUrlFields="StudentId"
 DataNavigateUrlFormatString="StudentForm.aspx?id={0}" />
 <asp:TemplateField>
 <ItemTemplate>
 <asp:LinkButton ID="lnkDelete" runat="server"
CommandName="Delete"
 Text="Delete" CssClass="link-danger"
 OnClientClick="return confirm('Delete this student and the placement record, if any?');">
 </asp:LinkButton>
 </ItemTemplate>
 </asp:TemplateField>
 </Columns>
 </asp:GridView>
 </div>
</asp:Content>
