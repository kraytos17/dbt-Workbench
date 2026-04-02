with source as (
    select * from {{ source('stg', 'gender_type_mapper') }}
),
renamed as (
    select
        bank_value,
        smarbl_value
    from source
)
select * from renamed
