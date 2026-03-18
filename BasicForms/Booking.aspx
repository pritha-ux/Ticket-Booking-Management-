<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Booking.aspx.cs" Inherits="KumariCinemas.WebForm6" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Booking Management</title>
    <link href="BasicForms.css" rel="stylesheet" />
</head>
<body>
    <form id="form1" runat="server">
        <div class="page-wrap">

            <!-- BACK BUTTON -->
            <a class="btn-back" href="../Default.aspx">&#8592; Back to Dashboard</a>

            <!-- HEADER -->
            <div class="form-header">
                <h2>&#128203; Booking Management</h2>
                <p>View, Add, Edit and Delete Bookings</p>
            </div>

            <!-- GRIDVIEW PANEL -->
            <div class="grid-panel">
                <div class="grid-panel-title">Booking List</div>

                <asp:GridView ID="GridView1" runat="server"
                    CssClass="gridview-style"
                    AutoGenerateColumns="False"
                    DataKeyNames="BOOKINGID"
                    DataSourceID="SqlDataSource1">
                    <Columns>
                        <asp:CommandField ShowDeleteButton="True" ShowEditButton="True" />
                        <asp:BoundField DataField="BOOKINGID"     HeaderText="BOOKINGID"     ReadOnly="True" SortExpression="BOOKINGID" />
                        <asp:BoundField DataField="BOOKINGDATE"   HeaderText="BOOKINGDATE"   SortExpression="BOOKINGDATE" />
                        <asp:BoundField DataField="ISHOLIDAY"     HeaderText="ISHOLIDAY"     SortExpression="ISHOLIDAY" />
                        <asp:BoundField DataField="TICKETPRICE"   HeaderText="TICKETPRICE"   SortExpression="TICKETPRICE" />
                        <asp:BoundField DataField="BOOKINGSTATUS" HeaderText="BOOKINGSTATUS" SortExpression="BOOKINGSTATUS" />
                    </Columns>
                </asp:GridView>

            </div>

            <!-- INSERT PANEL -->
            <div class="insert-panel">
                <div class="insert-panel-title">&#43; Add New Booking</div>

                <asp:FormView ID="FormView1" runat="server"
                    DataKeyNames="BOOKINGID"
                    DataSourceID="SqlDataSource1">

                    <ItemTemplate>
                        <asp:LinkButton ID="NewButton" runat="server"
                            CausesValidation="False"
                            CommandName="New"
                            Text="+ Insert New Booking"
                            CssClass="btn-insert" />
                    </ItemTemplate>

                    <InsertItemTemplate>
                        <table class="insert-table">
                            <tr>
                                <td>Booking ID:</td>
                                <td><asp:TextBox ID="BOOKINGIDTextBox" runat="server" Text='<%# Bind("BOOKINGID") %>' CssClass="insert-input" /></td>
                            </tr>
                            <tr>
                                <td>Booking Date:</td>
                                <td><asp:TextBox ID="BOOKINGDATETextBox" runat="server" Text='<%# Bind("BOOKINGDATE") %>' CssClass="insert-input" /></td>
                            </tr>
                            <tr>
                                <td>Is Holiday:</td>
                                <td><asp:TextBox ID="ISHOLIDAYTextBox" runat="server" Text='<%# Bind("ISHOLIDAY") %>' CssClass="insert-input" /></td>
                            </tr>
                            <tr>
                                <td>Ticket Price:</td>
                                <td><asp:TextBox ID="TICKETPRICETextBox" runat="server" Text='<%# Bind("TICKETPRICE") %>' CssClass="insert-input" /></td>
                            </tr>
                            <tr>
                                <td>Booking Status:</td>
                                <td><asp:TextBox ID="BOOKINGSTATUSTextBox" runat="server" Text='<%# Bind("BOOKINGSTATUS") %>' CssClass="insert-input" /></td>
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
                SelectCommand="SELECT &quot;BOOKINGID&quot;, &quot;BOOKINGDATE&quot;, &quot;ISHOLIDAY&quot;, &quot;TICKETPRICE&quot;, &quot;BOOKINGSTATUS&quot; FROM &quot;BOOKING&quot;"
                InsertCommand="INSERT INTO &quot;BOOKING&quot; (&quot;BOOKINGID&quot;, &quot;BOOKINGDATE&quot;, &quot;ISHOLIDAY&quot;, &quot;TICKETPRICE&quot;, &quot;BOOKINGSTATUS&quot;) VALUES (:BOOKINGID, :BOOKINGDATE, :ISHOLIDAY, :TICKETPRICE, :BOOKINGSTATUS)"
                UpdateCommand="UPDATE &quot;BOOKING&quot; SET &quot;BOOKINGDATE&quot; = :BOOKINGDATE, &quot;ISHOLIDAY&quot; = :ISHOLIDAY, &quot;TICKETPRICE&quot; = :TICKETPRICE, &quot;BOOKINGSTATUS&quot; = :BOOKINGSTATUS WHERE &quot;BOOKINGID&quot; = :BOOKINGID"
                DeleteCommand="DELETE FROM &quot;BOOKING&quot; WHERE &quot;BOOKINGID&quot; = :BOOKINGID">
                <DeleteParameters>
                    <asp:Parameter Name="BOOKINGID" Type="String" />
                </DeleteParameters>
                <InsertParameters>
                    <asp:Parameter Name="BOOKINGID" Type="String" />
                    <asp:Parameter Name="BOOKINGDATE" Type="DateTime" />
                    <asp:Parameter Name="ISHOLIDAY" Type="String" />
                    <asp:Parameter Name="TICKETPRICE" Type="String" />
                    <asp:Parameter Name="BOOKINGSTATUS" Type="String" />
                </InsertParameters>
                <UpdateParameters>
                    <asp:Parameter Name="BOOKINGDATE" Type="DateTime" />
                    <asp:Parameter Name="ISHOLIDAY" Type="String" />
                    <asp:Parameter Name="TICKETPRICE" Type="String" />
                    <asp:Parameter Name="BOOKINGSTATUS" Type="String" />
                    <asp:Parameter Name="BOOKINGID" Type="String" />
                </UpdateParameters>
            </asp:SqlDataSource>

        </div>
    </form>
</body>
</html>
