{{ config(materialized='table') }}


SELECT


    location,

    magnitude,

    depth,

    longitude,

    latitude,


    CASE

        WHEN magnitude >= 7 THEN 'High Risk'

        WHEN magnitude >= 5 THEN 'Medium Risk'

        ELSE 'Low Risk'

    END AS earthquake_risk,


    CASE

        WHEN depth <= 70 THEN 'Shallow'

        ELSE 'Deep'

    END AS depth_category,


    created_at



FROM {{ ref('stg_earthquake') }}