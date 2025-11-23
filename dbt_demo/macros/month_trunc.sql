-- This macro truncates a date column to the first day of its month.
{% macro month_trunc(column) %}
    DATE_TRUNC('month', {{ column }})
{% endmacro %}
