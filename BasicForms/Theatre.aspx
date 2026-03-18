<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Theatre.aspx.cs" Inherits="KumariCinemas.WebForm3" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Theatre Management</title>
    <link href="BasicForms.css" rel="stylesheet" />
</head>
<body>
    <form id="form1" runat="server">
        <div class="page-wrap">

            <a class="btn-back" href="../Default.aspx">&#8592; Back to Dashboard</a>

            <div class="form-header">
                <h2>&#127968; Theatre Management</h2>
                <p>View, Add, Edit and Delete Theatres</p>
            </div>

            <div class="grid-panel">
                <div class="grid-panel-title">Theatre List</div>

                <asp:GridView ID="GridView1" runat="server"
                    CssClass="gridview-style"
                    AutoGenerateColumns="False"
                    DataKeyNames="THEATREID"
                    DataSourceID="SqlDataSource1">
                    <Columns>
                        <asp:CommandField ShowDeleteButton="True" ShowEditButton="True" />
                        <asp:BoundField DataField="THEATRENAME"     HeaderText="THEATRENAME"     SortExpression="THEATRENAME" />
                        <asp:BoundField DataField="THEATREID"       HeaderText="THEATREID"       ReadOnly="True" SortExpression="THEATREID" />
                        <asp:BoundField DataField="THEATRELOCATION" HeaderText="THEATRELOCATION" SortExpression="THEATRELOCATION" />
                        <asp:BoundField DataField="THEATRECONTACT"  HeaderText="THEATRECONTACT"  SortExpression="THEATRECONTACT" />
                    </Columns>
                </asp:GridView>
            </div>

            <div class="insert-panel">
                <div class="insert-panel-title">&#43; Add New Theatre</div>

                <asp:FormView ID="FormView1" runat="server"
                    DataKeyNames="THEATREID"
                    DataSourceID="SqlDataSource1">

                    <ItemTemplate>
                        <asp:LinkButton ID="NewButton" runat="server" CausesValidation="False" CommandName="New" Text="+ Insert New Theatre" CssClass="btn-insert" />
                    </ItemTemplate>

                    <InsertItemTemplate>
                        <table class="insert-table">
                            <tr>
                                <td>Theatre Name:</td>
                                <td><asp:TextBox ID="THEATRENAMETextBox" runat="server" Text='<%# Bind("THEATRENAME") %>' CssClass="insert-input" /></td>
                            </tr>
                            <tr>
                                <td>Theatre ID:</td>
                                <td><asp:TextBox ID="THEATREIDTextBox" runat="server" Text='<%# Bind("THEATREID") %>' CssClass="insert-input" /></td>
                            </tr>
                            <tr>
                                <td>Theatre Location:</td>
                                <td><asp:TextBox ID="THEATRELOCATIONTextBox" runat="server" Text='<%# Bind("THEATRELOCATION") %>' CssClass="insert-input" /></td>
                            </tr>
                            <tr>
                                <td>Theatre Contact:</td>
                                <td><asp:TextBox ID="THEATRECONTACTTextBox" runat="server" Text='<%# Bind("THEATRECONTACT") %>' CssClass="insert-input" /></td>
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
                SelectCommand="SELECT &quot;THEATRENAME&quot;, &quot;THEATREID&quot;, &quot;THEATRELOCATION&quot;, &quot;THEATRECONTACT&quot; FROM &quot;THEATRE&quot;"
                InsertCommand="INSERT INTO &quot;THEATRE&quot; (&quot;THEATRENAME&quot;, &quot;THEATREID&quot;, &quot;THEATRELOCATION&quot;, &quot;THEATRECONTACT&quot;) VALUES (:THEATRENAME, :THEATREID, :THEATRELOCATION, :THEATRECONTACT)"
                UpdateCommand="UPDATE &quot;THEATRE&quot; SET &quot;THEATRENAME&quot; = :THEATRENAME, &quot;THEATRELOCATION&quot; = :THEATRELOCATION, &quot;THEATRECONTACT&quot; = :THEATRECONTACT WHERE &quot;THEATREID&quot; = :THEATREID"
                DeleteCommand="DELETE FROM &quot;THEATRE&quot; WHERE &quot;THEATREID&quot; = :THEATREID">
                <DeleteParameters>
                    <asp:Parameter Name="THEATREID" Type="String" />
                </DeleteParameters>
                <InsertParameters>
                    <asp:Parameter Name="THEATRENAME" Type="String" />
                    <asp:Parameter Name="THEATREID" Type="String" />
                    <asp:Parameter Name="THEATRELOCATION" Type="String" />
                    <asp:Parameter Name="THEATRECONTACT" Type="String" />
                </InsertParameters>
                <UpdateParameters>
                    <asp:Parameter Name="THEATRENAME" Type="String" />
                    <asp:Parameter Name="THEATRELOCATION" Type="String" />
                    <asp:Parameter Name="THEATRECONTACT" Type="String" />
                    <asp:Parameter Name="THEATREID" Type="String" />
                </UpdateParameters>
            </asp:SqlDataSource>

        </div>
    </form>
</body>
</html>
