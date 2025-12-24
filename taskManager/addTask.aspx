<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="addTask.aspx.cs"
    Inherits="demo3.Amal9909.TaskManegeer"
    EnableEventValidation="false" ValidateRequest="false"%>
 

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
       <link rel="stylesheet" type="text/css" href="style.css" />
    <br />
    <br />

    <div>
        <table class="nav-justified">
        <tr>
            <td colspan="3" style="height: 101px">
                <asp:Label ID="lblOoutput" runat="server"></asp:Label>
            </td>
            <td style="height: 101px">
                </td>
        </tr>
        <tr>
            <td class="text-center" style="width: 298px; font-size: 18px;"><strong>task </strong>I<span style="font-weight: bold">D :</span></td>
            <td class="text-center" style="width: 298px">
                <asp:TextBox ID="txtTaskId" runat="server" style="margin-left: 196"></asp:TextBox>
            </td>
            <td class="text-center" style="width: 348px; font-size: 18px">
                <strong>Priority : </strong>
            </td>
            <td>
                <asp:DropDownList ID="ddlPriority" runat="server" OnSelectedIndexChanged="ddlPriority_SelectedIndexChanged">
                </asp:DropDownList>
            </td>
        </tr>
        <tr>
            <td class="text-center" style="width: 298px; font-size: 18px;">T<strong>ask Title :</strong></td>
            <td class="text-center" style="width: 298px">
                <asp:TextBox ID="txtTaskTitle" runat="server"></asp:TextBox>
            </td>
            <td class="text-center" style="width: 348px; font-size: 18px">
                <strong>Complete :</strong></td>
            <td>
                <asp:CheckBox ID="cblComplete" runat="server" OnCheckedChanged="cblComplete_CheckedChanged" />
            </td>
        </tr>
        <tr>
            <td class="text-center" style="width: 298px; font-size: 18px;"><strong>Task Description :</strong></td>
            <td class="text-center" style="width: 298px">
                <asp:TextBox ID="txtTaskDescription" runat="server" TextMode="MultiLine"></asp:TextBox>
            </td>
            <td class="text-center" style="width: 348px; font-size: 18px">
                <strong>Task Type :</strong></td>
            <td>
                <asp:RadioButtonList ID="rblTaskType" runat="server" OnSelectedIndexChanged="RadioButtonList1_SelectedIndexChanged" RepeatDirection="Horizontal">
                </asp:RadioButtonList>
            </td>
        </tr>
        <tr>
            <td class="text-center" style="width: 298px; height: 20px; font-size: 18px;"><strong>Date Due :</strong></td>
            <td class="text-center" style="width: 298px; height: 20px">
                <asp:TextBox ID="txtDate" runat="server" TextMode="Date"></asp:TextBox>
            </td>

            <td style="height: 20px; width: 348px;">
                &nbsp;</td>
            <td style="height: 20px">
                &nbsp;</td>
        </tr>
        <tr style="color: #99CCFF">
            <td class="text-center" style="width: 298px; height: 20px">&nbsp;</td>
            <td class="text-center" style="width: 298px; height: 20px">&nbsp;</td>
            <td style="height: 20px; width: 348px;">
                &nbsp;</td>
            <td style="height: 20px">
                &nbsp;</td>
        </tr>
        <tr>
    <td class="text-center" style="width: 298px; height: 42px;"><strong>&nbsp;</strong></td>
    <td class="text-center" style="width: 298px; height: 42px;">
        <asp:Button ID="btnSubmit" runat="server" Text="Submit" OnClick="btnSubmit_Click" CssClass="custom-button submit-button" />
    </td>
    <td style="height: 42px; width: 348px;">
        <asp:Button ID="btnUpdate" runat="server" Text="Update" OnClick="btnUpdate_Click" CssClass="custom-button update-button" />
    </td>
    <td style="height: 42px">
        <asp:Button ID="btnGetData" runat="server" Text="Get Data" OnClick="btnGetData_Click" CssClass="custom-button getdata-button" />
    </td>
</tr>

<tr>
    <td class="text-center" style="width: 298px; height: 42px;">&nbsp;</td>
    <td class="text-center" style="width: 298px; height: 42px;">
        <asp:Button ID="btnClear" runat="server" Text="Clear" OnClick="btnClear_Click" CssClass="custom-button clear-button" />
    </td>
    <td style="height: 42px; width: 348px;">
        <asp:Button ID="btnDelete" runat="server" Text="Delete" OnClick="btnDelete_Click" OnClientClick="return confirm('Are you Sure you want to Delete?')" CssClass="custom-button delete-button" />
    </td>
    <td style="height: 42px">
        <asp:Button ID="btnExoportToExcel" runat="server" OnClick="Button6_Click" Text="Export to Excel" CssClass="custom-button export-button" />
    </td>
</tr>
        <tr>
            <td style="width: 298px">&nbsp;</td>
            <td style="width: 298px">&nbsp;</td><br />
            <td style="width: 348px">
                &nbsp;</td>
            <td>
                &nbsp;</td><br />
        </tr>
        <tr>
            <td style="width: 298px" class="text-center">&nbsp;</td>
            <td style="width: 298px" class="text-center">&nbsp;</td>
            <td style="width: 348px">&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
    </table>
        <div>
            <asp:GridView ID="gvGetTaskInfo" runat="server" AutoGenerateColumns="False" DataKeyNames="TaskID" >
                <Columns>
                                                <asp:TemplateField ItemStyle-HorizontalAlign="Center" HeaderText="TaskID">
                                <ItemTemplate>
                                    <asp:LinkButton ID="lnkupdate" runat="server"  
                                        CommandArgument='<%# Bind("TaskID") %>' OnClick="populateForm_Click"
                                        Text='<%# Eval("TaskID")  %>'></asp:LinkButton>
                                </ItemTemplate>
                                <ItemStyle HorizontalAlign="left"></ItemStyle>
                            </asp:TemplateField>
                    <asp:BoundField DataField="taskTitle" HeaderText="taskTitle" SortExpression="taskTitle" />
                    <asp:BoundField DataField="taskDescription" HeaderText="taskDescription" SortExpression="taskDescription" />
                    <asp:BoundField DataField="DueDate" HeaderText="DueDate" SortExpression="DueDate" />
                    <asp:BoundField DataField="complete" HeaderText="complete" ReadOnly="True" SortExpression="complete" />
                    <asp:BoundField DataField="taskType" HeaderText="taskType" SortExpression="taskType" />
                    <asp:BoundField DataField="PriorityName" HeaderText="PriorityName" SortExpression="PriorityName" />
                </Columns>
            </asp:GridView>

        </div>
    </div>
    
</asp:Content>
