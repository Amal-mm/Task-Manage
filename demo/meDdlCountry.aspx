<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="meDdlCountry.aspx.cs" Inherits="Amal9909.demo.meDdlCountry" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div>
        Wekcome to my page!<br />
        <br />
        <asp:Label ID="lblOutput" runat="server" Text=""></asp:Label><br />
       <br /> <asp:DropDownList ID="ddlCountry" runat="server"></asp:DropDownList><br />
       <br /> <asp:Button ID="btnCountry" runat="server" Text="GetCountry" OnClick="btnCountry_Click" /><br /><br />

        <asp:Label ID="lblOut" runat="server" Text=""></asp:Label><br />
        <asp:CheckBoxList ID="cblCountry" runat="server" OnSelectedIndexChanged="cblCountry_SelectedIndexChanged1"> </asp:CheckBoxList><br /><br />
        <asp:Button ID="Button1" runat="server" Text="GetCountry" OnClick="cbtnCountry_Click" /><br /><br />

         <asp:Label ID="lblOu" runat="server" Text=""></asp:Label><br />
        <asp:RadioButtonList ID="rblCountry" runat="server" OnSelectedIndexChanged="rblCountry_SelectedIndexChanged"></asp:RadioButtonList>
        <asp:Button ID="Button2" runat="server" Text="GetCountry" OnClick="rcbtnCountry_Click" /><br /><br />

    </div>
</asp:Content>
