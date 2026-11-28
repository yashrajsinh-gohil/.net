<%@ Page Title="Student" Language="C#" MasterPageFile="~/Site.Master"
AutoEventWireup="true" CodeBehind="StudentForm.aspx.cs"
Inherits="PlacementDashboard.StudentFormPage" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
 <div class="toolbar">
 <h1 class="page-title"><asp:Literal ID="litTitle"
runat="server"></asp:Literal></h1>
 <a href="Students.aspx" class="btn ">Back to list</a>
 </div>
 <asp:Label ID="lblMsg" runat="server" EnableViewState="false"></asp:Label>
 <asp:SqlDataSource ID="dsStudent" runat="server"
 ConnectionString="<%$ ConnectionStrings:PlacementDb %>"
 ProviderName="<%$ ConnectionStrings:PlacementDb.ProviderName %>"
 SelectCommand="SELECT StudentId, EnrollmentNo, FullName, Department, Cgpa,
Email, Phone
 FROM Students WHERE StudentId = @StudentId"
 InsertCommand="INSERT INTO Students ( EnrollmentNo, FullName, Department, Cgpa,
Email, Phone)
 VALUES (@EnrollmentNo, @FullName, @Department, @Cgpa, @Email,
@Phone)"
 UpdateCommand="UPDATE Students SET EnrollmentNo = @EnrollmentNo, FullName =
@FullName,
 Department = @Department, Cgpa = @Cgpa, Email = @Email, Phone
= @Phone
 WHERE StudentId = @StudentId">
 <SelectParameters>
 <asp:QueryStringParameter Name="StudentId" QueryStringField="id"
Type="Int32" />
 </SelectParameters>
 </asp:SqlDataSource>
 <div class="panel">
 <asp:DetailsView ID="dvStudent" runat="server" DataSourceID="dsStudent"
 DataKeyNames="StudentId" AutoGenerateRows="False" GridLines="None"
 CssClass="form-table" EmptyDataText="Student not found."
 OnModeChanging="dvStudent_ModeChanging"
 OnItemInserted="dvStudent_ItemInserted"
 OnItemUpdated="dvStudent_ItemUpdated">
 <Fields>
 <asp:TemplateField HeaderText="Enrollment No">
 <EditItemTemplate>
 <asp:TextBox ID="txtEnrollmentNo" runat="server"
CssClass="input" MaxLength="20"
 Text='<%# Bind("EnrollmentNo") %>'></asp:TextBox>
 <asp:RequiredFieldValidator runat="server"
ControlToValidate="txtEnrollmentNo"
 ErrorMessage="Enrollment number is required."
CssClass="text-error" Display="Dynamic" />
 </EditItemTemplate>
 <InsertItemTemplate>
 <asp:TextBox ID="txtEnrollmentNo" runat="server"
CssClass="input" MaxLength="20"
 Text='<%# Bind("EnrollmentNo") %>'></asp:TextBox>
 <asp:RequiredFieldValidator runat="server"
ControlToValidate="txtEnrollmentNo"
 ErrorMessage="Enrollment number is required."
CssClass="text-error" Display="Dynamic" />
 </InsertItemTemplate>
 </asp:TemplateField>
 <asp:TemplateField HeaderText="Full Name">
 <EditItemTemplate>
 <asp:TextBox ID="txtFullName" runat="server" CssClass="input"
MaxLength="100"
 Text='<%# Bind("FullName") %>'></asp:TextBox>
 <asp:RequiredFieldValidator runat="server"
ControlToValidate="txtFullName"
 ErrorMessage="Name is required." CssClass="text-error"
Display="Dynamic" />
 </EditItemTemplate>
 <InsertItemTemplate>
 <asp:TextBox ID="txtFullName" runat="server" CssClass="input"
MaxLength="100"
 Text='<%# Bind("FullName") %>'></asp:TextBox>
 <asp:RequiredFieldValidator runat="server"
ControlToValidate="txtFullName"
 ErrorMessage="Name is required." CssClass="text-error"
Display="Dynamic" />
 </InsertItemTemplate>
 </asp:TemplateField>
 <asp:TemplateField HeaderText="Department">
 <EditItemTemplate>
 <asp:DropDownList ID="ddlDepartment" runat="server"
CssClass="input"
 SelectedValue='<%# Bind("Department") %>'>
 <asp:ListItem Value=""> -- Select -- </asp:ListItem>
 <asp:ListItem>Computer Engineering</asp:ListItem>
 <asp:ListItem>Information Technology</asp:ListItem>
 <asp:ListItem >Electrical Engineering</asp:ListItem>
 <asp:ListItem>Mechanical Engineering</asp:ListItem>
 <asp:ListItem>Civil Engineering</asp:ListItem>
 </asp:DropDownList>
 <asp:RequiredFieldValidator runat="server"
ControlToValidate="ddlDepartment"
 InitialValue="" ErrorMessage="Select a department."
 CssClass="text-error" Display="Dynamic" />
 </EditItemTemplate>
 <InsertItemTemplate>
 <asp:DropDownList ID="ddlDepartment" runat="server"
CssClass="input"
 SelectedValue='<%# Bind("Department") %>'>
 <asp:ListItem Value=""> -- Select -- </asp:ListItem>
 <asp:ListItem>Computer Engineering</asp:ListItem>
 <asp:ListItem>Information Technology</asp:ListItem>
 <asp:ListItem>Electrical Engineering</asp:ListItem>
 <asp:ListItem>Mechanical Engineering</asp:ListItem>
 <asp:ListItem>Civil Engineering</asp:ListItem>
 </asp:DropDownList>
 <asp:RequiredFieldValidator runat="server"
ControlToValidate="ddlDepartment"
 InitialValue="" ErrorMessage="Select a department."
 CssClass="text-error" Display="Dynamic" />
 </InsertItemTemplate>
 </asp:TemplateField>
 <asp:TemplateField HeaderText="CGPA">
 <EditItemTemplate>
 <asp:TextBox ID="txtCgpa" runat="server" CssClass="input"
MaxLength="5"
 Text='<%# Bind("Cgpa") %>'></asp:TextBox>
 <asp:RequiredFieldValidator runat="server"
ControlToValidate="txtCgpa"
 ErrorMessage="CGPA is required." CssClass="text-error"
Display="Dynamic" />
 <asp:RangeValidator runat="server"
ControlToValidate="txtCgpa"
 Type="Double" MinimumValue="0" MaximumValue="10"
 ErrorMessage="CGPA must be between 0 and 10."
 CssClass="text-error" Display="Dynamic" />
 </EditItemTemplate>
 <InsertItemTemplate>
 <asp:TextBox ID="txtCgpa" runat="server" CssClass="input"
MaxLength="5"
 Text='<%# Bind("Cgpa") %>'></asp:TextBox>
 <asp:RequiredFieldValidator runat="server"
ControlToValidate="txtCgpa"
 ErrorMessage="CGPA is required." CssClass="text-error"
Display="Dynamic" />
 <asp:RangeValidator runat="server"
ControlToValidate="txtCgpa"
 Type="Double" MinimumValue="0" MaximumValue="10"
 ErrorMessage="CGPA must be between 0 and 10."
 CssClass="text-error" Display="Dynamic" />
 </InsertItemTemplate>
 </asp:TemplateField>
 <asp:TemplateField HeaderText="Email">
 <EditItemTemplate>
 <asp:TextBox ID="txtEmail" runat="server" CssClass="input"
MaxLength="100"
 Text='<%# Bind("Email") %>'></asp:TextBox>
 <asp:RegularExpressionValidator runat="server"
ControlToValidate="txtEmail"
 ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*"
 ErrorMessage="Enter a valid email address."
CssClass="text-error" Display="Dynamic" />
 </EditItemTemplate>
 <InsertItemTemplate>
 <asp:TextBox ID="txtEmail" runat="server" CssClass="input"
MaxLength="100"
 Text='<%# Bind("Email") %>'></asp:TextBox>
 <asp:RegularExpressionValidator runat="server"
ControlToValidate="txtEmail"
 ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*"
 ErrorMessage="Enter a valid email address."
CssClass="text-error" Display="Dynamic" />
 </InsertItemTemplate>
 </asp:TemplateField>
 <asp:TemplateField HeaderText="Phone">
 <EditItemTemplate>
 <asp:TextBox ID="txtPhone" runat="server" CssClass="input"
MaxLength="10"
 Text='<%# Bind("Phone") %>'></asp:TextBox>
 <asp:RegularExpressionValidator runat="server"
ControlToValidate="txtPhone"
 ValidationExpression="^\d{10}$"
 ErrorMessage="Phone must be 10 digits." CssClass="text-error" Display="Dynamic" />
 </EditItemTemplate>
 <InsertItemTemplate>
 <asp:TextBox ID="txtPhone" runat="server" CssClass="input"
MaxLength ="10"
 Text='<%# Bind("Phone") %>'></asp:TextBox>
 <asp:RegularExpressionValidator runat="server"
ControlToValidate="txtPhone"
 ValidationExpression="^\d{10}$"
 ErrorMessage="Phone must be 10 digits." CssClass="text-error" Display="Dynamic" />
 </InsertItemTemplate>
 </asp:TemplateField>
 <asp:CommandField ShowInsertButton="True" ShowEditButton="True"
 ButtonType="Button" InsertText="Save" UpdateText="Save Changes"
 CancelText="Cancel" ControlStyle-CssClass="btn btn-primary" />
 </Fields>
 </asp:DetailsView>
 </div>
</asp:Content>
