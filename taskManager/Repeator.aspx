<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Repeator.aspx.cs" Inherits="Amal9909.demo3.Repeator" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <link rel="stylesheet" type="text/css" href="style.css" />
    
  <br /><br />  <div class="container mt-5">
        <h2 class="text-center">&nbsp;</h2>
        <table class="nav-justified">
            <tr>
                <td class="text-center" style="height: 209px">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; <strong><span style="font-size: 30px">&nbsp;&nbsp;
                    <br />
                    <br />
                    <br />
                    Task by Repeator&nbsp;</span></strong></td>
            </tr>
            <tr>
                <td> <asp:Repeater ID="rptTasks" runat="server" OnItemCommand="rptTasks_ItemCommand">
            <HeaderTemplate><br /><br />
                <table class="table table-bordered text-center"><br /><br />
                    <thead class="thead-dark"><br /><br />
                        <tr><br /><br />
                            <th>Task ID</th>
                            <th>Title</th>
                            <th>Description</th>
                            <th>Priority</th>
                            <th>Due Date</th>
                        </tr>
                    </thead>
                    <tbody>
            </HeaderTemplate>
            <ItemTemplate>
                <tr>
                    <td><%# Eval("TaskID") %></td>
                    <td><%# Eval("TaskTitle") %></td>
                    <td><%# Eval("TaskDescription") %></td>
                    <td><%# Eval("PriorityName") %></td>
                    <td><%# Eval("DueDate", "{0:yyyy-MM-dd}") %></td>
                </tr>
            </ItemTemplate>
            <FooterTemplate>
                    </tbody>
                </table>
            </FooterTemplate>
        </asp:Repeater>
       
     
                </td>
            </tr>
        </table>
        <h2 class="text-center">&nbsp;</h2>
        <p class="text-center">&nbsp;</p>
        <p class="text-center"> &nbsp;</div>
</asp:Content>
