{{ config(materialized='view') }}

SELECT

    id,

    country,

    total_cases,

    active_cases,

    recovered_cases,

    total_deaths,

    created_at

FROM {{ source('public_source', 'disease_raw') }}