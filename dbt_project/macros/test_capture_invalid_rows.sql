{% test capture_invalid_rows(model, condition) %}
    select *
    from {{ model }}
    where {{ condition }}
{% endtest %}
