{{ config(materialized='table') }}


SELECT


    country,

    total_cases,

    active_cases,

    recovered_cases,

    total_deaths,


    CASE

        WHEN total_cases = 0 THEN 0


        ELSE

        ROUND(

            (total_deaths::decimal / total_cases) * 100,

            2

        )

    END AS death_rate,



    CASE

        WHEN total_cases = 0 THEN 0


        ELSE

        ROUND(

            (recovered_cases::decimal / total_cases) * 100,

            2

        )

    END AS recovery_rate,



    CASE


        WHEN total_deaths > 10000 THEN 'High Risk'


        WHEN total_deaths > 1000 THEN 'Medium Risk'


        ELSE 'Low Risk'


    END AS health_risk_level,



    created_at



FROM {{ ref('stg_disease') }}