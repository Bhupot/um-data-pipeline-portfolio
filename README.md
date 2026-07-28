# um-data-pipeline-portfolio
A utilization management data pipeline built with Snowflake, dbt, and Python — portfolio project.


“This project demonstrates UM data modeling patterns similar to work I’ve done professionally, including redesigning a 
UM integration layer as part of a source-system migration (GuidingCare to Epic) for a healthcare analytics client. 
The schema, data, and code here are original and built for this portfolio — not client data — but the modeling approach 
(star schema design, SCD Type 2 for historically-accurate reporting, dbt-based transformation) reflects real patterns from that work.”

## Data Quality
This project uses dbt's testing framework to enforce data quality:
- **Key integrity**: unique + not_null on all primary keys (authorization_id, member_key)
- **Referential integrity**: relationships tests ensure every fact row correctly
references a valid member and provider
- **Controlled values**: accepted_values constrains status to a known set
- **Custom business rule**: a singular test (`assert_no_overlapping_member_history`)
automatically catches the exact SCD Type 2 overlap bug I found and fixed manually
during initial development — now caught automatically on every run.
Run `dbt build` to build and test the full project. Run `dbt docs generate && dbt docs serve`
to view the interactive lineage graph.

## dbt Lineage
The lineage graph shows the flow from raw Snowflake sources through staging and intermediate transformations to the final mart.

![dbt Lineage Graph](docs/images/dbt-lineage.png)