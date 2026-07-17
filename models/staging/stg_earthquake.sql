{{ config(materialized='view') }}

SELECT

    id,

    location,

    magnitude,

    depth,

    longitude,

    latitude,

    created_at

FROM {{ source('public_source', 'earthquake_raw') }}