WITH BIKE AS (

    select 
   start_station_id as station_id,
   start_station_name as station_name,
   start_lat as station_lat,
   start_lng as station_lng
    from {{ source('demo', 'bike') }}
    where started_at != 'started_at'

)

Select * from bike