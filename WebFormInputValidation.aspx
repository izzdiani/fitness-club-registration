<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="WebFormInputValidation.aspx.cs" Inherits="WebApplicationInputValidation.WebForm1" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    </head>
<body>
    <form id="form1" runat="server">
        <div>
            <table style="width: 100%;">
                <tr>
                    <td colspan ="2"><h3>UniKL Fitness Club Registration</h3>&nbsp;</td>
                </tr>

                <tr>
                    <td>Name :</td>
                    <td>
                        <asp:TextBox ID="TextBox1" runat="server"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ControlToValidate="TextBox1" ErrorMessage="Name is required." ForeColor="Red"></asp:RequiredFieldValidator>
                    </td>
                </tr>

                <tr>
                    <td>Student ID :</td>
                    <td>
                        <asp:TextBox ID="TextBox2" runat="server" TextMode="Number"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ControlToValidate="TextBox2" ErrorMessage="Student ID is required" ForeColor="Red"></asp:RequiredFieldValidator>
                    </td>
                </tr>

                <tr>
                    <td>Email :</td>
                    <td>
                        <asp:TextBox ID="TextBox3" runat="server" TextMode="Email"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" ControlToValidate="TextBox3" ErrorMessage="Email is required." ForeColor="Red"></asp:RequiredFieldValidator>
                    </td>
                </tr>

                <tr>
                    <td>Date of Birth :</td>
                    <td>
                        <asp:TextBox ID="TextBox4" runat="server" TextMode="Date"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server" ControlToValidate="TextBox4" ErrorMessage="Date of birth is required." ForeColor="Red"></asp:RequiredFieldValidator>
                    </td>
                </tr>

                 <tr>
                    <td>Weight ( kg ) :</td>
                    <td>
                        <asp:TextBox ID="TextBox5" runat="server" TextMode="Number"></asp:TextBox>
                        <asp:RangeValidator ID="RangeValidator1" runat="server" ControlToValidate="TextBox5" ErrorMessage="Please insert weight between 40 - 150 kg." ForeColor="Red" MaximumValue="150" MinimumValue="40" Type="Integer"></asp:RangeValidator>
                    </td>
                </tr>

                 <tr>
                    <td>Height ( m ) :</td>
                    <td>
                        <asp:TextBox ID="TextBox6" runat="server" TextMode="Number"></asp:TextBox>
                        <asp:RangeValidator ID="RangeValidator2" runat="server" ControlToValidate="TextBox6" ErrorMessage="Please insert weight between 1.5 - 1.85 meter." ForeColor="Red" MaximumValue="1.85" MinimumValue="1.5"></asp:RangeValidator>
                     </td>
                </tr>

                <tr>
                    <td>Exercise days ( per week ) :</td>
                    <td>
                        <asp:TextBox ID="TextBox7" runat="server" TextMode="Number"></asp:TextBox>
                        <asp:RangeValidator ID="RangeValidator3" runat="server" ControlToValidate="TextBox7" ErrorMessage="Exercise days from 0 - 7." ForeColor="Red"></asp:RangeValidator>
                    </td>
                </tr>

                <tr>
                    <td>Fitness Level :</td>
                    <td>
                        <asp:TextBox ID="TextBox8" runat="server" TextMode="Range"></asp:TextBox>
                    </td>
                </tr>

                <tr>
                    <td>Reason for joining :</td>
                    <td>
                        <asp:TextBox ID="TextBox9" runat="server" TextMode="MultiLine"></asp:TextBox>
                    </td>
                </tr>

                <tr>
                    <td>&nbsp;</td>
                    <td>&nbsp;</td>
                </tr>

                <tr>
                    <td>Enter Password :</td>
                    <td>
                        <asp:TextBox ID="TextBox10" runat="server" TextMode="Password"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="RequiredFieldValidator5" runat="server" ControlToValidate="TextBox10" ErrorMessage="Password required. " ForeColor="Red"></asp:RequiredFieldValidator>
                        <asp:RegularExpressionValidator ID="RegularExpressionValidator1" runat="server" ControlToValidate="TextBox10" ErrorMessage="Password require uppercase , lowercase , number , special character and 8 - 16 characters." ForeColor="Red" ValidationExpression="^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[$@$!%*?&amp;amp;])[A-Za-z\d$@$!%*?&amp;amp;]{8,16} "></asp:RegularExpressionValidator>
                    </td>
                </tr>

                <tr>
                    <td>Re-enter password :</td>
                    <td>
                        <asp:TextBox ID="TextBox11" runat="server" TextMode="Password"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="RequiredFieldValidator6" runat="server" ControlToValidate="TextBox11" ErrorMessage="Please re-enter password." ForeColor="Red"></asp:RequiredFieldValidator>
                        <asp:CompareValidator ID="CompareValidator1" runat="server" ControlToCompare="TextBox10" ControlToValidate="TextBox11" ErrorMessage="Password does not match." ForeColor="Red"></asp:CompareValidator>
                    </td>
                </tr>

                 <tr>
                    <td>
                        <asp:Button ID="Button1" runat="server" Text="Register" />

                    </td>
                    <td>&nbsp;</td>
                </tr>
                
            </table>
        </div>
    </form>
</body>
</html>
