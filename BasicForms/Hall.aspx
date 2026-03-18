<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Hall.aspx.cs" Inherits="KumariCinemas.WebForm4" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Hall Management</title>
    <link href="BasicForms.css" rel="stylesheet" />
</head>
<body>
    <form id="form1" runat="server">
        <div class="page-wrap">

            <a class="btn-back" href="../Default.aspx">&#8592; Back to Dashboard</a>

            <div class="form-header">
                <h2>&#127909; Hall Management</h2>
                <p>View, Add, Edit and Delete Halls</p>
            </div>

            <div class="grid-panel">
                <div class="grid-panel-title">Hall List</div>

                <asp:GridView ID="GridView1" runat="server"
                    CssClass="gridview-style"
                    AutoGenerateColumns="False"
                    DataKeyNames="HALLID"
                    DataSourceID="SqlDataSource1">
                    <Columns>
                        <asp:CommandField ShowDeleteButton="True" ShowEditButton="True" />
                        <asp:BoundField DataField="HALLID"       HeaderText="HALLID"       ReadOnly="True" SortExpression="HALLID" />
                        <asp:BoundField DataField="HALLNAME"     HeaderText="HALLNAME"     SortExpression="HALLNAME" />
                        <asp:BoundField DataField="HALLCAPACITY" HeaderText="HALLCAPACITY" SortExpression="HALLCAPACITY" />
                        <asp:BoundField DataField="HALLTYPE"     HeaderText="HALLTYPE"     SortExpression="HALLTYPE" />
                    </Columns>
                </asp:GridView>
            </div>

            <div class="insert-panel">
                <div class="insert-panel-title">&#43; Add New Hall</div>

                <asp:FormView ID="FormView1" runat="server"
                    DataKeyNames="HALLID"
                    DataSourceID="SqlDataSource1">

                    <ItemTemplate>
                        <asp:LinkButton ID="NewButton" runat="server" CausesValidation="False" CommandName="New" Text="+ Insert New Hall" CssClass="btn-insert" />
                    </ItemTemplate>

                    <InsertItemTemplate>
                        <table class="insert-table">
                            <tr>
                                <td>Hall ID:</td>
                                <td><asp:TextBox ID="HALLIDTextBox" runat="server" Text='<%# Bind("HALLID") %>' CssClass="insert-input" /></td>
                            </tr>
                            <tr>
                                <td>Hall Name:</td>
                                <td><asp:TextBox ID="HALLNAMETextBox" runat="server" Text='<%# Bind("HALLNAME") %>' CssClass="insert-input" /></td>
                            </tr>
                            <tr>
                                <td>Hall Capacity:</td>
                                <td><asp:TextBox ID="HALLCAPACITYTextBox" runat="server" Text='<%# Bind("HALLCAPACITY") %>' CssClass="insert-input" /></td>
                            </tr>
                            <tr>
                                <td>Hall Type:</td>
                                <td><asp:TextBox ID="HALLTYPETextBox" runat="server" Text='<%# Bind("HALLTYPE") %>' CssClass="insert-input" /></td>
                            </tr>
                            <tr>
                                <td></td>
                                <td>
                                    <asp:LinkButton ID="InsertButton" runat="server" CausesValidation="True" CommandName="Insert" Text="Insert" CssClass="btn-insert" />
                                    &nbsp;
                                    <asp:LinkButton ID="InsertCancelButton" runat="server" CausesValidation="False" CommandName="Cancel" Text="Cancel" CssClass="btn-cancel" />
                                </td>
                            </tr>
                        </table>
                    </InsertItemTemplate>

                </asp:FormView>
            </div>

            <asp:SqlDataSource ID="SqlDataSource1" runat="server"
                ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
                ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>"
                SelectCommand="SELECT &quot;HALLID&quot;, &quot;HALLNAME&quot;, &quot;HALLCAPACITY&quot;, &quot;HALLTYPE&quot; FROM &quot;HALL&quot;"
                InsertCommand="INSERT INTO &quot;HALL&quot; (&quot;HALLID&quot;, &quot;HALLNAME&quot;, &quot;HALLCAPACITY&quot;, &quot;HALLTYPE&quot;) VALUES (:HALLID, :HALLNAME, :HALLCAPACITY, :HALLTYPE)"
                UpdateCommand="UPDATE &quot;HALL&quot; SET &quot;HALLNAME&quot; = :HALLNAME, &quot;HALLCAPACITY&quot; = :HALLCAPACITY, &quot;HALLTYPE&quot; = :HALLTYPE WHERE &quot;HALLID&quot; = :HALLID"
                DeleteCommand="DELETE FROM &quot;HALL&quot; WHERE &quot;HALLID&quot; = :HALLID">
                <DeleteParameters>
                    <asp:Parameter Name="HALLID" Type="String" />
                </DeleteParameters>
                <InsertParameters>
                    <asp:Parameter Name="HALLID" Type="String" />
                    <asp:Parameter Name="HALLNAME" Type="String" />
                    <asp:Parameter Name="HALLCAPACITY" Type="String" />
                    <asp:Parameter Name="HALLTYPE" Type="String" />
                </InsertParameters>
                <UpdateParameters>
                    <asp:Parameter Name="HALLNAME" Type="String" />
                    <asp:Parameter Name="HALLCAPACITY" Type="String" />
                    <asp:Parameter Name="HALLTYPE" Type="String" />
                    <asp:Parameter Name="HALLID" Type="String" />
                </UpdateParameters>
            </asp:SqlDataSource>

        </div>
    </form>
</body>
</html>
