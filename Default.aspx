<%@ Page Title="Home" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="KumariCinemas._Default" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">


<style>
    body { background: #ecf0f1; font-family: 'Segoe UI', Arial, sans-serif; }
    .dashboard-header { background: #16213e; color: #fff; padding: 16px 24px; border-bottom: 3px solid #e50914; margin-bottom: 24px; border-radius: 6px; }
    .dashboard-header h2 { font-size: 20px; font-weight: 600; letter-spacing: 1px; }
    .dashboard-header p  { font-size: 12px; color: #aaa; margin-top: 3px; }
    .section-label { font-size: 11px; letter-spacing: 2px; text-transform: uppercase; color: #888; margin-bottom: 12px; margin-top: 10px; font-weight: 600; }
    .tiles-grid { display: grid; grid-template-columns: repeat(4, 1fr); gap: 16px; margin-bottom: 10px; }
    .complex-grid { display: grid; grid-template-columns: repeat(3, 1fr); gap: 16px; margin-bottom: 30px; }
    .tile { border-radius: 8px; color: #fff; overflow: hidden; box-shadow: 0 3px 10px rgba(0,0,0,0.15); transition: transform 0.2s, box-shadow 0.2s; text-decoration: none; display: block; }
    .tile:hover { transform: translateY(-4px); box-shadow: 0 8px 20px rgba(0,0,0,0.2); }
    .tile-body  { padding: 18px 20px 12px; }
    .tile-number { font-size: 40px; font-weight: 700; line-height: 1; color: #fff; }
    .tile-label  { font-size: 15px; font-weight: 600; margin-top: 6px; color: #fff; }
    .tile-sublabel { font-size: 11px; color: rgba(255,255,255,0.75); margin-top: 4px; }
    .tile-footer { display: block; text-align: center; padding: 9px; font-size: 12px; font-weight: 600; color: rgba(255,255,255,0.9); cursor: pointer; }
    .tile-footer:hover { background: rgba(0,0,0,0.2); }
    .t1 { background:#c0392b; } .t1 .tile-footer { background:#a93226; }
    .t2 { background:#1e8449; } .t2 .tile-footer { background:#196f3d; }
    .t3 { background:#1a5276; } .t3 .tile-footer { background:#154360; }
    .t4 { background:#7d3c98; } .t4 .tile-footer { background:#6c3483; }
    .t5 { background:#d35400; } .t5 .tile-footer { background:#ba4a00; }
    .t6 { background:#117a65; } .t6 .tile-footer { background:#0e6655; }
    .t7 { background:#1f618d; } .t7 .tile-footer { background:#1a5276; }
    .tc1 { background:#6c3483; } .tc1 .tile-footer { background:#5b2c6f; }
    .tc2 { background:#1a6b5e; } .tc2 .tile-footer { background:#0e6655; }
    .tc3 { background:#922b21; } .tc3 .tile-footer { background:#7b241c; }
    .section-title { text-align: center; font-size: 16px; letter-spacing: 4px; color: #2c3e50; margin-bottom: 20px; font-weight: 400; text-transform: uppercase; }
    .section-title::before, .section-title::after { content: ''; display: inline-block; width: 50px; height: 1px; background: #e50914; vertical-align: middle; margin: 0 12px; }
    .chart-panel { background: #fff; border-radius: 8px; padding: 20px 24px 18px; box-shadow: 0 2px 8px rgba(0,0,0,0.08); margin-bottom: 20px; }
    .chart-panel-title { font-size: 13px; font-weight: 700; color: #2c3e50; margin-bottom: 16px; padding-bottom: 10px; border-bottom: 2px solid #e50914; }
    .two-col { display: grid; grid-template-columns: 1fr 1fr; gap: 20px; margin-bottom: 20px; }
    .bar-chart-area { display: flex; align-items: flex-end; }
    .y-axis { display: flex; flex-direction: column-reverse; justify-content: space-between; height: 170px; font-size: 10px; color: #888; text-align: right; min-width: 28px; padding-right: 6px; padding-bottom: 2px; }
    .bars-wrap { flex: 1; display: flex; align-items: flex-end; height: 170px; border-left: 1px solid #ccc; border-bottom: 1px solid #ccc; padding: 8px 8px 0; gap: 8px; background: repeating-linear-gradient(to top, transparent, transparent 33px, #f5f5f5 33px, #f5f5f5 34px); }
    .bar-col { flex: 1; display: flex; flex-direction: column; align-items: center; justify-content: flex-end; height: 100%; }
    .bar-rect { width: 55%; border-radius: 3px 3px 0 0; }
    .bar-xlabel { font-size: 9px; color: #555; text-align: center; margin-top: 5px; line-height: 1.3; }
    .chart-legend { display: flex; gap: 12px; margin-top: 10px; font-size: 11px; color: #555; justify-content: flex-end; align-items: center; }
    .legend-sq { width: 14px; height: 12px; border-radius: 2px; display: inline-block; }
    .horiz-list { display: flex; flex-direction: column; gap: 11px; }
    .horiz-row  { display: flex; align-items: center; gap: 10px; }
    .horiz-lbl  { font-size: 11px; color: #444; width: 120px; flex-shrink: 0; }
    .horiz-track { flex: 1; height: 20px; background: #ecf0f1; border-radius: 3px; overflow: hidden; }
    .horiz-fill  { height: 100%; border-radius: 3px; }
    .horiz-pct   { font-size: 11px; font-weight: 700; width: 36px; text-align: right; }
    .pie-area { display: flex; align-items: center; gap: 20px; padding: 6px 0; }
    .pie { width: 120px; height: 120px; border-radius: 50%; flex-shrink: 0; box-shadow: 0 2px 8px rgba(0,0,0,0.15); background: conic-gradient(#e50914 0% 38%, #27ae60 38% 62%, #f39c12 62% 76%, #2980b9 76% 88%, #8e44ad 88% 100%); }
    .pie-legend { display: flex; flex-direction: column; gap: 6px; }
    .pie-item { display: flex; align-items: center; gap: 7px; font-size: 11px; color: #333; }
    .pie-dot  { width: 12px; height: 12px; border-radius: 3px; flex-shrink: 0; }
</style>

<!-- HEADER -->
<div class="dashboard-header">
    <h2>&#127909; &nbsp;Admin Dashboard</h2>
    <p>KumariCinemas Management System &nbsp;|&nbsp; CC6012NI Data &amp; Web Development</p>
</div>

<!-- BASIC FORMS TILES -->
<div class="section-label">&#128193; Basic Forms</div>
<div class="tiles-grid">
    <a class="tile t1" href="BasicForms/customer.aspx">
        <div class="tile-body">
            <div class="tile-number"><asp:Label ID="lblCustomerCount" runat="server" Text="0"></asp:Label></div>
            <div class="tile-label">Customers</div>
        </div>
        <div class="tile-footer">View Details &#10145;</div>
    </a>
    <a class="tile t2" href="BasicForms/Movie.aspx">
        <div class="tile-body">
            <div class="tile-number"><asp:Label ID="lblMovieCount" runat="server" Text="0"></asp:Label></div>
            <div class="tile-label">Movies</div>
        </div>
        <div class="tile-footer">View Details &#10145;</div>
    </a>
    <a class="tile t3" href="BasicForms/Theatre.aspx">
        <div class="tile-body">
            <div class="tile-number"><asp:Label ID="lblTheatreCount" runat="server" Text="0"></asp:Label></div>
            <div class="tile-label">Theatres</div>
        </div>
        <div class="tile-footer">View Details &#10145;</div>
    </a>
    <a class="tile t4" href="BasicForms/Hall.aspx">
        <div class="tile-body">
            <div class="tile-number"><asp:Label ID="lblHallCount" runat="server" Text="0"></asp:Label></div>
            <div class="tile-label">Halls</div>
        </div>
        <div class="tile-footer">View Details &#10145;</div>
    </a>
    <a class="tile t5" href="BasicForms/Show.aspx">
        <div class="tile-body">
            <div class="tile-number"><asp:Label ID="lblShowCount" runat="server" Text="0"></asp:Label></div>
            <div class="tile-label">Shows</div>
        </div>
        <div class="tile-footer">View Details &#10145;</div>
    </a>
    <a class="tile t6" href="BasicForms/Booking.aspx">
        <div class="tile-body">
            <div class="tile-number"><asp:Label ID="lblBookingCount" runat="server" Text="0"></asp:Label></div>
            <div class="tile-label">Bookings</div>
        </div>
        <div class="tile-footer">View Details &#10145;</div>
    </a>
    <a class="tile t7" href="BasicForms/Ticket.aspx">
        <div class="tile-body">
            <div class="tile-number"><asp:Label ID="lblTicketCount" runat="server" Text="0"></asp:Label></div>
            <div class="tile-label">Tickets</div>
        </div>
        <div class="tile-footer">View Details &#10145;</div>
    </a>
</div>

<!-- COMPLEX FORMS TILES -->
<div class="section-label">&#128202; Complex Forms</div>
<div class="complex-grid">
    <a class="tile tc1" href="ComplexForms/CustomerTicket.aspx">
        <div class="tile-body">
            <div class="tile-label">&#128100; Customer Ticket</div>
            <div class="tile-sublabel">Tickets bought by a customer in last 6 months</div>
        </div>
        <div class="tile-footer">Open Report &#10145;</div>
    </a>
    <a class="tile tc2" href="ComplexForms/TheatreMovie.aspx">
        <div class="tile-body">
            <div class="tile-label">&#127968; Theatre Movie</div>
            <div class="tile-sublabel">Movies and showtimes for a theatre</div>
        </div>
        <div class="tile-footer">Open Report &#10145;</div>
    </a>
    <a class="tile tc3" href="ComplexForms/OccupancyReport.aspx">
        <div class="tile-body">
            <div class="tile-label">&#127942; Occupancy Report</div>
            <div class="tile-sublabel">Top 3 theatres by seat occupancy for a movie</div>
        </div>
        <div class="tile-footer">Open Report &#10145;</div>
    </a>
</div>


<!-- DATA VISUALIZATION -->

<div class="section-title">Data Visualization</div>

<!-- Chart.js Bar Chart -->

<!-- Horizontal bar repeater -->
<div class="chart-panel">
    <div class="chart-panel-title">Ticket Status Distribution</div>
    <div class="horiz-list">
        <asp:Repeater ID="rptTicketStatus" runat="server">
            <ItemTemplate>
                <div class="horiz-row">
                    <div class="horiz-lbl"><%# Eval("TICKETSTATUS") %></div>
                    <div class="horiz-track">
                        <div class="horiz-fill"
                            style="width:<%# Eval("PERCENTAGE") %>%; background:<%# Eval("COLOR") %>;">
                        </div>
                    </div>
                    <div class="horiz-pct" style="color:<%# Eval("COLOR") %>;"><%# Eval("TOTALTICKETS") %></div>
                </div>
            </ItemTemplate>
        </asp:Repeater>
    </div>
</div>
    <!-- Shows Per Movie - Vertical Bar Chart -->
<div class="chart-panel">
    <div class="chart-panel-title">Number of Shows Per Movie</div>
    <div style="display:flex; align-items:flex-end; gap:16px; height:220px; padding:10px 10px 0; border-left:2px solid #ddd; border-bottom:2px solid #ddd; margin-bottom:8px;">
        <asp:Repeater ID="rptShowsBar" runat="server">
            <ItemTemplate>
                <div style="flex:1; display:flex; flex-direction:column; align-items:center; justify-content:flex-end; height:100%;">
                    <div style="font-size:12px; font-weight:700; color:#1a5276; margin-bottom:4px;"><%# Eval("TOTALSHOWS") %></div>
                    <div style='height:<%# Eval("PERCENTAGE") %>%; background:#1a5276; width:60%; border-radius:4px 4px 0 0; min-height:4px;'></div>
                    <div style="font-size:10px; color:#555; text-align:center; margin-top:6px; line-height:1.3;"><%# Eval("MOVIENAME") %></div>
                </div>
            </ItemTemplate>
        </asp:Repeater>
    </div>
    <div style="font-size:11px; color:#555; text-align:right; margin-top:4px;">
        <span style="display:inline-block; width:12px; height:12px; background:#1a5276; border-radius:2px; margin-right:4px;"></span> Number of Shows
    </div>
</div>
</div>

<script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
<script>
    var colors = ['#c0392b', '#1e8449', '#1a5276', '#7d3c98', '#d35400', '#117a65', '#1f618d', '#922b21'];
    if (typeof movieLabels !== 'undefined' && movieLabels.length > 0) {
        new Chart(document.getElementById('movieChart'), {
            type: 'bar',
            data: {
                labels: movieLabels,
                datasets: [{
                    label: 'Tickets Sold',
                    data: movieValues,
                    backgroundColor: movieLabels.map(function (_, i) {
                        return colors[i % colors.length];
                    }),
                    borderRadius: 5,
                    borderSkipped: false
                }]
            },
            options: {
                responsive: true,
                maintainAspectRatio: false,
                plugins: { legend: { display: false } },
                scales: {
                    x: { grid: { display: false }, ticks: { font: { size: 13 }, autoSkip: false, maxRotation: 20 } },
                    y: { beginAtZero: true, ticks: { stepSize: 1, font: { size: 12 } } }
                }
            }
        });
    } else {
        document.getElementById('movieChart').parentElement.innerHTML =
            '<p style="text-align:center;color:red;padding:20px;">DB Error — open F12 Console for details.</p>';
    }
</script>

</asp:Content>
