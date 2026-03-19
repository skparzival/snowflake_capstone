{% macro usd_inr(colm, deci) -%}
    round( 92.21 * {{ colm }}, {{ deci }})
{%- endmacro %}