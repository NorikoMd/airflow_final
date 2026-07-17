{{ config(materialized='view') }}

SELECT

    id,

    city,

    pm10,

    pm25,

    carbon_monoxide,

    created_at

FROM {{ source('public_source', 'air_quality_raw') }}