# PROPERTY IQ --- Sources and References

Bengaluru Real Estate Market Intelligence \| December 2026 \| Final revision

## 1. Property listing sources

  ------------------------------------------------------------------------------------
  Platform        Rental records   Sale records   Total Website
  ------------- ---------------- -------------- ------- ------------------------------
  Housing.com                187             30     217 https://housing.com/

  NoBroker                     4             72      76 https://www.nobroker.in/

  Magicbricks                  5              0       5 https://www.magicbricks.com/

  Total                      196            102     298 
  ------------------------------------------------------------------------------------

Counts are based on the Source URL domains in the Rentals and Sales sheets of `Bengaluru_Real_Estate_Final_298_Records.xlsx`. Individual URLs are retained in the private master workbook. These are asking prices, not completed transactions. The non-random sample covers eight Bengaluru localities; comparative analysis uses 149 rental and 102 sale 2BHK apartments on a built-up area basis. Platform mix differs substantially between rentals and sales, which may introduce selection bias: Housing.com accounts for 187/196 rentals (95.4%), while NoBroker accounts for 72/102 sales (70.6%). Magicbricks contributes only five records (1.7% of the full sample). Listing availability and prices can change. Individual listings were not revalidated for this reference document.

## 2. Published market reports

Cushman & Wakefield, *MarketBeat: Bengaluru Residential*, reporting periods below. Publisher website: https://www.cushmanwakefield.com/en/india/insights . The exact report download URLs have not been independently verified; original filenames are retained for traceability.

  Period    Original source filename                             Pages
  --------- ---------------------------------------------------- -------
  Q4 2025   `india--bengaluru--residential-q4-2025-final_.pdf`   1--2
  Q1 2026   `india--bengaluru--residential-q1-2026_final.pdf`    1--2
  Q3 2026   `india--bengaluru--residential-mb-q3-2026.pdf`       1--2

Page 1 supports city metrics; page 2 supports capital and rental benchmark tables, as recorded in `Bengaluru_Historical_Market_Benchmarks.xlsx` (Capital values, Rental values, City metrics, Read me). Q2 2026 is unavailable. The workbook notes that Q4 and Q1 tables are identical as published, and that the East high-end upper rental figure printed as 310,,000 was interpreted as 310,000. The workbook also records a material basis change: Q4/Q1 capital values use carpet-area agreement values including charges; Q3 uses base rates excluding other charges, with area basis not explicitly stated. Do not interpret cross-period midpoint changes as like-for-like appreciation without reconciliation. Reported YoY metrics are separate from midpoint changes; dashboard KPIs are unweighted benchmark averages, not citywide transaction-weighted growth. Broad submarkets and segments are not identical to the eight listing localities. Original PDFs were not reopened for this document; these notes are sourced from the benchmark workbook.

## 3. Metro and infrastructure

-   OpenStreetMap contributors. OpenStreetMap geographic data: https://www.openstreetmap.org/ . Attribution and licensing: https://www.openstreetmap.org/copyright . OSM data is licensed under the Open Database License (ODbL); retain attribution and comply with applicable redistribution obligations.

-   `Bengaluru_Metro_Analytical.xlsx`, All Stations: 187 records, comprising 88 operational, 41 under construction, 57 proposed and 1 review required. Source field: OpenStreetMap. Status reference dates and verification flags are retained in the workbook; these are dataset records, not an independently verified official station census.

-   The analysis notebook (`03_Real_Estate_Analysis.ipynb`) deduplicates metro records using `station_name`, `metro_line` and `metro_status`. The final SQLite table `metro_stations` contains 185 records: 88 operational, 40 under construction, 56 proposed and one review required. The two future-status categories total 96, matching the dashboard. These are station records, not necessarily unique physical stations.

      Status                 Earlier workbook   Final SQLite table
      -------------------- ------------------ --------------------
      Operational                          88                   88
      Under construction                   41                   40
      Proposed                             57                   56
      Review required                       1                    1
      Total                               187                  185

-   Required map attribution: **© OpenStreetMap contributors** ([copyright and licence](https://www.openstreetmap.org/copyright)).

-   The collection notebook `01_Real_Estate_Data_Collection.ipynb` records the following Overpass API endpoints: https://overpass.kumi.systems/api/interpreter, https://overpass-api.de/api/interpreter and https://overpass.private.coffee/api/interpreter. These are recorded endpoints, not a claim that each returned data successfully or remains available.

-   Bangalore Metro Rail Corporation Limited (BMRCL), https://english.bmrc.co.in/ --- suggested official verification resource, not independently checked as a source for the recorded statuses.

-   Corridor access classifications are indicative locality-level categories. Listing coordinates and verified property-to-station distances are unavailable; no causal metro effect or distance-based premium is established.

## 4. Supplementary rental history

`Bengaluru_Rental_Market_Raw.xlsx` (Rental_History) and `Bengaluru_Rental_Market_Cleaned.xlsx` retain snapshot dates, locality, BHK, median asking rent, quartiles and listing counts. The collection notebook `02_Property_Data_Collection.ipynb` identifies Rentwise and records these CSV endpoints:

-   Rent index: https://rentwise.devshipit.com/data/rent-index.csv
-   Rent history: https://rentwise.devshipit.com/data/rent-history.csv

The endpoints are source-code evidence, not independently revalidated downloads. Provider methodology, coverage, licensing and representativeness have not been independently established. Treat this as supplementary rental history rather than an official long-term index. Do not redistribute the CSVs without checking applicable terms.

## 5. Internal analytical lineage

  ----------------------------------------------------------------------------------------------------------
  Artifact                                           Role
  -------------------------------------------------- -------------------------------------------------------
  `Bengaluru_Real_Estate_Final_298_Records.xlsx`     Consolidated listing and supporting data

  `Bengaluru_Real_Estate_Preprocessed.xlsx`          Cleaned and engineered listing data

  `Bengaluru_Real_Estate_EDA_Results.xlsx`           Descriptive summaries

  `Bengaluru_Real_Estate_Investment_Analysis.xlsx`   Yield estimates and statistical analysis

  `Bengaluru_Historical_Metro_Analysis.xlsx`         Historical and infrastructure analysis output

  `Bengaluru_SQL_Analysis_Results.xlsx`              SQL analytical outputs

  `Bengaluru_Real_Estate.db`                         SQLite analytical database: eight tables and one view

  `Bengaluru_Real_Estate_SQL_Queries.sql`            Sixteen business analysis queries

  `01_Real_Estate_Data_Collection.ipynb`             Metro and supporting data collection

  `02_Property_Data_Collection.ipynb`                Supplementary rental data collection

  `03_Real_Estate_Analysis.ipynb`                    Preprocessing, EDA and analytical workflow

  `Property_IQ_Dashboard.pbix`                       Power BI presentation and measures
  ----------------------------------------------------------------------------------------------------------

Internal outputs are derived project artifacts, not independent external evidence. See Technical_Methodology.pdf and Data_Dictionary.xlsx for definitions. Gross yields use unpaired asking-price medians and exclude costs, vacancy and taxes. The per-square-foot yield is 12 × median monthly rent per square foot / median sale price per square foot.

## 6. Software and methodological references

Reference documentation (not additional data sources):

-   SQLite window functions: https://www.sqlite.org/windowfunctions.html
-   SQLite WITH clause: https://www.sqlite.org/lang_with.html
-   NumPy: https://numpy.org/doc/
-   Matplotlib: https://matplotlib.org/stable/
-   pandas: https://pandas.pydata.org/docs/
-   SciPy statistical functions: https://docs.scipy.org/doc/scipy/reference/stats.html
-   Microsoft Power BI: https://learn.microsoft.com/en-us/power-bi/
-   Microsoft DAX: https://learn.microsoft.com/en-us/dax/
-   Google Colab: https://colab.research.google.com/

## 7. Public repository policy

Keep raw listing rows, original third-party PDFs and embedded listing-level data private unless redistribution is permitted. Prefer source links, original code reviewed for secrets and raw outputs, and permitted aggregated findings. Check publisher and platform terms before sharing extracted data. The SQLite database and PBIX may contain embedded listing rows; do not publish them without reviewing permissions and contents. Notebook outputs and SQL result workbooks may also expose listing-level information. Publish reviewed code, permitted aggregates, dashboard PDF/screenshots and documentation instead. Preserve OSM attribution on maps and comply with ODbL where applicable. No third-party endorsement is implied.

## 8. Verification scope

Reference inventory updated using the original references document, final listing workbook, three collection/analysis notebooks and SQLite database. The platform counts and final metro status counts were independently rechecked for this revision. The previous technical audit executed all 16 SQL queries successfully; the notebooks were inspected but not rerun end to end. Power BI report definitions were inspected in the earlier audit, but exact DAX expressions and model relationships were not independently extracted. Dashboard interaction testing was reported completed by the project author.

External websites, original report PDFs and live CSV/API endpoints were not independently reopened for this revision. Links are recorded source endpoints or general documentation entry points, not verified direct report download links. Historical report filenames, page references and pricing-basis caveats are retained from the earlier benchmark inventory. The consolidated workbook's Source index includes older provisional notes; current listing counts are based on actual Rentals and Sales rows.

## 9. Citation and interpretation conventions

-   Cite the original platform or publisher for source data, and PROPERTY IQ for derived calculations and visualizations.
-   Use the reporting period for historical benchmarks and retain collection dates where recorded; do not imply live market coverage.
-   Distinguish listing counts from demand, asking prices from transactions, and station records from unique physical stations.
-   Distinguish area-adjusted median-based yield, absolute-median yield and SQL mean-based yield. They are not interchangeable.
-   The final metro comparison is descriptive: existing corridors (four localities), future corridors (three), nearby corridor (one). Excluding Bellandur changes the future-corridor mean from 3.44% to 3.70%; this sensitivity check is not a causal estimate.
-   No third-party endorsement or investment performance guarantee is implied.
