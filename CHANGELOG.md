# dbt_salesforce_marketing_cloud v0.8.0

[PR #27](https://github.com/fivetran/dbt_salesforce_marketing_cloud/pull/27) includes the following updates:

## Schema/Data Change
**1 total change • 0 possible breaking changes**

| Data Model(s) | Change type | Old | New | Notes |
| ------------- | ----------- | --- | --- | ----- |
| [stg_salesforce_marketing_cloud__subscriber](https://fivetran.github.io/dbt_salesforce_marketing_cloud/#!/model/model.salesforce_marketing_cloud.stg_salesforce_marketing_cloud__subscriber)<br>[salesforce_marketing_cloud__subscriber_overview](https://fivetran.github.io/dbt_salesforce_marketing_cloud/#!/model/model.salesforce_marketing_cloud.salesforce_marketing_cloud__subscriber_overview)<br>[salesforce_marketing_cloud__subscriber_lists](https://fivetran.github.io/dbt_salesforce_marketing_cloud/#!/model/model.salesforce_marketing_cloud.salesforce_marketing_cloud__subscriber_lists) | Deprecated field | email_type_preference |  | Retained in this release and sunset on January 29, 2027 - see [Issue #26](https://github.com/fivetran/dbt_salesforce_marketing_cloud/issues/26). No longer populated for tracking extract connections. |

# dbt_salesforce_marketing_cloud v0.7.0

[PR #23](https://github.com/fivetran/dbt_salesforce_marketing_cloud/pull/23) includes the following updates:

## Feature Update
- **Breaking change**: Raises the minimum dbt version to 1.10.0.
- Adds `dbt_utils.unique_combination_of_columns` tests to staging and end models. If a test fails, please [open an issue](https://github.com/fivetran/dbt_salesforce_marketing_cloud/issues/new/choose).

# dbt_salesforce_marketing_cloud v0.6.1

[PR #21](https://github.com/fivetran/dbt_salesforce_marketing_cloud/pull/21) includes the following updates:

## Feature Updates
- Adds DuckDB as a supported destination.


# dbt_salesforce_marketing_cloud v0.6.0

[PR #19](https://github.com/fivetran/dbt_salesforce_marketing_cloud/pull/19) includes the following updates:

## Schema/Data Changes (--full-refresh required after upgrading)
**1 total change • 1 possible breaking change**

| Data Model(s) | Change type | Old | New | Notes |
| ------------- | ----------- | --- | --- | ----- |
| All models | `source_relation` column (when using a single Salesforce Marketing Cloud schema) | Empty string (`''`) | `<database>.<schema>` |  |

## Feature Updates
- Introduces the new (recommended) `salesforce_marketing_cloud_sources` variable for more robust union data configuration. The old `salesforce_marketing_cloud_union_schemas` and `salesforce_marketing_cloud_union_databases` variables will still be supported. See the [README](https://github.com/fivetran/dbt_salesforce_marketing_cloud/tree/main#define-database-and-schema-variables) for specific details.

## Under the Hood
- Adds the `fivetran_using_source_casing` variable for case-sensitive destination support. When enabled, downstream transformations respect source casing to ensure consistent results. See the [Additional Configurations](https://github.com/fivetran/dbt_salesforce_marketing_cloud/#source-casing-for-case-sensitive-destinations) section of the README for details.
- Introduces `fivetran_utils.partition_by_source_relation` to conditionally include `source_relation` in partition clauses only when multiple sources are configured.

# dbt_salesforce_marketing_cloud v0.5.1

[PR #16](https://github.com/fivetran/dbt_salesforce_marketing_cloud/pull/16) includes the following updates:

## Bug Fix
- Corrects the [identifier](https://github.com/fivetran/dbt_salesforce_marketing_cloud/blob/main/models/staging/src_salesforce_marketing_cloud.yml#L259) for the `triggered_send` source table. Previously, this was pointing to the `send` table.

## Under the Hood
- Nests the `enabled` attribute under `config:` for relevant source tables in the `src_salesforce_marketing_cloud.yml` [file](https://github.com/fivetran/dbt_salesforce_marketing_cloud/blob/main/models/staging/src_salesforce_marketing_cloud.yml) to align with recent dbt updates.
- Adds consistency data validation tests for all end models.

# dbt_salesforce_marketing_cloud v0.5.0

[PR #14](https://github.com/fivetran/dbt_salesforce_marketing_cloud/pull/14) includes the following updates:

## Documentation
- Updates README with standardized Fivetran formatting.

## Under the Hood
- In the `quickstart.yml` file:
  - Adds `table_variables` for relevant sources to prevent missing sources from blocking downstream Quickstart models.

# dbt_salesforce_marketing_cloud v0.4.0

[PR #13](https://github.com/fivetran/dbt_salesforce_marketing_cloud/pull/13) includes the following updates:

## Features
  - Increases the required dbt version upper limit to v3.0.0

# dbt_salesforce_marketing_cloud v0.3.0
[PR #12](https://github.com/fivetran/dbt_salesforce_marketing_cloud/pull/12) includes the following updates:

### dbt Fusion Compatibility Updates
- Updated package to maintain compatibility with dbt-core versions both before and after v1.10.6, which introduced a breaking change to multi-argument test syntax (e.g., `unique_combination_of_columns`).
- Temporarily removed unsupported tests to avoid errors and ensure smoother upgrades across different dbt-core versions. These tests will be reintroduced once a safe migration path is available.
  - Removed all `dbt_utils.unique_combination_of_columns` tests.
  - Moved `loaded_at_field: _fivetran_synced` under the `config:` block in `src_salesforce_marketing_cloud.yml`.

### Under the Hood
- Updated conditions in `.github/workflows/auto-release.yml`.
- Added `.github/workflows/generate-docs.yml`.

# dbt_salesforce_marketing_cloud version.version

## Documentation
- Added Quickstart model counts to README. ([#8](https://github.com/fivetran/dbt_salesforce_marketing_cloud/pull/8))
- Corrected references to connectors and connections in the README. ([#8](https://github.com/fivetran/dbt_salesforce_marketing_cloud/pull/8))

# dbt_salesforce_marketing_cloud v0.2.0

[PR #4](https://github.com/fivetran/dbt_salesforce_marketing_cloud/pull/4) includes the following updates. Please be aware these changes only impact Databricks warehouse users:

## 🚨 Breaking Changes 🚨
> ⚠️ Since the following changes result in the table format changing for Databricks users, we recommend running a `--full-refresh` after upgrading to this version to avoid possible incremental failures.
- For Databricks All-Purpose clusters, the `salesforce_marketing_cloud__events_enhanced` model will now be materialized using the delta table format (previously parquet). 
  - Delta tables are generally more performant than parquet and are also more widely available for Databricks users. Previously, the parquet file format was causing compilation issues on customers' managed tables.

## Documentation
- Added details to the README to highlight the incremental strategies used within the `salesforce_marketing_cloud__events_enhanced` model.

## Under the Hood
- The `is_incremental_compatible` macro has been added to the package. This macro will return `true` if the Databricks runtime being used is an all-purpose cluster **or** if any other non-Databricks supported destination is being used.
  - This update was applied as there are other Databricks runtimes (ie. sql warehouse, endpoint, and external runtime) which do not support the `insert_overwrite` incremental strategy used in the `salesforce_marketing_cloud__events_enhanced` model. 
- In addition to the above, for Databricks users the `salesforce_marketing_cloud__events_enhanced` model will now leverage the incremental strategy only if the Databricks runtime is all-purpose. Otherwise, all other Databricks runtimes will not leverage an incremental strategy.
- Added validation tests to the `integration_tests` folder to ensure the consistency and integrity of the `salesforce_marketing_cloud__events_enhanced` model for subsequent updates.
- Changed the README model section tag

# dbt_salesforce_marketing_cloud v0.1.0
🎉 This is the initial release of this package! 🎉

# 📣 What does this dbt package do?

This package models Salesforce Marketing Cloud data from [Fivetran's connector](https://fivetran.com/docs/applications/salesforce_marketing_cloud). It uses data in the format described by [this ERD](https://fivetran.com/docs/applications/salesforce_marketing_cloud#schemainformation).

The main focus of the package is to transform the core object tables into analytics-ready models:
  - Materializes [Salesforce Marketing Cloud staging tables](https://fivetran.github.io/dbt_salesforce_marketing_cloud/#!/overview/salesforce_marketing_cloud/models/?g_v=1) which leverage data in the format described by [this ERD](https://fivetran.com/docs/applications/salesforce_marketing_cloud/#schemainformation). The staging tables clean, test, and prepare your Salesforce Marketing Cloud data from [Fivetran's connector](https://fivetran.com/docs/applications/salesforce_marketing_cloud) for analysis by doing the following:
  - Primary keys are renamed from `id` to `<table name>_id`. 
  - Adds column-level testing where applicable. For example, all primary keys are tested for uniqueness and non-null values.
  - Provides insight into your Salesforce Marketing Cloud data across the following grains:
    - Email, send, event, link, list, and subscriber
  - Generates a comprehensive data dictionary of your Salesforce Marketing Cloud data through the [dbt docs site](https://fivetran.github.io/dbt_salesforce_marketing_cloud/).
