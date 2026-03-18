<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Ticket.aspx.cs" Inherits="KumariCinemas.WebForm7" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Ticket Management</title>
    <link href="BasicForms.css" rel="stylesheet" />
</head>
<body>
    <form id="form1" runat="server">
        <div class="page-wrap">

            <a class="btn-back" href="../Default.aspx">&#8592; Back to Dashboard</a>

            <div class="form-header">
                <h2>&#127903; Ticket Management</h2>
                <p>View, Add, Edit and Delete Tickets</p>
            </div>

            <!-- GRIDVIEW PANEL -->
            <div class="grid-panel">
                <div class="grid-panel-title">Ticket List</div>

                <asp:GridView ID="GridView1" runat="server"
                    CssClass="gridview-style"
                    AutoGenerateColumns="False"
                    DataKeyNames="TICKETID"
                    DataSourceID="SqlDataSource1">
                    <Columns>
                        <asp:CommandField ShowDeleteButton="True" ShowEditButton="True" />
                        <asp:BoundField DataField="TICKETID"     HeaderText="TICKETID"     ReadOnly="True" SortExpression="TICKETID" />
                        <asp:BoundField DataField="SEATNO"       HeaderText="SEATNO"       SortExpression="SEATNO" />
                        <asp:BoundField DataField="TICKETSTATUS" HeaderText="TICKETSTATUS" SortExpression="TICKETSTATUS" />
                        <asp:BoundField DataField="BOOKINGID"    HeaderText="BOOKINGID"    SortExpression="BOOKINGID" />
                    </Columns>
                </asp:GridView>
            </div>

            <!-- INSERT PANEL -->
            <div class="insert-panel">
                <div class="insert-panel-title">&#43; Add New Ticket</div>

                <asp:FormView ID="FormView1" runat="server"
                    DataKeyNames="TICKETID"
                    DataSourceID="SqlDataSource1">

                    <ItemTemplate>
                        <asp:LinkButton ID="NewButton" runat="server" CausesValidation="False" CommandName="New" Text="+ Insert New Ticket" CssClass="btn-insert" />
                    </ItemTemplate>

                    <InsertItemTemplate>
                        <table class="insert-table">
                            <tr>
                                <td>Ticket ID:</td>
                                <td><asp:TextBox ID="TICKETIDTextBox" runat="server" Text='<%# Bind("TICKETID") %>' CssClass="insert-input" /></td>
                            </tr>
                            <tr>
                                <td>Seat No:</td>
                                <td><asp:TextBox ID="SEATNOTextBox" runat="server" Text='<%# Bind("SEATNO") %>' CssClass="insert-input" /></td>
                            </tr>
                            <tr>
                                <td>Ticket Status:</td>
                                <td><asp:TextBox ID="TICKETSTATUSTextBox" runat="server" Text='<%# Bind("TICKETSTATUS") %>' CssClass="insert-input" /></td>
                            </tr>
                            <tr>
                                <td>Booking ID:</td>
                                <td>
                                    <%-- DropDownList for FK - BookingID from Booking table --%>
                                    <asp:DropDownList ID="DropDownList1" runat="server"
                                        DataSourceID="SqlDataSource2"
                                        DataTextField="BOOKINGID"
                                        DataValueField="BOOKINGID"
                                        SelectedValue='<%# Bind("BOOKINGID") %>'
                                        CssClass="insert-input">
                                    </asp:DropDownList>
                                    <asp:SqlDataSource ID="SqlDataSource2" runat="server"
                                        ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
                                        ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>"
                                        SelectCommand="SELECT &quot;BOOKINGID&quot;, &quot;TICKETPRICE&quot; FROM &quot;BOOKING&quot;">
                                    </asp:SqlDataSource>
                                </td>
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

                    <EditItemTemplate>
                        <table class="insert-table">
                            <tr>
                                <td>Ticket ID:</td>
                                <td><asp:Label ID="TICKETIDLabel1" runat="server" Text='<%# Eval("TICKETID") %>' /></td>
                            </tr>
                            <tr>
                                <td>Seat No:</td>
                                <td><asp:TextBox ID="SEATNOTextBox" runat="server" Text='<%# Bind("SEATNO") %>' CssClass="insert-input" /></td>
                            </tr>
                            <tr>
                                <td>Ticket Status:</td>
                                <td><asp:TextBox ID="TICKETSTATUSTextBox" runat="server" Text='<%# Bind("TICKETSTATUS") %>' CssClass="insert-input" /></td>
                            </tr>
                            <tr>
                                <td>Booking ID:</td>
                                <td><asp:TextBox ID="BOOKINGIDTextBox" runat="server" Text='<%# Bind("BOOKINGID") %>' CssClass="insert-input" /></td>
                            </tr>
                            <tr>
                                <td></td>
                                <td>
                                    <asp:LinkButton ID="UpdateButton" runat="server" CausesValidation="True" CommandName="Update" Text="Update" CssClass="btn-insert" />
                                    &nbsp;
                                    <asp:LinkButton ID="UpdateCancelButton" runat="server" CausesValidation="False" CommandName="Cancel" Text="Cancel" CssClass="btn-cancel" />
                                </td>
                            </tr>
                        </table>
                    </EditItemTemplate>

                </asp:FormView>
            </div>

            <!-- MAIN DATASOURCE -->
            <asp:SqlDataSource ID="SqlDataSource1" runat="server"
                ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
                ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>"
                SelectCommand="SELECT &quot;TICKETID&quot;, &quot;SEATNO&quot;, &quot;TICKETSTATUS&quot;, &quot;BOOKINGID&quot; FROM &quot;TICKET&quot;"
                InsertCommand="INSERT INTO &quot;TICKET&quot; (&quot;TICKETID&quot;, &quot;SEATNO&quot;, &quot;TICKETSTATUS&quot;, &quot;BOOKINGID&quot;) VALUES (:TICKETID, :SEATNO, :TICKETSTATUS, :BOOKINGID)"
                UpdateCommand="UPDATE &quot;TICKET&quot; SET &quot;SEATNO&quot; = :SEATNO, &quot;TICKETSTATUS&quot; = :TICKETSTATUS, &quot;BOOKINGID&quot; = :BOOKINGID WHERE &quot;TICKETID&quot; = :TICKETID"
                DeleteCommand="DELETE FROM &quot;TICKET&quot; WHERE &quot;TICKETID&quot; = :TICKETID">
                <DeleteParameters>
                    <asp:Parameter Name="TICKETID" Type="String" />
                </DeleteParameters>
                <InsertParameters>
                    <asp:Parameter Name="TICKETID" Type="String" />
                    <asp:Parameter Name="SEATNO" Type="String" />
                    <asp:Parameter Name="TICKETSTATUS" Type="String" />
                    <asp:Parameter Name="BOOKINGID" Type="String" />
                </InsertParameters>
                <UpdateParameters>
                    <asp:Parameter Name="SEATNO" Type="String" />
                    <asp:Parameter Name="TICKETSTATUS" Type="String" />
                    <asp:Parameter Name="BOOKINGID" Type="String" />
                    <asp:Parameter Name="TICKETID" Type="String" />
                </UpdateParameters>
            </asp:SqlDataSource>

        </div>
    </form>
</body>
</html>
