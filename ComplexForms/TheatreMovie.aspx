<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="TheatreMovie.aspx.cs" Inherits="KumariCinemas.ComplexForms.TheatreMovie" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Theatre Movie Report</title>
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
                <h2>&#127968; Theatre Movie Report</h2>
                <p>View all movies and showtimes playing in a selected theatre</p>
            </div>

            <!-- FILTER PANEL -->
            <div class="filter-panel">
                <span class="filter-label">Select Theatre:</span>
                <asp:DropDownList ID="DropDownList1" runat="server"
                    AutoPostBack="True"
                    CssClass="filter-dropdown"
                    DataSourceID="SqlDataSource2"
                    DataTextField="THEATRENAME"
                    DataValueField="THEATREID">
                </asp:DropDownList>
            </div>

            <!-- GRIDVIEW PANEL -->
            <div class="grid-panel">
                <div class="grid-panel-title">&#127909; Movies and Showtimes</div>

                <asp:GridView ID="GridView1" runat="server"
                    CssClass="gridview-style"
                    AutoGenerateColumns="False"
                    DataSourceID="SqlDataSource1"
                    EmptyDataText="No movies found for this theatre.">
                    <Columns>
                        <asp:BoundField DataField="THEATRENAME"     HeaderText="Theatre Name" />
                        <asp:BoundField DataField="THEATRELOCATION" HeaderText="City/Location" />
                        <asp:BoundField DataField="THEATRECONTACT"  HeaderText="Contact" />
                        <asp:BoundField DataField="HALLNAME"        HeaderText="Hall Name" />
                        <asp:BoundField DataField="HALLCAPACITY"    HeaderText="Hall Capacity" />
                        <asp:BoundField DataField="HALLTYPE"        HeaderText="Hall Type" />
                        <asp:BoundField DataField="MOVIENAME"       HeaderText="Movie Name"     SortExpression="MOVIENAME" />
                        <asp:BoundField DataField="MOVIEGENRE"      HeaderText="Genre"          SortExpression="MOVIEGENRE" />
                        <asp:BoundField DataField="MOVIEDURATION"   HeaderText="Duration"       SortExpression="MOVIEDURATION" />
                        <asp:BoundField DataField="SHOWDATE"        HeaderText="Show Date"      SortExpression="SHOWDATE" DataFormatString="{0:dd/MM/yyyy}" />
                        <asp:BoundField DataField="SHOWTIME"        HeaderText="Show Time"      SortExpression="SHOWTIME" DataFormatString="{0:hh:mm tt}" />
                        <asp:BoundField DataField="SHOWTYPE"        HeaderText="Show Type"      SortExpression="SHOWTYPE" />
                     
                    </Columns>
                </asp:GridView>
            </div>

            <!-- DATASOURCE 1: Main query -->
            <asp:SqlDataSource ID="SqlDataSource1" runat="server"
                ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
                ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>"
                SelectCommand="SELECT DISTINCT 
    T.THEATRENAME,
    T.THEATRELOCATION,
    T.THEATRECONTACT,
    H.HALLNAME,
    H.HALLCAPACITY,
    H.HALLTYPE,
    M.MOVIENAME,
    M.MOVIEGENRE,
    M.MOVIEDURATION,
    S.SHOWDATE,
    S.SHOWTIME,
    S.SHOWTYPE
FROM THEATRE T
JOIN SHOWHALLTHEATREMOVIECUSTOMER SH ON T.THEATREID = SH.THEATREID
JOIN HALL H ON SH.HALLID = H.HALLID
JOIN MOVIE M ON SH.MOVIEID = M.MOVIEID
JOIN SHOW S ON SH.SHOWID = S.SHOWID
WHERE T.THEATREID = :THEATREID
ORDER BY S.SHOWDATE, S.SHOWTIME">
                <SelectParameters>
                    <asp:ControlParameter ControlID="DropDownList1" Name="THEATREID" PropertyName="SelectedValue" />
                </SelectParameters>
            </asp:SqlDataSource>

            <!-- DATASOURCE 2: Theatre dropdown -->
            <asp:SqlDataSource ID="SqlDataSource2" runat="server"
                ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
                ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>"
                SelectCommand="SELECT THEATREID, THEATRENAME FROM THEATRE ORDER BY THEATRENAME">
            </asp:SqlDataSource>

        </div>
    </form>
</body>
</html>
