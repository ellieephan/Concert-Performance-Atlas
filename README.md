# Concert Performance Atlas

**Where and when are performances concentrated in this log?**

[Open the interactive dashboard](https://ellieephan.github.io/Concert-Performance-Atlas/) · [Download Excel](Dashboard.xlsx?raw=true) · [View summary data](summary.csv)

[![On the road — 878 logged shows](overview.svg)](https://ellieephan.github.io/Retail-Margin-Lab/studio.html#Concerts)

**[Explore all seven dashboards](https://ellieephan.github.io/Retail-Margin-Lab/studio.html#Concerts)** · Expand any comparison below to stay on GitHub.

<details>
<summary><b>All</b> · 878 logged shows</summary>

State | Shows | Songs | Songs per set
--- | ---: | ---: | ---:
OH | 570 | 7807 | 13.7
KY | 170 | 2212 | 13.01
TN | 91 | 990 | 10.88
IN | 24 | 429 | 17.88
LA | 7 | 84 | 12.0
CO | 5 | 66 | 13.2
IL | 5 | 90 | 18.0
MI | 2 | 46 | 23.0
NC | 2 | 43 | 21.5
MO | 1 | 23 | 23.0
NY | 1 | 24 | 24.0

51.4% of shows fell on Friday or Saturday. The log measures activity, not audience demand.

</details>

<details>
<summary><b>Midwest</b> · 602 logged shows</summary>

State | Shows | Songs | Songs per set
--- | ---: | ---: | ---:
OH | 570 | 7807 | 13.7
IN | 24 | 429 | 17.88
IL | 5 | 90 | 18.0
MI | 2 | 46 | 23.0
MO | 1 | 23 | 23.0

47.8% of shows fell on Friday or Saturday. The log measures activity, not audience demand.

</details>

<details>
<summary><b>Northeast</b> · 1 logged shows</summary>

State | Shows | Songs | Songs per set
--- | ---: | ---: | ---:
NY | 1 | 24 | 24.0

0.0% of shows fell on Friday or Saturday. The log measures activity, not audience demand.

</details>

<details>
<summary><b>Southeast</b> · 270 logged shows</summary>

State | Shows | Songs | Songs per set
--- | ---: | ---: | ---:
KY | 170 | 2212 | 13.01
TN | 91 | 990 | 10.88
LA | 7 | 84 | 12.0
NC | 2 | 43 | 21.5

58.5% of shows fell on Friday or Saturday. The log measures activity, not audience demand.

</details>

<details>
<summary><b>West</b> · 5 logged shows</summary>

State | Shows | Songs | Songs per set
--- | ---: | ---: | ---:
CO | 5 | 66 | 13.2

100.0% of shows fell on Friday or Saturday. The log measures activity, not audience demand.

</details>

Ohio accounted for **570 of 878 performances**. The log includes **11,814 songs** across 11 states. Friday and Saturday accounted for 451 entries. Use the map to see how strongly Ohio shapes the overall pattern before comparing regions.


## Explore the data

Each artist entry counts as one performance. Several artists can appear on the same day. Friday and Saturday follow the assignment’s weekend definition. Coverage varies by year and the log ends on January 17, 2026.

Use the web filters to compare selections and download the visible breakdown. In Excel 365, choose a **region** in **Dashboard B5**. SUMIFS calculates the totals and XLOOKUP displays the selection label. The chart tracks performances by state. The workbook opens without macros.

## Optional Excel automation

The source files below are separate from the .xlsx workbook. They have been reviewed as text and have not been run in desktop Excel.

1. Open a copy of Dashboard.xlsx in Excel for Windows with Power Query. Save as an Excel Macro-Enabled Workbook (.xlsm).
2. Review [PortfolioReport.bas](PortfolioReport.bas). In the VBA editor, import the module into this copy. Run **BuildReport** once. It creates a local Power Query and a PivotTable on the Analysis sheet. No external data source is required.
3. Change values in the existing SourceData rows without resizing the table. Run **RefreshReport** to update the query and pivot. They cover all rows. Dashboard B5 filters only the dashboard.
4. Run **ExportDashboard** to choose a PDF destination for the current view.

For a macro-free query, paste [Summary.pq](Summary.pq) into a blank query’s Advanced Editor and load it to a new sheet. Records = Performances, Measure = Songs, Eligible = Fri or Sat. Ratios use summed counts.

## Project credit

I used two PivotTables in the original assignment to summarize songs by region and weekday and the distribution of performances by month and year. This portfolio edition adds a state tile map and a filterable Excel report.

Yen (Ellie) Phan • Individual Assignment 3
