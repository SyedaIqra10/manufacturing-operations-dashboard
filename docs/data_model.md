# Data Model Design

## Recommended schema

Use a star schema with one fact table and several dimension tables.

## FactProduction

Suggested columns:

- RecordID
- DateKey
- LineKey
- ShiftKey
- ProductKey
- OperatorTeamKey
- DowntimeCauseKey
- PlannedUnits
- ActualUnits
- DowntimeMinutes
- Defects
- EnergyKWh

## Dimensions

### DimDate

- Date
- Year
- Quarter
- Month Number
- Month Name
- Year-Month
- Week Number
- Day Name

### DimLine

- LineKey
- Line

### DimShift

- ShiftKey
- Shift

### DimProduct

- ProductKey
- Product

### DimOperatorTeam

- OperatorTeamKey
- OperatorTeam

### DimDowntimeCause

- DowntimeCauseKey
- DowntimeCause

## Relationships

Create one-to-many relationships from each dimension to `FactProduction`.

Recommended filter direction:

- Single direction from dimension to fact

## Modelling checks

- Dimension keys are unique.
- Fact keys match valid dimension values.
- Date table contains one row per date.
- Date table is marked as the model's date table.
- Technical key columns are hidden from report users.
- Measures are stored in a dedicated measures table if preferred.
