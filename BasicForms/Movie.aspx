<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Movie.aspx.cs" Inherits="KumariCinemas.WebForm2" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Movie Management</title>
    <link href="BasicForms.css" rel="stylesheet" />
</head>
<body>
    <form id="form1" runat="server">
        <div class="page-wrap">

            <a class="btn-back" href="../Default.aspx">&#8592; Back to Dashboard</a>

            <div class="form-header">
                <h2>&#127909; Movie Management</h2>
                <p>View, Add, Edit and Delete Movies</p>
            </div>

            <div class="grid-panel">
                <div class="grid-panel-title">Movie List</div>

                <asp:GridView ID="GridView1" runat="server"
                    CssClass="gridview-style"
                    AutoGenerateColumns="False"
                    DataKeyNames="MOVIEID"
                    DataSourceID="SqlDataSource1">
                    <Columns>
                        <asp:CommandField ShowDeleteButton="True" ShowEditButton="True" />
                        <asp:BoundField DataField="MOVIEID"       HeaderText="MOVIEID"       ReadOnly="True" SortExpression="MOVIEID" />
                        <asp:BoundField DataField="MOVIENAME"     HeaderText="MOVIENAME"     SortExpression="MOVIENAME" />
                        <asp:BoundField DataField="MOVIEGENRE"    HeaderText="MOVIEGENRE"    SortExpression="MOVIEGENRE" />
                        <asp:BoundField DataField="MOVIEDURATION" HeaderText="MOVIEDURATION" SortExpression="MOVIEDURATION" />
                    </Columns>
                </asp:GridView>
            </div>

            <div class="insert-panel">
                <div class="insert-panel-title">&#43; Add New Movie</div>

                <asp:FormView ID="FormView1" runat="server"
                    DataKeyNames="MOVIEID"
                    DataSourceID="SqlDataSource1">

                    <ItemTemplate>
                        <asp:LinkButton ID="NewButton" runat="server" CausesValidation="False" CommandName="New" Text="+ Insert New Movie" CssClass="btn-insert" />
                    </ItemTemplate>

                    <InsertItemTemplate>
                        <table class="insert-table">
                            <tr>
                                <td>Movie ID:</td>
                                <td><asp:TextBox ID="MOVIEIDTextBox" runat="server" Text='<%# Bind("MOVIEID") %>' CssClass="insert-input" /></td>
                            </tr>
                            <tr>
                                <td>Movie Name:</td>
                                <td><asp:TextBox ID="MOVIENAMETextBox" runat="server" Text='<%# Bind("MOVIENAME") %>' CssClass="insert-input" /></td>
                            </tr>
                            <tr>
                                <td>Movie Genre:</td>
                                <td><asp:TextBox ID="MOVIEGENRETextBox" runat="server" Text='<%# Bind("MOVIEGENRE") %>' CssClass="insert-input" /></td>
                            </tr>
                            <tr>
                                <td>Movie Duration:</td>
                                <td><asp:TextBox ID="MOVIEDURATIONTextBox" runat="server" Text='<%# Bind("MOVIEDURATION") %>' CssClass="insert-input" /></td>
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
                SelectCommand="SELECT &quot;MOVIEID&quot;, &quot;MOVIENAME&quot;, &quot;MOVIEGENRE&quot;, &quot;MOVIEDURATION&quot; FROM &quot;MOVIE&quot;"
                InsertCommand="INSERT INTO &quot;MOVIE&quot; (&quot;MOVIEID&quot;, &quot;MOVIENAME&quot;, &quot;MOVIEGENRE&quot;, &quot;MOVIEDURATION&quot;) VALUES (:MOVIEID, :MOVIENAME, :MOVIEGENRE, :MOVIEDURATION)"
                UpdateCommand="UPDATE &quot;MOVIE&quot; SET &quot;MOVIENAME&quot; = :MOVIENAME, &quot;MOVIEGENRE&quot; = :MOVIEGENRE, &quot;MOVIEDURATION&quot; = :MOVIEDURATION WHERE &quot;MOVIEID&quot; = :MOVIEID"
                DeleteCommand="DELETE FROM &quot;MOVIE&quot; WHERE &quot;MOVIEID&quot; = :MOVIEID">
                <DeleteParameters>
                    <asp:Parameter Name="MOVIEID" Type="String" />
                </DeleteParameters>
                <InsertParameters>
                    <asp:Parameter Name="MOVIEID" Type="String" />
                    <asp:Parameter Name="MOVIENAME" Type="String" />
                    <asp:Parameter Name="MOVIEGENRE" Type="String" />
                    <asp:Parameter Name="MOVIEDURATION" Type="String" />
                </InsertParameters>
                <UpdateParameters>
                    <asp:Parameter Name="MOVIENAME" Type="String" />
                    <asp:Parameter Name="MOVIEGENRE" Type="String" />
                    <asp:Parameter Name="MOVIEDURATION" Type="String" />
                    <asp:Parameter Name="MOVIEID" Type="String" />
                </UpdateParameters>
            </asp:SqlDataSource>

        </div>
    </form>
</body>
</html>
