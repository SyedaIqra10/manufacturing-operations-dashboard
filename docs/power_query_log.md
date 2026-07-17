# Power Query Transformation Log

Complete this file while preparing the data.

| Step | Transformation | Reason | Validation performed |
|---|---|---|---|
| 1 | Import CSV using UTF-8 | Preserve text correctly | Confirmed row and column counts |
| 2 | Promote headers | Use first row as field names | Checked all expected fields |
| 3 | Set data types | Enable correct calculations | Reviewed date and numeric columns |
| 4 | Inspect nulls and errors | Identify data-quality issues | Record findings here |
| 5 | Standardize text values | Avoid duplicate categories | Review line, shift, product, and cause fields |
| 6 | Create dimension-reference queries | Support star schema | Confirm unique dimension values |
| 7 | Create date table | Enable time analysis | Confirm continuous date range |
| 8 | Load final model tables | Improve model clarity | Disable load for staging queries if appropriate |

## Questions to answer

- Were any rows removed?
- Were any values replaced?
- Were nulls found?
- Were duplicate records found?
- How were data types selected?
- Which queries are staging, fact, and dimensions?
- Does refresh complete without errors?
