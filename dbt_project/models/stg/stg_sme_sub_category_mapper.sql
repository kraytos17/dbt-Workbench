with source as (
    select * from {{ source('stg', 'sme_sub_category_mapper') }}
),
renamed as (
    select
        bank_value,
        smarbl_value
    from source
)
select * from renamed
