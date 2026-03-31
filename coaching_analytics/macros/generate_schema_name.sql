{% macro generate_schema_name(custom_schema_name, node) -%}
    {%- if custom_schema_name is none -%}
        {{ target.schema }}
    {%- else -%}
        {{ custom_schema_name | trim }}
    {%- endif -%}
{%- endmacro %}


{% macro duckdb__create_schema(relation) -%}
  {%- call statement('create_schema') -%}
    {% set sql %}
        select type from duckdb_databases()
        where lower(database_name) = '{{ relation.database | lower }}'
    {% endset %}
    {% set results = run_query(sql) %}
    {% set db_type = results.columns[0].values()[0] if results | length > 0 else '' %}
    {% if db_type == 'sqlite' %}
        {% if relation.schema != 'main' %}
            {{ exceptions.raise_compiler_error(
                "Schema must be 'main' when writing to sqlite "
                ~ "instead got " ~ relation.schema
            )}}
        {% endif %}
        select 1
    {% elif db_type == 'mysql' %}
        select 1
    {% else %}
        create schema if not exists {{ relation.without_identifier() }}
    {% endif %}
  {%- endcall -%}
{% endmacro %}
