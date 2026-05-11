-*
<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="gridview binding.aspx.cs" Inherits="NORMSOFT_Test.gridview_binding" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <table align="center">
                <tr>
                    <td><h2><u>Add Employee</u></h2></td>
                </tr>
            </table><br />
            <table align="center">
                <tr>
                    
                    <td>
                        
                        Name  :<br /> 
                        <asp:TextBox ID="txtname" runat="server" ></asp:TextBox></td>
                    <td>
                        <asp:RequiredFieldValidator ID="rfvname" runat="server" ControlToValidate="txtname"
                            ErrorMessage="Name is mandatory" ForeColor="Red"></asp:RequiredFieldValidator>
                        <asp:RegularExpressionValidator ID="refname" runat="server" ControlToValidate="txtname"
                            ErrorMessage="please enter valid name" ValidationExpression="^[a-zA-Z]+$">
                        </asp:RegularExpressionValidator>
                    </td>
                    <td>&nbsp;&nbsp;&nbsp;</td>
                    <td>&nbsp;&nbsp;&nbsp;</td>
                   
                    <td>DateOfBirth  :<br /><asp:TextBox ID="txtdob" runat="server" TextMode="Date"></asp:TextBox> </td>
                    <td><asp:RequiredFieldValidator ID="rfvdob" runat="server" ControlToValidate="txtdob"
                                 ErrorMessage="Dateofbirth is mandatory" ForeColor="Red"></asp:RequiredFieldValidator></td>
                </tr>
                <tr>
                       <td>Gender : <asp:RadioButtonList ID="rblgender" runat="server" AutoPostBack="true" RepeatDirection="Horizontal">
                           <asp:ListItem>Male</asp:ListItem>
                           <asp:ListItem>Female</asp:ListItem>
                                    </asp:RadioButtonList></td>
                     <asp:RequiredFieldValidator ID="rfvgender" runat="server" ControlToValidate="rblgender"
                                 ErrorMessage=" please select gender " ForeColor="Red"></asp:RequiredFieldValidator>
                     <td>&nbsp;&nbsp;&nbsp;</td>
                       <td>&nbsp;&nbsp;&nbsp;</td>
                      <td>&nbsp;&nbsp;&nbsp;</td>
                    
                    <td>Contact : <br />
                        <asp:TextBox ID="txtcontact" runat="server" TextMode="Phone"></asp:TextBox></td>
                    <td><asp:RequiredFieldValidator ID="rfvcontact" runat="server" ControlToValidate="txtcontact"
                           ErrorMessage="contact number is mandatory" ForeColor="Red"></asp:RequiredFieldValidator>
                       
                    </td>
                </tr>
                 <tr>
     
                   <td>Address  :<br /> 
                    <asp:TextBox ID="txtadd" runat="server" TextMode="MultiLine"></asp:TextBox></td>
                     <td><asp:RequiredFieldValidator ID="rfvadd" runat="server" ControlToValidate="txtadd"
                            ErrorMessage="Address is mandatory" ForeColor="Red"></asp:RequiredFieldValidator></td>
                         <td>&nbsp;&nbsp;&nbsp;</td>
                           <td>&nbsp;&nbsp;&nbsp;</td>
                      
                     
                  <td>Email  :<br /><asp:TextBox ID="txtemail" runat="server" TextMode="Email"></asp:TextBox> 
                          <asp:RegularExpressionValidator ID="refemail" runat="server" ControlToValidate="txtemail" ForeColor="Red"
                        ErrorMessage="please enter valid email" ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*"></asp:RegularExpressionValidator>
                  </td>
                     
            </tr>
            <tr>
     
              <td>Hobbies  :<br /> 
                     <asp:CheckBoxList ID="cblhobbies" runat="server" AutoPostBack="true"> 
                         
                         <asp:ListItem>Reading</asp:ListItem>
                          <asp:ListItem>Browsing</asp:ListItem>
                          <asp:ListItem>Coding</asp:ListItem>
                          <asp:ListItem>playing</asp:ListItem>
                     </asp:CheckBoxList></td> 
                          <td>&nbsp;&nbsp;&nbsp;</td>
                              <td>&nbsp;&nbsp;&nbsp;</td>
                       
            <td>State :<br /><asp:DropDownList ID="ddlstate" runat="server" AutoPostBack="true">
                <asp:ListItem>--select state--</asp:ListItem>
                <asp:ListItem>AndhraPrdesh</asp:ListItem>
                <asp:ListItem>Hyderabad</asp:ListItem>
                <asp:ListItem>Banglore</asp:ListItem>
              </asp:DropDownList>
                <asp:RequiredFieldValidator ID="rfvstate" runat="server" ControlToValidate="ddlstate"
                   ErrorMessage="please select state" ForeColor="Red"></asp:RequiredFieldValidator><br />
                Department  :<br />
                   <asp:DropDownList ID="ddldept" runat="server" AutoPostBack="true">
                       <asp:ListItem>--select department--</asp:ListItem>
                        <asp:ListItem>IT</asp:ListItem>
                        <asp:ListItem>HR</asp:ListItem>
                        <asp:ListItem>Developer</asp:ListItem>
                   </asp:DropDownList>
                 <asp:RequiredFieldValidator ID="rfvdept" runat="server" ControlToValidate="ddldept"
                  ErrorMessage="please select department" ForeColor="Red"></asp:RequiredFieldValidator>
                <br />
                PinCode  :<br /> 
                  <asp:TextBox ID="txtpincode" runat="server" ></asp:TextBox>
                 <asp:RequiredFieldValidator ID="rfvpincode" runat="server" ControlToValidate="txtpincode"
                    ErrorMessage="pincode is mandatory" ForeColor="Red"></asp:RequiredFieldValidator><br />
                <asp:RegularExpressionValidator ID="refpincode" runat="server" ControlToValidate="txtpincode"
                     ErrorMessage="please enter valid name" ForeColor="Red" ValidationExpression="\d{6}"></asp:RegularExpressionValidator>
            </td>
            </tr>
                <tr>
                    <td></td>
                    <td></td>
                    <td></td>
                
            
                
                    <td><asp:Button ID="btnsave" runat="server" Text="SaveEmployee" OnClick="btnsave_Click" /></td>
                </tr>
            </table >
            <table align="center">
                <tr>
                    <td>
                        <asp:GridView ID="griddata" runat="server" AllowPaging="true"
                            DataKeyNames="ID" PageSize="5" AutoGenerateColumns="false"
                            OnPageIndexChanging="griddata_PageIndexChanging"
                            OnRowCancelingEdit="griddata_RowCancelingEdit"
                            OnRowEditing="griddata_RowEditing"
                            OnRowUpdating="griddata_RowUpdating" OnRowDeleting="griddata_RowDeleting" >
                            <Columns>
                                <asp:TemplateField HeaderText="Name">
                                    <ItemTemplate>
                                        <asp:Label ID="lblname" runat="server" Text='<%#Bind("Name")%>'></asp:Label>
                                    </ItemTemplate>
                                    <EditItemTemplate>
                                        <asp:TextBox ID="txtname" runat="server" Text='<%#Bind("Name")%>'></asp:TextBox>
                                    </EditItemTemplate>
                                </asp:TemplateField>
                              <asp:TemplateField HeaderText="Dob">
                             <ItemTemplate>
                              <asp:Label ID="lbldob" runat="server" Text='<%#Bind("DateOfBirth")%>'></asp:Label>
                          </ItemTemplate>
                         <EditItemTemplate>
                           <asp:TextBox ID="txtdob" runat="server" Text='<%#Bind("DateOfBirth")%>'></asp:TextBox>
                        </EditItemTemplate>
                      </asp:TemplateField>
                                 <asp:TemplateField HeaderText="Gender">
                    <ItemTemplate>
                 <asp:Label ID="lblGender" runat="server" Text='<%# Bind("Gender") %>'></asp:Label>
               </ItemTemplate>   
            <EditItemTemplate>
                <asp:RadioButtonList ID="rblGender" runat="server" 
                  RepeatDirection ="Horizontal"
                    SelectedValue='<%# Bind("Gender") %>'>

                 <asp:ListItem Text="Male" Value="Male"></asp:ListItem>
                  <asp:ListItem Text="Female" Value="Female"></asp:ListItem>

               </asp:RadioButtonList>
            </EditItemTemplate>

            </asp:TemplateField>
       <asp:TemplateField HeaderText="Contact">
     <ItemTemplate>
         <asp:Label ID="lblcontact" runat="server" Text='<%#Bind("Contactno")%>'></asp:Label>
     </ItemTemplate>
     <EditItemTemplate>
         <asp:TextBox ID="txtcontact" runat="server" Text='<%#Bind("Contactno")%>'></asp:TextBox>
     </EditItemTemplate>
 </asp:TemplateField>
   <asp:TemplateField HeaderText="Address">
     <ItemTemplate>
         <asp:Label ID="lbladd" runat="server" Text='<%#Bind("Address")%>'></asp:Label>
     </ItemTemplate>
     <EditItemTemplate>
         <asp:TextBox ID="txtadd" runat="server" Text='<%#Bind("Address")%>'></asp:TextBox>
     </EditItemTemplate>
 </asp:TemplateField>
   <asp:TemplateField HeaderText="Email">
     <ItemTemplate>
         <asp:Label ID="lblemail" runat="server" Text='<%#Bind("Email")%>'></asp:Label>
     </ItemTemplate>
     <EditItemTemplate>
         <asp:TextBox ID="txtemail" runat="server" Text='<%#Bind("Email")%>'></asp:TextBox>
     </EditItemTemplate>
 </asp:TemplateField>
<asp:TemplateField HeaderText="Hobbies">
     <ItemTemplate>
         <asp:Label ID="lblhobbies" runat="server" Text='<%#Bind("Hobbies")%>'></asp:Label>
     </ItemTemplate>
     <EditItemTemplate>
         <asp:CheckBoxList ID="cblhobbies" runat="server">
             <asp:ListItem>Reading</asp:ListItem>
             <asp:ListItem>Browsing</asp:ListItem>
             <asp:ListItem>Coding</asp:ListItem>
             <asp:ListItem>Playing</asp:ListItem>
         </asp:CheckBoxList>
     </EditItemTemplate>
 </asp:TemplateField>
   <asp:TemplateField HeaderText="State">
     <ItemTemplate>
         <asp:Label ID="lblstate" runat="server" Text='<%#Bind("State")%>'></asp:Label>
     </ItemTemplate>
     <EditItemTemplate>
         <asp:DropDownList ID="ddlstate" runat="server" SelectedValue='<%#Bind("State")%>'>
             <asp:ListItem>--selectstate--</asp:ListItem>
              <asp:ListItem>AndhraPradesh</asp:ListItem>
              <asp:ListItem>Hyderabad</asp:ListItem>
              <asp:ListItem>Banglore</asp:ListItem>

         </asp:DropDownList>
     </EditItemTemplate>
 </asp:TemplateField>
   <asp:TemplateField HeaderText="Department">
    <ItemTemplate>
        <asp:Label ID="lbldepartment" runat="server" Text='<%#Bind("Department")%>'></asp:Label>
    </ItemTemplate>
    <EditItemTemplate>
        <asp:DropDownList ID="ddldepartment" runat="server" SelectedValue='<%#Bind("Department")%>'>
            <asp:ListItem>--selectdept--</asp:ListItem>
             <asp:ListItem>IT</asp:ListItem>
             <asp:ListItem>HR</asp:ListItem>
             <asp:ListItem>Developer</asp:ListItem>
        </asp:DropDownList>
    </EditItemTemplate>
</asp:TemplateField>
  <asp:TemplateField HeaderText="PinCode">
    <ItemTemplate>
        <asp:Label ID="lblpincode" runat="server" Text='<%#Bind("PinCode")%>'></asp:Label>
    </ItemTemplate>
    <EditItemTemplate>
        <asp:TextBox ID="txtpincode" runat="server" Text='<%#Bind("PinCode")%>'></asp:TextBox>
    </EditItemTemplate>
</asp:TemplateField>
  <asp:TemplateField HeaderText="Actions">
    <ItemTemplate>
        <asp:Button ID="btnedit" runat="server" Text="EDIT" CommandName="Edit"></asp:Button>
        <asp:Button ID="btndelete" runat="server" Text="DELETE" CommandName="Delete"></asp:Button>

    </ItemTemplate>
    <EditItemTemplate>
        <asp:Button ID="btnupdate" runat="server" Text="Update" CommandName="Update"></asp:Button>
        <asp:Button ID="btncancel" runat="server" Text="cancel" CommandName="Cancel"></asp:Button>

    </EditItemTemplate>
</asp:TemplateField>


                   </Columns>

                        </asp:GridView>
                    </td>
                </tr>
            </table>
        </div>
    </form>
</body>
</html>
