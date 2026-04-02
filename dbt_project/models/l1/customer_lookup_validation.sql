with customer as (
    select * from {{ ref('stg_customer') }}
),

customer_mapper as (
    select * from {{ ref('stg_customer_mapper') }}
),

gender_mapper as (
    select * from {{ ref('stg_gender_type_mapper') }}
),

country_mapper as (
    select * from {{ ref('stg_dim_country_mapper') }}
),

bool_mapper as (
    select * from {{ ref('stg_bool_flag_mapper') }}
),

resident_mapper as (
    select * from {{ ref('stg_resident_flag_mapper') }}
),

sme_cat_mapper as (
    select * from {{ ref('stg_sme_category_mapper') }}
),

sme_sub_cat_mapper as (
    select * from {{ ref('stg_sme_sub_category_mapper') }}
),

joined as (
    select
        c.CUSTOMER_CODE,
        c.CUSTOMER_SEGMENT,
        cm.CUSTOMER_TYPE as INDV_CORP_FLAG,
        c.RESIDENCE_COUNTRY_CODE,
        res_country.alpha3_code as RESIDENCE_COUNTRY_CODE_L1,
        c.DOMICILE_COUNTRY_CODE,
        dom_country.alpha3_code as DOMICILE_COUNTRY_CODE_L1,
        c.INCORPORATION_COUNTRY_CODE,
        inc_country.alpha3_code as INCORPORATION_COUNTRY_CODE_L1,
        c.NATIONALITY_CODE,
        nat_country.alpha3_code as NATIONALITY_CODE_L1,
        c.CURR_COUNTRY_CODE,
        curr_country.alpha3_code as CURR_COUNTRY_CODE_L1,
        c.GENDER_TYPE,
        gm.smarbl_value as GENDER_TYPE_L1,
        c.HNW_FLAG,
        hnw_m.smarbl_value as HNW_FLAG_L1,
        c.STAFF_FLAG,
        staff_m.smarbl_value as STAFF_FLAG_L1,
        c.SME_FLAG,
        sme_f_m.smarbl_value as SME_FLAG_L1,
        c.SUIT_FILED_FLAG,
        suit_m.smarbl_value as SUIT_FILED_FLAG_L1,
        c.RESIDENT_FLAG,
        rm.smarbl_value as RESIDENT_FLAG_L1,
        c.SME_CATEGORY,
        sme_c_m.smarbl_value as SME_CATEGORY_L1,
        c.SME_SUB_CATEGORY,
        sme_sc_m.smarbl_value as SME_SUB_CATEGORY_L1
    from customer c
    left join customer_mapper cm on c.CUSTOMER_SEGMENT = cm.CUSTOMER_SEGMENT
    left join gender_mapper gm on c.GENDER_TYPE = gm.bank_value
    left join country_mapper res_country on c.RESIDENCE_COUNTRY_CODE = res_country.bank_value
    left join country_mapper dom_country on c.DOMICILE_COUNTRY_CODE = dom_country.bank_value
    left join country_mapper inc_country on c.INCORPORATION_COUNTRY_CODE = inc_country.bank_value
    left join country_mapper nat_country on c.NATIONALITY_CODE = nat_country.bank_value
    left join country_mapper curr_country on c.CURR_COUNTRY_CODE = curr_country.bank_value
    left join bool_mapper hnw_m on c.HNW_FLAG = hnw_m.bank_value
    left join bool_mapper staff_m on c.STAFF_FLAG = staff_m.bank_value
    left join bool_mapper sme_f_m on c.SME_FLAG = sme_f_m.bank_value
    left join bool_mapper suit_m on c.SUIT_FILED_FLAG = suit_m.bank_value
    left join resident_mapper rm on c.RESIDENT_FLAG = rm.bank_value
    left join sme_cat_mapper sme_c_m on c.SME_CATEGORY = sme_c_m.bank_value
    left join sme_sub_cat_mapper sme_sc_m on c.SME_SUB_CATEGORY = sme_sc_m.bank_value
)

select * from joined
