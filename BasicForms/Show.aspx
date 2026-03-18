<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="WebForm5.aspx.cs" Inherits="KumariCinemas.WebForm5" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Show Management</title>
    <link href="BasicForms.css" rel="stylesheet" />
</head>
<body>
    <form id="form1" runat="server">
        <div class="page-wrap">

            <a class="btn-back" href="../Default.aspx">&#8592; Back to Dashboard</a>

            <div class="form-header">
                <h2>&#128336; Show Management</h2>
                <p>View, Add, Edit and Delete Shows</p>
            </div>

            <div class="grid-panel">
                <div class="grid-panel-title">Show List</div>

                <asp:GridView ID="GridView1" runat="server"
                    CssClass="gridview-style"
                    AutoGenerateColumns="False"
                    DataKeyNames="SHOWID"
                    DataSourceID="SqlDataSource1">
                    <Columns>
                        <asp:CommandField ShowDeleteButton="True" ShowEditButton="True" />
                        <asp:BoundField DataField="SHOWID"   HeaderText="SHOWID"   ReadOnly="True" SortExpression="SHOWID" />
                        <asp:BoundField DataField="SHOWDATE" HeaderText="SHOWDATE" SortExpression="SHOWDATE" />
                        <asp:BoundField DataField="SHOWTYPE" HeaderText="SHOWTYPE" SortExpression="SHOWTYPE" />
                        <asp:BoundField DataField="SHOWTIME" HeaderText="SHOWTIME" SortExpression="SHOWTIME" />
                    </Columns>
                </asp:GridView>
            </div>

            <div class="insert-panel">
                <div class="insert-panel-title">&#43; Add New Show</div>

                <asp:FormView ID="FormView1" runat="server"
                    DataKeyNames="SHOWID"
                    DataSourceID="SqlDataSource1">

                    <ItemTemplate>
                        <asp:LinkButton ID="NewButton" runat="server" CausesValidation="False" CommandName="New" Text="+ Insert New Show" CssClass="btn-insert" />
                    </ItemTemplate>

                    <InsertItemTemplate>
                        <table class="insert-table">
                            <tr>
                                <td>Show ID:</td>
                                <td><asp:TextBox ID="SHOWIDTextBox" runat="server" Text='<%# Bind("SHOWID") %>' CssClass="insert-input" /></td>
                            </tr>
                            <tr>
                                <td>Show Date:</td>
                                <td><asp:TextBox ID="SHOWDATETextBox" runat="server" Text='<%# Bind("SHOWDATE") %>' CssClass="insert-input" /></td>
                            </tr>
                            <tr>
                                <td>Show Type:</td>
                                <td><asp:TextBox ID="SHOWTYPETextBox" runat="server" Text='<%# Bind("SHOWTYPE") %>' CssClass="insert-input" /></td>
                            </tr>
                            <tr>
                                <td>Show Time:</td>
                                <td><asp:TextBox ID="SHOWTIMETextBox" runat="server" Text='<%# Bind("SHOWTIME") %>' CssClass="insert-input" /></td>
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
                SelectCommand="SELECT &quot;SHOWID&quot;, &quot;SHOWDATE&quot;, &quot;SHOWTYPE&quot;, &quot;SHOWTIME&quot; FROM &quot;SHOW&quot;"
                InsertCommand="INSERT INTO &quot;SHOW&quot; (&quot;SHOWID&quot;, &quot;SHOWDATE&quot;, &quot;SHOWTYPE&quot;, &quot;SHOWTIME&quot;) VALUES (:SHOWID, :SHOWDATE, :SHOWTYPE, :SHOWTIME)"
                UpdateCommand="UPDATE &quot;SHOW&quot; SET &quot;SHOWDATE&quot; = :SHOWDATE, &quot;SHOWTYPE&quot; = :SHOWTYPE, &quot;SHOWTIME&quot; = :SHOWTIME WHERE &quot;SHOWID&quot; = :SHOWID"
                DeleteCommand="DELETE FROM &quot;SHOW&quot; WHERE &quot;SHOWID&quot; = :SHOWID">
                <DeleteParameters>
                    <asp:Parameter Name="SHOWID" Type="String" />
                </DeleteParameters>
                <InsertParameters>
                    <asp:Parameter Name="SHOWID" Type="String" />
                    <asp:Parameter Name="SHOWDATE" Type="DateTime" />
                    <asp:Parameter Name="SHOWTYPE" Type="String" />
                    <asp:Parameter Name="SHOWTIME" Type="DateTime" />
                </InsertParameters>
                <UpdateParameters>
                    <asp:Parameter Name="SHOWDATE" Type="DateTime" />
                    <asp:Parameter Name="SHOWTYPE" Type="String" />
                    <asp:Parameter Name="SHOWTIME" Type="DateTime" />
                    <asp:Parameter Name="SHOWID" Type="String" />
                </UpdateParameters>
            </asp:SqlDataSource>

        </div>
    </form>
</body>
</html>
