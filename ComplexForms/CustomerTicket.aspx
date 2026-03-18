<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="CustomerTicket.aspx.cs" Inherits="KumariCinemas.ComplexForms.CustomerTicket" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Customer Ticket Report</title>
    <link href="../BasicForms/BasicForms.css" rel="stylesheet" />
    <style>
        .filter-panel {
            background: #fff;
            border-radius: 8px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.08);
            padding: 20px 24px;
            margin-bottom: 20px;
            display: flex;
            align-items: center;
            gap: 16px;
            flex-wrap: wrap;
        }
        .filter-label { font-size: 13px; font-weight: 600; color: #2c3e50; }
        .filter-dropdown {
            padding: 8px 12px;
            border: 1px solid #ccc;
            border-radius: 5px;
            font-size: 13px;
            font-family: 'Segoe UI', Arial, sans-serif;
            min-width: 220px;
            outline: none;
        }
        .filter-dropdown:focus { border-color: #e50914; }
        .result-info { font-size: 12px; color: #888; margin-bottom: 10px; }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="page-wrap">

            <a class="btn-back" href="../Default.aspx">&#8592; Back to Dashboard</a>

            <div class="form-header">
                <h2>&#128100; Customer Ticket Report</h2>
                <p>View all tickets purchased by a customer in the last 6 months</p>
            </div>

            <!-- FILTER PANEL -->
            <div class="filter-panel">
                <span class="filter-label">Select Customer:</span>
                <asp:DropDownList ID="DropDownList1" runat="server"
                    AutoPostBack="True"
                    CssClass="filter-dropdown"
                    DataSourceID="SqlDataSource2"
                    DataTextField="CUSTOMERNAME"
                    DataValueField="CUSTOMERID">
                </asp:DropDownList>
            </div>

            <!-- GRIDVIEW PANEL -->
            <div class="grid-panel">
                <div class="grid-panel-title">&#127903; Ticket Details (Last 6 Months)</div>

                <asp:GridView ID="GridView1" runat="server"
                    CssClass="gridview-style"
                    AutoGenerateColumns="False"
                    DataKeyNames="TICKETID,BOOKINGID"
                    DataSourceID="SqlDataSource1"
                    EmptyDataText="No tickets found for this customer in the last 6 months.">
                    <Columns>
                        <%-- Customer Details --%>
                       <asp:BoundField DataField="CUSTOMERID"    HeaderText="Customer ID" />
                       <asp:BoundField DataField="CUSTOMERNAME"  HeaderText="Customer Name" />
                      <asp:BoundField DataField="CUSTOMERPHONE" HeaderText="Phone" />
                       <asp:BoundField DataField="CUSTOMERADRESS" HeaderText="Address" />
                        <asp:BoundField DataField="TICKETID"      HeaderText="Ticket ID"       ReadOnly="True" SortExpression="TICKETID" />
                        <asp:BoundField DataField="SEATNO"        HeaderText="Seat No"          SortExpression="SEATNO" />
                        <asp:BoundField DataField="TICKETSTATUS"  HeaderText="Ticket Status"    SortExpression="TICKETSTATUS" />
                        <asp:BoundField DataField="BOOKINGID"     HeaderText="Booking ID"       ReadOnly="True" SortExpression="BOOKINGID" />
                        <asp:BoundField DataField="BOOKINGDATE"   HeaderText="Booking Date"     SortExpression="BOOKINGDATE" DataFormatString="{0:dd/MM/yyyy}" />
                        <asp:BoundField DataField="TICKETPRICE"   HeaderText="Ticket Price(NPR)" SortExpression="TICKETPRICE" />
                        <asp:BoundField DataField="BOOKINGSTATUS" HeaderText="Booking Status"   SortExpression="BOOKINGSTATUS" />
                        
                    </Columns>
                </asp:GridView>
            </div>

            <!-- DATASOURCE 1: Main query -->
            <asp:SqlDataSource ID="SqlDataSource1" runat="server"
                ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
                ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>"
                SelectCommand="SELECT 
    C.CUSTOMERID,
    C.CUSTOMERNAME,
    C.CUSTOMERPHONE,
    C.CUSTOMERADRESS,
    T.TICKETID,
    T.SEATNO,
    T.TICKETSTATUS,
    B.BOOKINGID,
    B.BOOKINGDATE,
    B.TICKETPRICE,
    B.BOOKINGSTATUS
FROM TICKET T
JOIN TICSHOHALTHEMOVCUS TS ON T.TICKETID = TS.TICKETID
JOIN CUSTOMER C ON TS.CUSTOMERID = C.CUSTOMERID
JOIN BOOKING B ON T.BOOKINGID = B.BOOKINGID
WHERE C.CUSTOMERID = :CUSTOMERID
AND B.BOOKINGDATE &gt;= ADD_MONTHS(SYSDATE, -6)
ORDER BY B.BOOKINGDATE DESC" OnSelecting="SqlDataSource1_Selecting">
                <SelectParameters>
                    <asp:ControlParameter ControlID="DropDownList1" Name="CUSTOMERID" PropertyName="SelectedValue" />
                </SelectParameters>
            </asp:SqlDataSource>

            <!-- DATASOURCE 2: Customer dropdown -->
            <asp:SqlDataSource ID="SqlDataSource2" runat="server"
                ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
                ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>"
                SelectCommand="SELECT CUSTOMERID, CUSTOMERNAME FROM CUSTOMER ORDER BY CUSTOMERNAME">
            </asp:SqlDataSource>

        </div>
    </form>
</body>
</html>
