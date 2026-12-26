WITH CTE AS (
    select 
    to_timestamp(started_at),
    DATE(to_timestamp(started_at)) as DATE_STARTED_AT,
    HOUR(to_timestamp(started_at)) as HOUR_STARTED_AT,

{{ day_type('started_at') }} as day_type,
    
{{ get_season('started_at') }} as station_of_year,

{{ function1('started_at') }} as time_travel

    from {{ source('demo', 'bike') }}
    where started_at!='started_at'
)

select * from CTE