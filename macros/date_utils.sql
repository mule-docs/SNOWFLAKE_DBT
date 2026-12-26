{% macro get_season(x) %}

    CASE WHEN MONTH(to_timestamp({{x}})) in (12,1,2)
    THEN 'WINTER'
    WHEN MONTH(to_timestamp({{x}})) in (3,4,5)
    THEN 'SPRING'
    WHEN MONTH(to_timestamp({{x}})) in (6,7,8)
    THEN 'SUMMER'
    ELSE 'AUTUMN'
    END

{% endmacro %}

{% macro day_type(x) %}

    CASE WHEN
    DAYNAME(to_timestamp({{x}})) in ('Sat','Sun')
    THEN 'WEEKEND'
    ELSE 'BUSINESSDAY'
    END 

{%endmacro%}

{% macro function1(x) %}

CASE WHEN to_timestamp( {{x}}) < current_date then 'PAST'
else 'FUTURE' END

{% endmacro %}
