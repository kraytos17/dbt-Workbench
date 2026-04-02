with source as (
    select * from {{ source('stg', 'resident_flag_mapper') }}
),
renamed as (
    select
        bank_value,
        smarbl_value
    from source
)
select * from renamed
