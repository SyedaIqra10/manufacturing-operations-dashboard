# Manufacturing Operations Dashboard

**Power BI | Power Query | DAX | SQL | Excel | Manufacturing Analytics**

This portfolio project demonstrates how synthetic manufacturing data can be transformed into reliable operational insights and management reporting.

The project is being developed by **Syeda Iqra Sajjad** as part of her preparation for Business Intelligence, Operations Analytics, Process Analysis, and Project Coordination roles in Sweden.

## Project status

**In progress — developed alongside Microsoft PL-300 preparation**

- [x] Define the business problem
- [x] Create a safe synthetic dataset
- [x] Define KPIs
- [x] Prepare SQL starter queries
- [x] Prepare DAX measure specifications
- [ ] Complete Power Query transformations
- [ ] Build the star-schema model
- [ ] Develop the Power BI report
- [ ] Validate all measures
- [ ] Add dashboard screenshots
- [ ] Publish findings and recommendations

## Business problem

Manufacturing managers need a consistent way to monitor production performance and identify where action is required.

The planned dashboard will help answer:

- Are production targets being achieved?
- Which production lines and shifts perform best?
- What are the main causes of downtime?
- Which products or lines have higher defect rates?
- How efficiently is energy being used?
- Which operational issues should management prioritize?

## Project objectives

1. Clean and validate operational data using Power Query.
2. Build a star-schema semantic model.
3. Create reusable DAX measures.
4. Develop an executive and operational Power BI dashboard.
5. Analyze production, downtime, quality, and energy performance.
6. Produce evidence-based recommendations.
7. Demonstrate both analytics and project-coordination skills.

## Dataset

The repository includes **360 synthetic production records** covering:

- 60 production dates
- Three production lines
- Day and night shifts
- Four product categories
- Four operator teams
- Downtime, quality, and energy information

The dataset is entirely synthetic and contains no confidential employer information.

## Planned data model

### Fact table

- `FactProduction`

### Dimension tables

- `DimDate`
- `DimLine`
- `DimShift`
- `DimProduct`
- `DimOperatorTeam`
- `DimDowntimeCause`

See [`docs/data_model.md`](docs/data_model.md).

## Core KPIs

- Total Planned Units
- Total Actual Units
- Target Achievement %
- Output Variance
- Total Downtime Minutes
- Defect Rate
- Good Units
- Yield %
- Energy per Good Unit
- Performance by line, shift, product, and date

See [`docs/kpi_dictionary.md`](docs/kpi_dictionary.md).

## Planned dashboard pages

### 1. Executive Overview

A management summary showing production, target achievement, downtime, quality, yield, and energy efficiency.

### 2. Production Analysis

Detailed analysis by production line, shift, product, and time period.

### 3. Downtime and Quality

Analysis of downtime causes, defect patterns, quality status, and improvement priorities.

See [`docs/dashboard_design.md`](docs/dashboard_design.md).

## Repository structure

```text
manufacturing-operations-dashboard/
├── data/
│   ├── manufacturing_operations_data.csv
│   └── data_dictionary.csv
├── dax/
│   └── measures.dax
├── docs/
│   ├── dashboard_design.md
│   ├── data_model.md
│   ├── kpi_dictionary.md
│   ├── power_query_log.md
│   ├── project_charter.md
│   ├── project_plan.md
│   ├── risk_register.md
│   └── stakeholder_register.md
├── images/
│   └── README.md
├── power-bi/
│   └── README.md
├── sql/
│   └── analysis_queries.sql
├── .gitignore
└── README.md
```

## Tools

- Microsoft Power BI Desktop
- Power Query
- DAX
- SQL
- Microsoft Excel
- GitHub

## Expected portfolio evidence

When completed, this repository will contain:

- A clean and documented dataset
- Power Query transformation evidence
- A star-schema model
- Tested DAX measures
- SQL analysis queries
- Dashboard screenshots
- Written findings and recommendations
- Project charter, project plan, risks, and stakeholder documentation

## Author

**Syeda Iqra Sajjad**

- GitHub: [@SyedaIqra10](https://github.com/SyedaIqra10)
- LinkedIn: [iqra-sajjad](https://www.linkedin.com/in/iqra-sajjad)
- Location: Haparanda, Sweden

## Data privacy

This project uses synthetic data only. No internal Northvolt information, confidential employer records, personal data, passwords, or private system screenshots are included.
