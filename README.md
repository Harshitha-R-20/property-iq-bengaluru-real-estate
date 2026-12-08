# PROPERTY IQ — Bengaluru Real Estate Market Intelligence

**An end-to-end Python, SQL and Power BI portfolio case study of Bengaluru residential asking rents, sale prices, estimated gross rental yields, affordability and metro infrastructure.**

**Author:** Harshitha R · **Project:** December 2026 · **Stack:** Python · pandas · SciPy · SQLite · SQL · Power BI · Excel

> **Scope:** Descriptive and exploratory analysis. This project does not predict future prices, estimate causal metro effects or provide individualized investment advice. Property prices are **listing asking prices**, not verified transactions.

## AI companion app — Ask PropertyIQ

**[🌐 Launch Ask PropertyIQ](https://ask-propertyiq-ai.streamlit.app/)** · [View AI application source code](https://github.com/Harshitha-R-20/ask-propertyiq-ai-analytics)

Ask questions in plain English about the eight published locality-level aggregates. The companion Streamlit application uses Gemini text-to-SQL, read-only SQLite queries, explanatory summaries and interactive charts. The AI app is a separate demonstration using **public aggregate rows only**, not the original listing-level dataset. Gemini custom questions require the deployed app's API configuration and available model quota.

## Explore the complete PROPERTY IQ project

This portfolio project has two connected parts:

| Project | What it demonstrates | Open |
|---|---|---|
| **PROPERTY IQ — Market Analysis** | Python, SQL, Power BI, property-market analysis and estimated rental-yield insights | [Explore analysis](#dashboard) |
| **Ask PropertyIQ — AI Analytics App** | Gemini natural-language-to-SQL, SQLite, Streamlit, interactive charts and explainable results | [Launch live AI app](https://ask-propertyiq-ai.streamlit.app/) · [AI source code](https://github.com/Harshitha-R-20/ask-propertyiq-ai-analytics) |

**One project, two skill sets:** market research and business intelligence → an interactive AI analytics application built on approved, public locality-level aggregates.

## Dashboard

| Market overview | Rental market |
|---|---|
| ![Market overview](dashboard/screenshots/01_Market_Overview.png) | ![Rental market](dashboard/screenshots/02_Rental_Market_Analysis.png) |

| Rental yield | Growth and infrastructure |
|---|---|
| ![Rental yield](dashboard/screenshots/03_Rental_Yield_Analysis.png) | ![Growth and infrastructure](dashboard/screenshots/04_Growth_Infrastructure.png) |

**[View dashboard PDF](dashboard/Property_IQ_Dashboard.pdf)** · **[Executive summary](documentation/Executive_Summary.pdf)** · **[Technical methodology](documentation/Technical_Methodology.pdf)**

## Business question

**Which of the eight Bengaluru localities in the collected 2BHK listing sample show relatively attractive *estimated gross rental yields*, and how do their asking rents, capital-price levels and indicative metro corridor groupings compare?**

The analysis deliberately separates rental pricing, sale price per square foot and gross rental yield, then contextualizes the findings with historical benchmark data and metro records.

## Dataset and analytical scope

| Metric | Result |
|---|---:|
| Total collected property listings | **298** |
| Rentals / sales | **196 / 102** |
| Comparable built-up 2BHK listings | **251** (149 rentals + 102 sales) |
| Bengaluru localities | **8** |
| Final metro station-line-status records | **185** |
| Historical capital / rental benchmark rows | **42 / 27** |
| Executed SQL business queries | **16** |
| Interactive Power BI pages | **4** |

**Localities:** Indiranagar, Whitefield, Jayanagar, Electronic City, Marathahalli, Bellandur, Nagawara and Chandapura.

The comparable sample comprises two independent rental and sale snapshots; these are **not matched rental/sale records for the same apartments**. The dataset is non-random, and several locality-level subgroups are small.

## Findings

### 1. Top estimated area-adjusted rental yields cluster near 4%

| Locality | Area-adjusted gross yield | Absolute-median gross yield |
|---|---:|---:|
| Chandapura | **4.15%** | 4.06% |
| Whitefield | **4.03%** | 3.69% |
| Electronic City | **4.01%** | 4.99% |
| Indiranagar | 3.81% | 3.88% |
| Marathahalli | 3.74% | 3.87% |
| Nagawara | 3.66% | 3.89% |
| Jayanagar | 3.33% | 4.32% |
| Bellandur | **2.91%** | 2.76% |

Chandapura, Whitefield and Electronic City are within **0.14 percentage points** of one another on the area-adjusted measure. Bellandur is the lowest under both calculations. Electronic City leads under the alternative absolute-median calculation, showing why method choice matters.

- **Area-adjusted gross yield (%)** = `12 × locality median rent per sq ft ÷ locality median sale price per sq ft × 100`
- **Absolute-median gross yield (%)** = `12 × locality median monthly rent ÷ locality median sale price × 100`
- **Area-adjusted price-to-rent multiple (years)** = `100 ÷ area-adjusted yield (%)`

The median of the eight locality-level area-adjusted yields is **3.78%**. Estimated *gross* yields omit vacancy, taxes, maintenance, financing and transaction costs.

### 2. Most comparable rental listings fall into the ₹25K–₹60K monthly asking-rent range

- Sample median asking rent: **₹38,000/month**; median rent intensity: **₹33.48/sq ft/month**.
- **117/149 listings (78.52%)** are priced ₹25,000 to below ₹60,000/month.
- **117/149 listings (78.52%)** are semi-furnished, **30** fully furnished and **2** unfurnished. The repeated total of 117 is coincidental.
- Built-up area and rent have pooled **Pearson r = 0.431** and **Spearman ρ = 0.469** (n = 149). These are associations, not evidence that increasing area causes the observed rent difference.

### 3. Unit prices vary across the collected localities

Kruskal–Wallis tests find overall distributional differences in unit prices across localities:

| Metric | H statistic | p-value |
|---|---:|---:|
| Rent per sq ft (n = 149) | 69.56 | 1.82 × 10⁻¹² |
| Sale price per sq ft (n = 102) | 45.13 | 1.29 × 10⁻⁷ |

The tests do not determine which specific pairs of localities differ and do not establish population-level representativeness.

### 4. Metro comparisons are descriptive

| Indicative corridor group | Localities | Mean area-adjusted yield |
|---|---:|---:|
| Existing | 4 | 3.80% |
| Future | 3 | 3.44% |
| Nearby | 1 | 4.15% |
| Future excluding Bellandur (sensitivity check) | 2 | 3.70% |

The sensitivity check illustrates how much one low-yield locality can change a small group's average. Corridor classifications are **not measured property-to-metro distances**, and no causal metro effect is claimed.

## Technical workflow

```text
Property portal listing snapshot (private)
          ↓
Excel consolidation and source tracking
          ↓
Python cleaning / schema normalization / data-quality checks
          ↓
Comparable built-up 2BHK apartment samples
          ↓
EDA + statistical tests + rental yield estimates
          ↓
SQLite: 8 analytical tables + 1 locality view
          ↓
16 SQL business queries and Power BI reporting

Separate context inputs: historical market reports and metro station data
```

**Python:** Schema/category normalization, positive-value filters, per-locality 1.5 × IQR outlier **flagging** (not automatic deletion), derived price features, descriptive statistics, Kruskal–Wallis tests and Pearson/Spearman correlations.

**SQL:** CTEs, grouped aggregations, `INNER JOIN`, `NULLIF`, `CASE`, `DENSE_RANK`, `ROW_NUMBER`, `LAG`, windowed averages and an analytical view. Locality-level rents and sale prices are aggregated **before** joining, avoiding listing-level many-to-many row multiplication. All 16 standalone queries executed successfully in the project audit.

**Power BI:** Four pages covering market overview, rentals, investment yields and growth/infrastructure. The final metro analytical dataset contains **88 operational + 40 under-construction + 56 proposed + 1 review-required = 185 station-line-status records**, after deduplication from an earlier 187-record version. © OpenStreetMap contributors.

## Repository structure

```text
dashboard/
  screenshots/              # Four final dashboard pages
  Property_IQ_Dashboard.pdf
notebooks/                  # Colab notebooks (outputs removed)
sql/
  Bengaluru_Real_Estate_SQL_Queries.sql
data/
  aggregate_investment_summary.csv
  README.md
documentation/
  Executive_Summary.pdf
  Technical_Methodology.pdf
  Data_Dictionary.xlsx
  Sources_and_References.md
requirements.txt
README.md
.gitignore
```

### Read the documentation

- **[Executive summary](documentation/Executive_Summary.pdf)** — the business case, findings and recommendations.
- **[Technical methodology](documentation/Technical_Methodology.pdf)** — preprocessing, statistical methods, implementation and audit.
- **[Data dictionary](documentation/Data_Dictionary.xlsx)** — field definitions, calculation conventions and data-quality notes.
- **[Sources and references](documentation/Sources_and_References.md)** — source provenance, attribution and governance.

## Reproduction and data availability

The original 298 listing records, source URLs, intermediate property-level workbooks, SQLite database, third-party reports and editable PBIX are **not redistributed** in the public portfolio. The PBIX may contain embedded listing-level information. The sanitized notebooks retain the implementation but require appropriately licensed input data to run end-to-end. The complete workflow was audited at code/database level, but a fresh full notebook rerun on newly obtained data is not claimed.

1. Install dependencies from `requirements.txt` (the notebooks were developed in Google Colab).
2. Obtain authorized input files matching the schema in the data dictionary. The portal listing snapshot was assembled separately; the supplementary rental-history notebook does **not** generate it.
3. Execute collection and analysis notebooks with the corresponding local Excel inputs.
4. Generate SQLite tables/view from the analysis notebook before running the standalone SQL script.
5. Refresh the dashboard locally using the approved analytical exports.

## Sources and limitations

**Listing source composition:** Housing.com **217** records, NoBroker **76**, Magicbricks **5**. Housing.com supplies **187/196 rentals (95.4%)**; NoBroker supplies **72/102 sales (70.6%)**. This imbalance, non-random coverage, possible duplicate properties and unmatched units constrain comparisons.

**Historical benchmarks:** Cushman & Wakefield Q4 2025, Q1 2026 and Q3 2026. Q2 2026 is missing; reporting definitions and submarket boundaries are not fully consistent across periods. Dashboard Q3 2026 averages (**4.71% capital YoY** and **5.20% mid-segment rent YoY**) are **unweighted averages of reported benchmark rows**, not transaction-weighted citywide growth.

**Metro data:** OpenStreetMap/Overpass station records. Counts reflect deduplicated station-line-status combinations, not necessarily distinct physical stations. No property coordinates or exact property-to-metro distances were available. **© OpenStreetMap contributors** · [OpenStreetMap copyright](https://www.openstreetmap.org/copyright).

**Supplementary rent history:** Rentwise CSV snapshots form a separate contextual source, not the primary portal listing dataset.

The analysis is a **portfolio research project**, not a valuation, forecast or investment recommendation. See the [source register](documentation/Sources_and_References.md) for references and verification limits.

---

**Harshitha R** · Bengaluru, India · Data / Business Analytics Portfolio
