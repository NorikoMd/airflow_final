{{ config(materialized='view') }}

SELECT

    id,

    country,

    temperature,

    wind_speed,

    created_at

FROM {{ source('public_source', 'weather_raw') }}