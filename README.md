# Internet Banking Analytics | SQL & Python

**Transaction monitoring · Vendor performance · Compliance analytics**

## Business problem
A simulated internet banking platform needs to identify failed transfers, monitor vendor reliability and understand administrative workload. This academic case study explored how relational data can be turned into decision-ready insights.

## My contributions
I participated in the overall project discussions and focused on data query language (DQL) and Python analytics:

- Developed SQL diagnostic queries using joins, conditional aggregation, correlated subqueries and semi-structured JSON/XML fields.
- Analyzed transfer failures by customer profile and examined vendor payment success rates against an illustrative service-level target.
- Queried administrative audit records to investigate profile changes and manual interventions.
- Connected MySQL to Python in Jupyter for descriptive statistics, correlation analysis and vendor performance visualizations.

## Key findings from the academic simulation

| Finding | Business implication |
| --- | --- |
| A retail customer profile showed a 100% transfer failure rate in the simulated records. | Prioritize investigation of the affected customer segment. |
| Two simulated telecom vendors had approximately 33% payment failure rates, while the utility vendors shown in the analysis achieved 100% success. | Investigate vendor reliability and reconcile unsuccessful payments. |
| Transfer and bill-payment counts had a positive correlation (r = 0.61). | Explore transactional engagement across services rather than relying solely on login activity. |

These are descriptive findings from a small artificially generated dataset, not evidence of actual bank outages, misconduct, commercial losses or causal relationships.

## Reproducible portfolio demonstration

The included examples illustrate the same SQL concepts using **newly created fictional records**. They are a simplified portfolio adaptation, not the original academic submission. The original database, datasets, report and presentation files are intentionally excluded.

| File | Purpose |
| --- | --- |
| [banking_analytics.sql](banking_analytics.sql) | Temporary synthetic tables and three queries: transfer failure rates, vendor success rates and staff adjustment counts. |
| [run_demo.py](run_demo.py) | Execute the SQL in an in-memory SQLite database using Python's standard library, display and validate results. |

### Run locally
```bash
python run_demo.py
```

The original coursework used MySQL, including MySQL-specific JSON and XML functions. The simplified demo was tested with SQLite.

## Tools and methods
MySQL · SQL · Python · Jupyter Notebook · Pandas · Matplotlib · Seaborn · Descriptive analytics · Data quality · KPI reporting

## Limitations
The project was an academic group exercise using simulated data. Production use would require larger representative datasets, verified service-level definitions, secure handling of customer records and independent validation of monitoring rules.
