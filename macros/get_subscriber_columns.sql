{% macro get_subscriber_columns() %}

{# DEPRECATED: `email_type_preference` is sunset on 2027-01-29 and is removed from this list then. #}
{# See https://github.com/fivetran/dbt_salesforce_marketing_cloud/issues/26 #}

{% set columns = [
    {"name": "_fivetran_deleted", "datatype": dbt.type_boolean()},
    {"name": "_fivetran_synced", "datatype": dbt.type_timestamp()},
    {"name": "created_date", "datatype": dbt.type_timestamp()},
    {"name": "email_address", "datatype": dbt.type_string()},
    {"name": "email_type_preference", "datatype": dbt.type_string()},
    {"name": "id", "datatype": dbt.type_int()},
    {"name": "status", "datatype": dbt.type_string()},
    {"name": "subscriber_key", "datatype": dbt.type_string()},
    {"name": "unsubscribed_date", "datatype": dbt.type_timestamp()}
] %}

{{ return(columns) }}

{% endmacro %}
