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
        c.OBLIGOR_CODE,
        cm.CUSTOMER_TYPE as INDV_CORP_FLAG,
        c.BUSINESS_SEGMENT,
        c.CUSTOMER_SEGMENT,
        c.CUSTOMER_TYPE,
        c.CUSTOMER_F_NAME,
        c.CUSTOMER_M_NAME,
        c.CUSTOMER_L_NAME,
        c.CUSTOMER_NAME,
        c.CUSTOMER_ARABIC_NAME,
        c.CUSTOMER_CREATION_DATE,
        c.DOB,
        res_country.alpha3_code as RESIDENCE_COUNTRY_CODE,
        dom_country.alpha3_code as DOMICILE_COUNTRY_CODE,
        inc_country.alpha3_code as INCORPORATION_COUNTRY_CODE,
        c.CUSTOMER_SECTOR,
        c.INDUSTRY_CODE,
        c.ORGANIZATION_CODE,
        c.COMPANY_DATE_OF_INCORPORATION,
        c.COMPANY_REGISTRATION_NUMBER,
        c.COMPANY_REGISTRATION_EXP_DATE,
        c.TAX_NUMBER,
        c.PASSPORT_NUMBER,
        c.PASSPORT_NUMBER_EXP_DATE,
        c.NATIONAL_ID_NUMBER,
        c.NATIONAL_ID_EXP_DATE,
        c.MARITAL_STATUS,
        nat_country.alpha3_code as NATIONALITY_CODE,
        case 
            when cm.CUSTOMER_TYPE = 'INDIVIDUAL' then gm.smarbl_value 
            else null 
        end as GENDER_TYPE,
        c.RESIDENCE_COUNTRY_RATING,
        c.DOMICILE_COUNTRY_RATING,
        c.INCORPORATION_COUNTRY_RATING,
        c.CURR_ADDRESS_1,
        c.CURR_ADDRESS_2,
        c.CURR_ADDRESS_3,
        c.CURR_CITY,
        c.CURR_STATE,
        c.CURR_ZIPCODE,
        curr_country.alpha3_code as CURR_COUNTRY_CODE,
        c.REG_ADDRESS_1,
        c.REG_ADDRESS_2,
        c.REG_ADDRESS_3,
        c.REG_CITY,
        c.REG_STATE,
        c.REG_ZIPCODE,
        c.REG_COUNTRY_CODE,
        c.GROUP_CODE,
        c.GROUP_NAME,
        c.CUSTOMER_GROUP_ULTIMATE_PARENT,
        c.CUSTOMER_GROUP_IMMEDIATE_PARENT,
        c.HOME_BRANCH_CODE,
        c.REGULATOR_CUSTOMER_CODE,
        c.REGULATOR_GROUP_CODE,
        c.REGULATOR_GROUP_NAME,
        c.CUSTOMER_BANK_CODE,
        c.CUSTOMER_ANNUAL_TURNOVER,
        c.CUSTOMER_ANNUAL_INCOME,
        c.CUSTOMER_INCOME_INDICATOR,
        c.INTERESTED_PARTY_FLAG,
        hnw_m.smarbl_value as HNW_FLAG,
        staff_m.smarbl_value as STAFF_FLAG,
        sme_f_m.smarbl_value as SME_FLAG,
        sme_c_m.smarbl_value as SME_CATEGORY,
        sme_sc_m.smarbl_value as SME_SUB_CATEGORY,
        c.CUSTOMER_LEGAL_STATUS,
        suit_m.smarbl_value as SUIT_FILED_FLAG,
        c.INTERNAL_RATING,
        c.EXTERNAL_RATING_SNP,
        c.EXTERNAL_RATING_MOODYS,
        c.EXTERNAL_RATING_FITCH,
        c.EXTERNAL_RATING_OTH,
        c.EXTERNAL_FINAL_RATING,
        c.FINAL_RATING_AGENCY,
        c.EXTERNAL_RATING_CQS_SCORE,
        c.EXTERNAL_MEDIAN_RATING,
        c.CUSTOMER_RISK_GRADING,
        rm.smarbl_value as RESIDENT_FLAG,
        c.GLEI,
        c.RM_CODE,
        c.RM_NAME,
        c.RM_STATE,
        c.CUSTOMER_SERIAL_NUMBER,
        c.CUTOMER_RECORD_ID,
        c.CUSTOMER_PIN,
        c.CUSTOMER_TELEPHONE,
        c.CUSTOMER_AUDITOR,
        c.CUSTOMER_EMPLOYER,
        c.DATE_OF_AUDITED_FS,
        c.LEGAL_CASE_FINAL_JUDGEMENT_DATE,
        c.LEGAL_CASE_COUNTRY_SKIPPED_DATE,
        c.LEGAL_CASE_COUNTRY_SKIPPED_TO,
        c.SOURCE_SYSTEM,
        c.SITE_CODE,
        c.BUSINESS_DATE,
        c.LOAD_DATE,
        -- Original values for validation
        c.CUSTOMER_SEGMENT as orig_CUSTOMER_SEGMENT,
        c.RESIDENCE_COUNTRY_CODE as orig_RESIDENCE_COUNTRY_CODE,
        c.DOMICILE_COUNTRY_CODE as orig_DOMICILE_COUNTRY_CODE,
        c.INCORPORATION_COUNTRY_CODE as orig_INCORPORATION_COUNTRY_CODE,
        c.NATIONALITY_CODE as orig_NATIONALITY_CODE,
        c.CURR_COUNTRY_CODE as orig_CURR_COUNTRY_CODE,
        c.GENDER_TYPE as orig_GENDER_TYPE,
        c.HNW_FLAG as orig_HNW_FLAG,
        c.STAFF_FLAG as orig_STAFF_FLAG,
        c.SME_FLAG as orig_SME_FLAG,
        c.SUIT_FILED_FLAG as orig_SUIT_FILED_FLAG,
        c.RESIDENT_FLAG as orig_RESIDENT_FLAG,
        c.SME_CATEGORY as orig_SME_CATEGORY,
        c.SME_SUB_CATEGORY as orig_SME_SUB_CATEGORY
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

select 
    CUSTOMER_CODE,
    OBLIGOR_CODE,
    INDV_CORP_FLAG,
    BUSINESS_SEGMENT,
    CUSTOMER_SEGMENT,
    CUSTOMER_TYPE,
    CUSTOMER_F_NAME,
    CUSTOMER_M_NAME,
    CUSTOMER_L_NAME,
    CUSTOMER_NAME,
    CUSTOMER_ARABIC_NAME,
    CUSTOMER_CREATION_DATE,
    DOB,
    RESIDENCE_COUNTRY_CODE,
    DOMICILE_COUNTRY_CODE,
    INCORPORATION_COUNTRY_CODE,
    CUSTOMER_SECTOR,
    INDUSTRY_CODE,
    ORGANIZATION_CODE,
    COMPANY_DATE_OF_INCORPORATION,
    COMPANY_REGISTRATION_NUMBER,
    COMPANY_REGISTRATION_EXP_DATE,
    TAX_NUMBER,
    PASSPORT_NUMBER,
    PASSPORT_NUMBER_EXP_DATE,
    NATIONAL_ID_NUMBER,
    NATIONAL_ID_EXP_DATE,
    MARITAL_STATUS,
    NATIONALITY_CODE,
    GENDER_TYPE,
    RESIDENCE_COUNTRY_RATING,
    DOMICILE_COUNTRY_RATING,
    INCORPORATION_COUNTRY_RATING,
    CURR_ADDRESS_1,
    CURR_ADDRESS_2,
    CURR_ADDRESS_3,
    CURR_CITY,
    CURR_STATE,
    CURR_ZIPCODE,
    CURR_COUNTRY_CODE,
    REG_ADDRESS_1,
    REG_ADDRESS_2,
    REG_ADDRESS_3,
    REG_CITY,
    REG_STATE,
    REG_ZIPCODE,
    REG_COUNTRY_CODE,
    GROUP_CODE,
    GROUP_NAME,
    CUSTOMER_GROUP_ULTIMATE_PARENT,
    CUSTOMER_GROUP_IMMEDIATE_PARENT,
    HOME_BRANCH_CODE,
    REGULATOR_CUSTOMER_CODE,
    REGULATOR_GROUP_CODE,
    REGULATOR_GROUP_NAME,
    CUSTOMER_BANK_CODE,
    CUSTOMER_ANNUAL_TURNOVER,
    CUSTOMER_ANNUAL_INCOME,
    CUSTOMER_INCOME_INDICATOR,
    INTERESTED_PARTY_FLAG,
    HNW_FLAG,
    STAFF_FLAG,
    SME_FLAG,
    SME_CATEGORY,
    SME_SUB_CATEGORY,
    CUSTOMER_LEGAL_STATUS,
    SUIT_FILED_FLAG,
    INTERNAL_RATING,
    EXTERNAL_RATING_SNP,
    EXTERNAL_RATING_MOODYS,
    EXTERNAL_RATING_FITCH,
    EXTERNAL_RATING_OTH,
    EXTERNAL_FINAL_RATING,
    FINAL_RATING_AGENCY,
    EXTERNAL_RATING_CQS_SCORE,
    EXTERNAL_MEDIAN_RATING,
    CUSTOMER_RISK_GRADING,
    RESIDENT_FLAG,
    GLEI,
    RM_CODE,
    RM_NAME,
    RM_STATE,
    CUSTOMER_SERIAL_NUMBER,
    CUTOMER_RECORD_ID,
    CUSTOMER_PIN,
    CUSTOMER_TELEPHONE,
    CUSTOMER_AUDITOR,
    CUSTOMER_EMPLOYER,
    DATE_OF_AUDITED_FS,
    LEGAL_CASE_FINAL_JUDGEMENT_DATE,
    LEGAL_CASE_COUNTRY_SKIPPED_DATE,
    LEGAL_CASE_COUNTRY_SKIPPED_TO,
    SOURCE_SYSTEM,
    SITE_CODE,
    BUSINESS_DATE,
    LOAD_DATE
from joined
where 
    (INDV_CORP_FLAG is not null or orig_CUSTOMER_SEGMENT is null)
    and (RESIDENCE_COUNTRY_CODE is not null or orig_RESIDENCE_COUNTRY_CODE is null)
    and (DOMICILE_COUNTRY_CODE is not null or orig_DOMICILE_COUNTRY_CODE is null)
    and (INCORPORATION_COUNTRY_CODE is not null or orig_INCORPORATION_COUNTRY_CODE is null)
    and (NATIONALITY_CODE is not null or orig_NATIONALITY_CODE is null)
    and (CURR_COUNTRY_CODE is not null or orig_CURR_COUNTRY_CODE is null)
    and (GENDER_TYPE is not null or orig_GENDER_TYPE is null or INDV_CORP_FLAG != 'INDIVIDUAL')
    and (HNW_FLAG is not null or orig_HNW_FLAG is null)
    and (STAFF_FLAG is not null or orig_STAFF_FLAG is null)
    and (SME_FLAG is not null or orig_SME_FLAG is null)
    and (SUIT_FILED_FLAG is not null or orig_SUIT_FILED_FLAG is null)
    and (RESIDENT_FLAG is not null or orig_RESIDENT_FLAG is null)
    and (SME_CATEGORY is not null or orig_SME_CATEGORY is null)
    and (SME_SUB_CATEGORY is not null or orig_SME_SUB_CATEGORY is null)
