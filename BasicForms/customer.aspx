<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="customer.aspx.cs" Inherits="KumariCinemas.WebForm1" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Customer Management</title>
    <link href="BasicForms.css" rel="stylesheet" />
</head>
<body>
    <form id="form1" runat="server">

        <div class="page-wrap">

            <!-- BACK BUTTON -->
            <a class="btn-back" href="../Default.aspx">&#8592; Back to Dashboard</a>

            <!-- HEADER -->
            <div class="form-header">
                <h2>&#128100; Customer Management</h2>
                <p>View, Add, Edit and Delete Customers</p>
            </div>

            <!-- GRIDVIEW PANEL -->
            <div class="grid-panel">
                <div class="grid-panel-title">Customer List</div>

                <asp:GridView ID="GridView1" runat="server"
                    CssClass="gridview-style"
                    AutoGenerateColumns="False"
                    DataKeyNames="CUSTOMERID"
                    DataSourceID="SqlDataSource1"
                    OnSelectedIndexChanged="GridView1_SelectedIndexChanged">
                    <Columns>
                        <asp:CommandField ShowDeleteButton="True" ShowEditButton="True" />
                        <asp:BoundField DataField="CUSTOMERID"     HeaderText="CUSTOMERID"     ReadOnly="True" SortExpression="CUSTOMERID" />
                        <asp:BoundField DataField="CUSTOMERNAME"   HeaderText="CUSTOMERNAME"   SortExpression="CUSTOMERNAME" />
                        <asp:BoundField DataField="CUSTOMERPHONE"  HeaderText="CUSTOMERPHONE"  SortExpression="CUSTOMERPHONE" />
                        <asp:BoundField DataField="CUSTOMERADRESS" HeaderText="CUSTOMERADRESS" SortExpression="CUSTOMERADRESS" />
                    </Columns>
                </asp:GridView>

            </div>

            <!-- INSERT PANEL -->
            <div class="insert-panel">
                <div class="insert-panel-title">&#43; Add New Customer</div>

                <asp:FormView ID="FormView1" runat="server"
                    DataKeyNames="CUSTOMERID"
                    DataSourceID="SqlDataSource1">

                    <ItemTemplate>
                        <asp:LinkButton ID="NewButton" runat="server"
                            CausesValidation="False"
                            CommandName="New"
                            Text="+ Insert New Customer"
                            CssClass="btn-insert" />
                    </ItemTemplate>

                    <InsertItemTemplate>
                        <table class="insert-table">
                            <tr>
                                <td>Customer ID:</td>
                                <td><asp:TextBox ID="CUSTOMERIDTextBox" runat="server" Text='<%# Bind("CUSTOMERID") %>' CssClass="insert-input" /></td>
                            </tr>
                            <tr>
                                <td>Customer Name:</td>
                                <td><asp:TextBox ID="CUSTOMERNAMETextBox" runat="server" Text='<%# Bind("CUSTOMERNAME") %>' CssClass="insert-input" /></td>
                            </tr>
                            <tr>
                                <td>Customer Phone:</td>
                                <td><asp:TextBox ID="CUSTOMERPHONETextBox" runat="server" Text='<%# Bind("CUSTOMERPHONE") %>' CssClass="insert-input" /></td>
                            </tr>
                            <tr>
                                <td>Customer Address:</td>
                                <td><asp:TextBox ID="CUSTOMERADRESSTextBox" runat="server" Text='<%# Bind("CUSTOMERADRESS") %>' CssClass="insert-input" /></td>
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

            <!-- DATASOURCE -->
            <asp:SqlDataSource ID="SqlDataSource1" runat="server"
                ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
                ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>"
                SelectCommand="SELECT &quot;CUSTOMERID&quot;, &quot;CUSTOMERNAME&quot;, &quot;CUSTOMERPHONE&quot;, &quot;CUSTOMERADRESS&quot; FROM &quot;CUSTOMER&quot;"
                InsertCommand="INSERT INTO &quot;CUSTOMER&quot; (&quot;CUSTOMERID&quot;, &quot;CUSTOMERNAME&quot;, &quot;CUSTOMERPHONE&quot;, &quot;CUSTOMERADRESS&quot;) VALUES (:CUSTOMERID, :CUSTOMERNAME, :CUSTOMERPHONE, :CUSTOMERADRESS)"
                UpdateCommand="UPDATE &quot;CUSTOMER&quot; SET &quot;CUSTOMERNAME&quot; = :CUSTOMERNAME, &quot;CUSTOMERPHONE&quot; = :CUSTOMERPHONE, &quot;CUSTOMERADRESS&quot; = :CUSTOMERADRESS WHERE &quot;CUSTOMERID&quot; = :CUSTOMERID"
                DeleteCommand="DELETE FROM &quot;CUSTOMER&quot; WHERE &quot;CUSTOMERID&quot; = :CUSTOMERID"
                OnSelecting="SqlDataSource1_Selecting">
                <DeleteParameters>
                    <asp:Parameter Name="CUSTOMERID" Type="String" />
                </DeleteParameters>
                <InsertParameters>
                    <asp:Parameter Name="CUSTOMERID" Type="String" />
                    <asp:Parameter Name="CUSTOMERNAME" Type="String" />
                    <asp:Parameter Name="CUSTOMERPHONE" Type="String" />
                    <asp:Parameter Name="CUSTOMERADRESS" Type="String" />
                </InsertParameters>
                <UpdateParameters>
                    <asp:Parameter Name="CUSTOMERNAME" Type="String" />
                    <asp:Parameter Name="CUSTOMERPHONE" Type="String" />
                    <asp:Parameter Name="CUSTOMERADRESS" Type="String" />
                    <asp:Parameter Name="CUSTOMERID" Type="String" />
                </UpdateParameters>
            </asp:SqlDataSource>

        </div>
    </form>
</body>
</html>
