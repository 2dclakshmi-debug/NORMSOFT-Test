<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="addemployee.aspx.cs" Inherits="NORMSOFT_Test.addemployee" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>ADD EMPLOYEE</title>

    <script>
        function openPopup() {
            document.getElementById("popupForm").style.display = "block";
        }

        function closePopup() {
            document.getElementById("popupForm").style.display = "none";
        }
    </script>

     <style>
        .modal {
            display: none;
            position: fixed;
            z-index: 1;
            left: 0;
            top: 0;
            width: 100%;
            height: 100%;
            background-color: rgba(0,0,0,0.5);
        }

        .modal-content {
            background-color: white;
            margin: 10% auto;
            padding: 20px;
            width: 400px;
            border-radius: 10px;
        }

        .close {
            float: right;
            font-size: 22px;
            cursor: pointer;
        }
    </style>

    <style>
        .modal {
            display: none;
            position: fixed;
            z-index: 1;
            left: 0;
            top: 0;
            width: 100%;
            height: 100%;
            background-color: rgba(0,0,0,0.5);
        }

        .modal-content {
            background-color: white;
            margin: 10% auto;
            padding: 20px;
            width: 400px;
            border-radius: 10px;
        }

        .close {
            float: right;
            font-size: 22px;
            cursor: pointer;
        }
    </style>

</head>

<body>
<form id="form1" runat="server">

    <div>

        <table align="center">
            <tr>
                <td>

                    <asp:Button ID="btnaddemployee" runat="server"
                        Text="+Add Employee"
                        CssClass="btn"
                        OnClientClick="openPopup(); return false;" />

                  
                    <div id="popupForm" class="modal">

                        <div class="modal-content">

                            <span class="close" onclick="closePopup()">&times;</span>

                            <h2>Add Employee</h2>

                            <asp:Panel ID="Panel1" runat="server">

                                <table align="center">

                                    <tr>
                                        <td>Name :</td>
                                        <td><asp:TextBox ID="txtName" runat="server"></asp:TextBox></td>

                                        <td>Date Of Birth :</td>
                                        <td><asp:TextBox ID="txtDOB" runat="server" TextMode="Date"></asp:TextBox></td>
                                    </tr>

                                    <tr>
                                        <td>Gender :</td>
                                        <td>
                                            <asp:RadioButtonList ID="rblGender" runat="server" RepeatDirection="Horizontal">
                                                <asp:ListItem>Male</asp:ListItem>
                                                <asp:ListItem>Female</asp:ListItem>
                                            </asp:RadioButtonList>
                                        </td>

                                        <td>Contact :</td>
                                        <td><asp:TextBox ID="txtContact" runat="server"></asp:TextBox></td>
                                    </tr>

                                    <tr>
                                        <td>Address :</td>
                                        <td><asp:TextBox ID="txtAddress" runat="server" TextMode="MultiLine"></asp:TextBox></td>

                                        <td>Email :</td>
                                        <td><asp:TextBox ID="txtEmail" runat="server"></asp:TextBox></td>
                                    </tr>

                                    <tr>
                                        <td>Hobbies :</td>
                                        <td>
                                            <asp:CheckBox ID="chkReading" runat="server" Text="Reading" />
                                            <asp:CheckBox ID="chkTravel" runat="server" Text="Travel" />
                                            <asp:CheckBox ID="chkSports" runat="server" Text="Sports" />
                                            <asp:CheckBox ID="chkMusic" runat="server" Text="Music" />
                                        </td>

                                        <td>State :</td>
                                        <td>
                                            <asp:DropDownList ID="ddlstate" runat="server">
                                                <asp:ListItem>Select</asp:ListItem>
                                                <asp:ListItem>Hyderabad</asp:ListItem>
                                                <asp:ListItem>Chennai</asp:ListItem>
                                                <asp:ListItem>Bangalore</asp:ListItem>
                                            </asp:DropDownList>
                                        </td>
                                    </tr>

                                    <tr>
                                        <td>Department :</td>
                                        <td>
                                            <asp:DropDownList ID="ddlDepartment" runat="server">
                                                <asp:ListItem>Select</asp:ListItem>
                                                <asp:ListItem>HR</asp:ListItem>
                                                <asp:ListItem>IT</asp:ListItem>
                                                <asp:ListItem>Testing</asp:ListItem>
                                            </asp:DropDownList>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td>PinCode :</td>
                                        <td><asp:TextBox ID="txtpincode" runat="server"></asp:TextBox></td>
                                    </tr>

                                    <tr>
                                        <td></td>
                                        <td colspan="3">
                                            <asp:Button ID="btncancel" runat="server" Text="Cancel"
                                                OnClientClick="closePopup(); return false;" />

                                            <asp:Button ID="btnSave" runat="server"
                                                Text="Save Employee"
                                                OnClick="btnSave_Click" />
                                        </td>
                                    </tr>

                                </table>

                            </asp:Panel>


                        </div> 

                    </div> 
                    
     
                 <div style="width:100%; display:flex; 
                       justify-content:flex-end; margin-bottom:10px;">

           <asp:Button ID="Button1" runat="server"
              Text="Clear All"
              OnClick="btnClearAll_Click" />

                 </div>
         <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False">
         
         <Columns>
             <asp:BoundField DataField="Id" HeaderText="ID" />
             <asp:BoundField DataField="Name" HeaderText="Name" />
             <asp:BoundField DataField="DateOfBirth" HeaderText="DOB" />
             <asp:BoundField DataField="Department" HeaderText="Department" />
         </Columns>
        </asp:GridView>
                </td>
            </tr>
        </table>

  

</form>
</body>
</html>