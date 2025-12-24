<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="contactWithUs.aspx.cs" Inherits="Amal9909.demo3.ContactWithUs" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <link rel="stylesheet" type="text/css" href="style.css" />
      <br /><br />      <br />
<br />
<br />
<br />
<br />
    <table border="0">
        <tr><td>    
            <br />
            <br />
            <br />
            <br />
            <asp:Label ID="lblMsg" runat="server" Text=""></asp:Label>    </td><td>  
                <br />
                <br />
            </td></tr>
        <tr>
            <td style="height: 26px; font-size: 20px;" class="text-center"><strong>From -Email</strong></td>
            <td style="height: 26px">
                <asp:TextBox ID="txtSenderEmail" runat="server" Height="16px" Width="450px"></asp:TextBox>
            </td>
        </tr>
        <tr>
            <td style="height: 26px; font-size: 20px;" class="text-center"><strong>Subject
            </strong>
            </td>
            <td style="height: 26px">
                <asp:TextBox ID="txtSubject" runat="server" Width="450px" OnLoad="lblOutputClear_txtSubject"></asp:TextBox>
            </td>
        </tr>
        <tr>
            <td class="text-center" style="font-size: 20px"><strong>File Attachments:</strong></td>
            <td>
               <asp:FileUpload ID="fuAttachment" runat="server"   Enabled="true"  
                   AllowMultiple="true" Width="449px" /></td>
        </tr>
        <tr>
            <td valign="top" class="text-center" style="font-size: 20px"><strong>Message
            </strong>
            </td>
            <td>
                <asp:TextBox ID="txtBody" runat="server" TextMode="MultiLine" Height="103px" 
                    Width="450px"></asp:TextBox>
            </td>
        </tr>
        <tr>
            <td valign="top">&nbsp;</td>
            <td>
             <asp:Button ID="btnSendMailViaMailMgr" runat="server" 
    OnClick="btnSendMailViaMailMgr_Click" CssClass="custom-button submit-button" Text="Send" />


             
            </td>
        </tr>
    </table>
</asp:Content>
