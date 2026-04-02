with source as (
    select * from {{ source('stg', 'dim_country_mapper') }}
),
renamed as (
    select
        bank_value,
        alpha3_code
    from source
)
select * from renamed
