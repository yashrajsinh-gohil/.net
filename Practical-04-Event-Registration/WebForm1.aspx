<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="WebForm1.aspx.cs"
Inherits="practical4.WebForm1" %>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
 <title>Online Event Registration</title>
 <style>
 body {
 font-family: Arial, sans-serif;
 background-color: #f4f7f6;
 margin: 20px;
 }
 .container {
 width: 550px;
 margin: 0 auto;
 background: #ffffff;
 padding: 25px;
 border-radius: 8px;
 box-shadow: 0px 0px 10px rgba(0, 0, 0, 0.1);
 }
 h2 {
 text-align: center;
 color: #333333;
 }
 table {
 width: 100%;
 border-collapse: collapse;
 }
 td {
 padding: 8px;
 vertical-align: top;
 }
 input[type="text"], select, textarea {
 width: 95%;
 padding: 6px;
 border: 1px solid #ccc;
 border-radius: 4px;
 }
 textarea {
 height: 60px;
 }
 .btn-submit {
 background-color: #0275d8;
 color: white;
 padding: 8px 16px;
 border: none;
 border-radius: 4px;
 cursor: pointer;
 }
 .btn-submit:hover {
 background-color: #025aa5;
 }
 </style>
</head>
<body>
 <form id="form1" runat="server">
 <div class="container">
 <h2>ONLINE EVENT REGISTRATION</h2>

 <asp:ValidationSummary ID="ValidationSummary1" runat="server"
ValidationGroup="vg1"
 ForeColor="Red" HeaderText="Please correct the following errors:"
/>
 <table>
 <tr>
 <td><label for="<%= txtName.ClientID %>">Full
Name</label></td>
 <td>
 <asp:TextBox ID="txtName" runat="server"></asp:TextBox>
 <asp:RequiredFieldValidator ID="ReqFieldValidator1"
runat="server"
 ControlToValidate="txtName" ErrorMessage="Name cannot be empty" ForeColor="Red" ValidationGroup="vg1"
 Display="Dynamic" />
 </td>
 </tr>
 <tr>
 <td><label for="<%= txtEmail.ClientID %>">Email
Id</label></td>
 <td>
 <asp:TextBox ID="txtEmail" runat="server"></asp:TextBox>
 <asp:RequiredFieldValidator ID="RequiredFieldValidator2"
runat="server"
 ControlToValidate="txtEmail" ErrorMessage="Insert your Email Id" ForeColor="Red" ValidationGroup="vg1"
 Display="Dynamic" />
 <asp:RegularExpressionValidator ID="revEmail"
runat="server"
 ControlToValidate="txtEmail" ErrorMessage="Enter a valid email" ForeColor="Red"
 ValidationExpression="^\w+([\.-]?\w+)*@\w+([\.-]?\w+)*(\.\w{2,3})+$" ValidationGroup="vg1"
 Display="Dynamic" />
 </td>
 </tr>
 <tr>
 <td><label for="<%= txtContact.ClientID %>">Contact
No.</label></td>
 <td>
 <asp:TextBox ID="txtContact" runat="server"
MaxLength="10"></asp:TextBox>
 <asp:RegularExpressionValidator ID="revContact"
runat="server" ForeColor="Red"
 ControlToValidate="txtContact"
ValidationExpression="^[0-9]{10}$" ErrorMessage="Enter only 10 digit number"
 ValidationGroup="vg1" Display="Dynamic" />
 </td>
 </tr>
 <tr>
 <td><label for="<%= txtCollege.ClientID
%>">College</label></td>
 <td>
 <asp:TextBox ID="txtCollege" runat="server"></asp:TextBox>
 <asp:RequiredFieldValidator ID="RequiredFieldValidator3"
runat="server"
 ErrorMessage="College name cannot be blank"
ForeColor="Red" ControlToValidate="txtCollege"
 ValidationGroup="vg1" Display="Dynamic" />
 </td>
 </tr>
 <tr>
 <td>Department</td>
 <td>
 <asp:RadioButton ID="rbComputer" runat="server"
Text="Computer" GroupName="Department" />
 <asp:RadioButton ID="rbMechanical" runat="server"
Text="Mechanical" GroupName="Department" />
 <asp:RadioButton ID="rbChemical" runat="server"
Text="Chemical" GroupName="Department" />
 <asp:CustomValidator ID="cvDept" runat="server"
ErrorMessage="Select a department" ForeColor="Red"
 OnServerValidate="cvDept_ServerValidate"
ClientValidationFunction="ValidateDept" ValidationGroup="vg1" Display="Dynamic"
/>
 </td>
 </tr>
 <tr>
 <td>Event</td>
 <td>
 <asp:DropDownList ID="ddlEvent" runat="server">
 <asp:ListItem Text="Select Event" Value="" />
 <asp:ListItem>Rangoli</asp:ListItem>
 <asp:ListItem>Welcome Guest</asp:ListItem>
 </asp:DropDownList>
 </td>
 </tr>
 <tr>
 <td>Gender</td>
 <td>
 <asp:RadioButton ID="rbMale" runat="server" Text="Male"
GroupName="Gender" />
 <asp:RadioButton ID="rbFemale" runat="server"
Text="Female" GroupName="Gender" />
 </td>
 </tr>
 <tr>
 <td>Skills</td>
 <td>
 <asp:CheckBox ID="chkCSharp" runat="server" Text="C#" />
 <asp:CheckBox ID="chkPython" runat="server" Text="Python"
/>
 <asp:CheckBox ID="chkAI" runat="server" Text="AI" />
 </td>
 </tr>
 <tr>
 <td>Address</td>
 <td>
 <asp:TextBox ID="txtAddress" runat="server"
TextMode="MultiLine" CssClass="address"></asp:TextBox>
 </td>
 </tr>
 <tr>
 <td>Terms</td>
 <td>
 <asp:CheckBox ID="chkTerms" runat="server" Text="I accept
Terms &amp; Conditions" />
 <asp:CustomValidator ID="cvTerms" runat="server"
ErrorMessage="You must accept terms" ForeColor="Red"
 OnServerValidate="cvTerms_ServerValidate"
ClientValidationFunction="ValidateTerms" ValidationGroup="vg1" Display="Dynamic"
/>
 </td>
 </tr>
 <tr>
 <td></td>
 <td>
 <asp:Button ID="btnSubmit" runat="server" Text="Submit"
ValidationGroup="vg1" CssClass="btn-submit" OnClick="btnSubmit_Click" />
 </td>
 </tr>
 <tr>
 <td></td>
 <td style="padding-top:10px;">
 <asp:Label ID="lblMessage" runat="server"
ForeColor="Blue"></asp:Label>
 </td>
 </tr>
 </table>
 </div>
 <script type="text/javascript">
 function ValidateTerms(sender, args) {
 var chk = document.getElementById('<%= chkTerms.ClientID %>');
 args.IsValid = chk && chk.checked;
 }
 function ValidateDept(sender, args) {
 var c1 = document.getElementById('<%= rbComputer.ClientID %>');
 var c2 = document.getElementById('<%= rbMechanical.ClientID %>');
 var c3 = document.getElementById('<%= rbChemical.ClientID %>');
 args.IsValid = (c1 && c1.checked) || (c2 && c2.checked) || (c3 &&
c3.checked);
 }
 </script>
 </form>
</body>
</html>
