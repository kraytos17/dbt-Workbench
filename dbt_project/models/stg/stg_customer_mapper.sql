with source as (
    select * from {{ source('stg', 'customer_mapper') }}
),
renamed as (
    select
        CUSTOMER_SEGMENT,
        CUSTOMER_TYPE
    from source
)
select * from renamed
