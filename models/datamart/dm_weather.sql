{{ config(materialized='table') }}


SELECT

    country,

    temperature,

    wind_speed,


    CASE

        WHEN temperature >= 35 THEN 'High'

        WHEN temperature >= 25 THEN 'Normal'

        ELSE 'Low'

    END AS temperature_category,


    CASE

        WHEN wind_speed >= 50 THEN 'Danger'

        WHEN wind_speed >= 20 THEN 'Warning'

        ELSE 'Safe'

    END AS wind_level,


    created_at


FROM {{ ref('stg_weather') }}