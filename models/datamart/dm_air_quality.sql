{{ config(materialized='table') }}


SELECT


    city,

    pm10,

    pm25,

    carbon_monoxide,


    CASE


        WHEN pm25 >= 150 THEN 'Very Unhealthy'


        WHEN pm25 >= 55 THEN 'Unhealthy'


        WHEN pm25 >= 35 THEN 'Moderate'


        ELSE 'Good'


    END AS air_quality_level,



    CASE


        WHEN pm25 >= 150 THEN 3


        WHEN pm25 >= 55 THEN 2


        ELSE 1


    END AS pollution_score,


    created_at



FROM {{ ref('stg_air_quality') }}