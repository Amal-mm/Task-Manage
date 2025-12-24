<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="DOTask.aspx.cs" Inherits="Amal9909.HW_Task.DOTask" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">


    <table class="nav-justified">
        <tr>
            <td class="text-center" style="height: 190px; width: 574px">
                <br />
                <br />
                <strong><span style="font-size: 30px">intern name</span></strong></td>
            <td id="txtinternName" class="text-center" style="height: 190px">
                <asp:TextBox ID="TextBox1" runat="server"></asp:TextBox>
                <br />
            </td>
        </tr>
        <tr>
            <td class="modal-sm" style="width: 574px">&nbsp;</td>
            <td class="text-center"><strong>
                <asp:Button ID="btnAddIntern" runat="server" Text="Add intern" />
                </strong></td>
        </tr>
        <tr>
            <td class="modal-sm" style="width: 574px">&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td class="modal-sm" style="width: 574px">&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
    </table>


</asp:Content>
