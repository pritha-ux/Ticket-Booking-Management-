<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="OccupancyReport.aspx.cs" Inherits="KumariCinemas.ComplexForms.OccupancyReport" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Occupancy Report</title>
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
        .note-box {
            background: #fef9e7;
            border: 1px solid #f39c12;
            border-radius: 6px;
            padding: 10px 16px;
            font-size: 12px;
            color: #7d6608;
            margin-bottom: 14px;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="page-wrap">

            <a class="btn-back" href="../Default.aspx">&#8592; Back to Dashboard</a>

            <div class="form-header">
                <h2>&#128202; Movie Theatre Occupancy Report</h2>
                <p>Top 3 theatres with maximum seat occupancy for a selected movie (paid tickets only)</p>
            </div>

            <!-- FILTER PANEL -->
            <div class="filter-panel">
                <span class="filter-label">Select Movie:</span>
                <asp:DropDownList ID="DropDownList1" runat="server"
                    AutoPostBack="True"
                    CssClass="filter-dropdown"
                    DataSourceID="SqlDataSource2"
                    DataTextField="MOVIENAME"
                    DataValueField="MOVIEID">
                </asp:DropDownList>
            </div>

            <!-- GRIDVIEW PANEL -->
            <div class="grid-panel">
                <div class="grid-panel-title">&#127942; Top 3 Theatres by Seat Occupancy</div>
                <div class="note-box">&#9432; Only <strong>PAID</strong> tickets are counted towards occupancy percentage.</div>

                <asp:GridView ID="GridView1" runat="server"
                    CssClass="gridview-style"
                    AutoGenerateColumns="False"
                    DataSourceID="SqlDataSource1"
                    EmptyDataText="No occupancy data found for this movie.">
                    <Columns>
                        <asp:BoundField DataField="POSITION"      HeaderText="Rank" />
                        <asp:BoundField DataField="THEATRENAME"    HeaderText="Theatre Name" />
                        <asp:BoundField DataField="THEATRELOCATION" HeaderText="Location" />
                        <asp:BoundField DataField="HALLID"          HeaderText="Hall ID" />
                         <asp:BoundField DataField="HALLNAME"       HeaderText="Hall Name" />
                        <asp:BoundField DataField="HALLCAPACITY"   HeaderText="Total Seats" />
                        <asp:BoundField DataField="PAID_TICKETS"   HeaderText="Paid Tickets" />
                        <asp:BoundField DataField="OCCUPANCY_PCT"  HeaderText="Occupancy %" DataFormatString="{0:F2}%" />
                    </Columns>
                </asp:GridView>
            </div>

            <!-- DATASOURCE 1: Main occupancy query -->
            <asp:SqlDataSource ID="SqlDataSource1" runat="server"
                ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
                ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>"
                SelectCommand="SELECT * FROM (
    SELECT ROWNUM AS POSITION, THEATRENAME, THEATRELOCATION, HALLID, HALLNAME, HALLCAPACITY, PAID_TICKETS, 
    ROUND((PAID_TICKETS / HALLCAPACITY) * 100, 2) AS OCCUPANCY_PCT 
    FROM (
        SELECT T.THEATRENAME, T.THEATRELOCATION, H.HALLID, H.HALLNAME, H.HALLCAPACITY, COUNT(TK.TICKETID) AS PAID_TICKETS 
        FROM THEATRE T 
        JOIN TICSHOHALTHEMOVCUS TS ON T.THEATREID = TS.THEATREID 
        JOIN MOVIE M ON TS.MOVIEID = M.MOVIEID 
        JOIN HALL H ON TS.HALLID = H.HALLID 
        JOIN TICKET TK ON TS.TICKETID = TK.TICKETID 
        WHERE M.MOVIEID = :MOVIEID 
        AND UPPER(TK.TICKETSTATUS) = 'PAID' 
        GROUP BY T.THEATRENAME, T.THEATRELOCATION, H.HALLID, H.HALLNAME, H.HALLCAPACITY
        ORDER BY (COUNT(TK.TICKETID) / H.HALLCAPACITY) DESC
    )
) 
WHERE ROWNUM &lt;= 3
ORDER BY POSITION ASC">
                <SelectParameters>
                    <asp:ControlParameter ControlID="DropDownList1" Name="MOVIEID" PropertyName="SelectedValue" />
                </SelectParameters>
            </asp:SqlDataSource>

            <!-- DATASOURCE 2: Movie dropdown -->
            <asp:SqlDataSource ID="SqlDataSource2" runat="server"
                ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
                ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>"
                SelectCommand="SELECT MOVIEID, MOVIENAME FROM MOVIE ORDER BY MOVIENAME">
            </asp:SqlDataSource>

        </div>
    </form>
</body>
</html>
