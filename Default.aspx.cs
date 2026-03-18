using System;
using System.Web.UI;
using System.Data;
using System.Data.OleDb;
using System.Text;

namespace KumariCinemas
{
    public partial class _Default : Page
    {
        string connStr = "Provider=OraOLEDB.Oracle;Data Source=localhost:1521/xe;User Id=pritha;Password=thapa;";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadCounts();
                LoadShowsVisualization();
                LoadTicketStatusVisualization();
            }
        }

        private void LoadCounts()
        {
            try
            {
                using (OleDbConnection conn = new OleDbConnection(connStr))
                {
                    conn.Open();
                    lblCustomerCount.Text = GetCount(conn, "SELECT COUNT(*) FROM CUSTOMER");
                    lblMovieCount.Text = GetCount(conn, "SELECT COUNT(*) FROM MOVIE");
                    lblTheatreCount.Text = GetCount(conn, "SELECT COUNT(*) FROM THEATRE");
                    lblHallCount.Text = GetCount(conn, "SELECT COUNT(*) FROM HALL");
                    lblShowCount.Text = GetCount(conn, "SELECT COUNT(*) FROM \"SHOW\"");
                    lblBookingCount.Text = GetCount(conn, "SELECT COUNT(*) FROM BOOKING");
                    lblTicketCount.Text = GetCount(conn, "SELECT COUNT(*) FROM TICKET");
                }
            }
            catch
            {
                lblCustomerCount.Text = lblMovieCount.Text = lblTheatreCount.Text =
                lblHallCount.Text = lblShowCount.Text = lblBookingCount.Text = lblTicketCount.Text = "0";
            }
        }

        private string GetCount(OleDbConnection conn, string query)
        {
            using (OleDbCommand cmd = new OleDbCommand(query, conn))
            {
                object result = cmd.ExecuteScalar();
                return result != null ? result.ToString() : "0";
            }
        }



        private void LoadShowsVisualization()
        {
            try
            {
                using (OleDbConnection conn = new OleDbConnection(connStr))
                {
                    conn.Open();
                    string query = @"SELECT m.MovieName, COUNT(s.ShowId) AS TotalShows
                             FROM Movie m
                             JOIN TICSHOHALTHEMOVCUS ts ON m.MovieId = ts.MovieId
                             JOIN ""SHOW"" s ON ts.ShowId = s.ShowId
                             GROUP BY m.MovieName
                             ORDER BY COUNT(s.ShowId) DESC";

                    OleDbCommand cmd = new OleDbCommand(query, conn);
                    OleDbDataAdapter da = new OleDbDataAdapter(cmd);
                    DataTable dt = new DataTable();
                    da.Fill(dt);

                    int max = 1;
                    foreach (DataRow row in dt.Rows)
                    {
                        int val = Convert.ToInt32(row["TOTALSHOWS"]);
                        if (val > max) max = val;
                    }
                    dt.Columns.Add("Percentage");
                    foreach (DataRow row in dt.Rows)
                    {
                        int val = Convert.ToInt32(row["TOTALSHOWS"]);
                        row["Percentage"] = (val * 100) / max;
                    }

                    rptShowsBar.DataSource = dt;
                    rptShowsBar.DataBind();
                }
            }
            catch (Exception ex)
            {
                Response.Write("<div style='background:red;color:white;padding:8px;'>Shows Chart Error: " + ex.Message + "</div>");
            }
        }


private void LoadTicketStatusVisualization()
        {
            try
            {
                using (OleDbConnection conn = new OleDbConnection(connStr))
                {
                    conn.Open();
                    string query = @"SELECT TicketStatus, COUNT(TicketId) AS TotalTickets
                             FROM Ticket
                             GROUP BY TicketStatus
                             ORDER BY COUNT(TicketId) DESC";

                    OleDbCommand cmd = new OleDbCommand(query, conn);
                    OleDbDataAdapter da = new OleDbDataAdapter(cmd);
                    DataTable dt = new DataTable();
                    da.Fill(dt);

                    // Find max for percentage
                    int max = 1;
                    foreach (DataRow row in dt.Rows)
                    {
                        int val = Convert.ToInt32(row["TOTALTICKETS"]);
                        if (val > max) max = val;
                    }

                    // Add Percentage and Color columns
                    dt.Columns.Add("Percentage");
                    dt.Columns.Add("Color");

                    string[] colors = { "#c0392b", "#1e8449", "#1a5276", "#7d3c98", "#d35400" };
                    int i = 0;
                    foreach (DataRow row in dt.Rows)
                    {
                        int val = Convert.ToInt32(row["TOTALTICKETS"]);
                        row["Percentage"] = (val * 100) / max;
                        row["Color"] = colors[i % colors.Length];
                        i++;
                    }

                    rptTicketStatus.DataSource = dt;
                    rptTicketStatus.DataBind();
                }
            }
            catch (Exception ex)
            {
                Response.Write("<div style='background:red;color:white;padding:8px;'>Ticket Status Error: " + ex.Message + "</div>");
            }
        }
    }
  }

