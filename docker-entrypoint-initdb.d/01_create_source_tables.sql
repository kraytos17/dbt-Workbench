-- =============================================================
-- Source tables for customer_1 dbt project
-- Schema: stg (staging source data)
-- All identifiers lowercase (Postgres default)
-- =============================================================

CREATE SCHEMA IF NOT EXISTS stg;

-- =============================================================
-- 1. customer — main source table (all varchar, staging handles casting)
-- =============================================================
CREATE TABLE IF NOT EXISTS stg.customer (
    customer_code varchar(50),
    obligor_code varchar(50),
    business_segment varchar(50),
    customer_segment varchar(50),
    customer_type varchar(50),
    customer_f_name varchar(200),
    customer_m_name varchar(200),
    customer_l_name varchar(200),
    customer_name varchar(400),
    customer_arabic_name varchar(400),
    customer_creation_date varchar(50),
    dob varchar(50),
    residence_country_code varchar(10),
    domicile_country_code varchar(10),
    incorporation_country_code varchar(10),
    customer_sector varchar(100),
    industry_code varchar(50),
    organization_code varchar(50),
    company_date_of_incorporation varchar(50),
    company_registration_number varchar(100),
    company_registration_exp_date varchar(50),
    tax_number varchar(100),
    passport_number varchar(100),
    passport_number_exp_date varchar(50),
    national_id_number varchar(100),
    national_id_exp_date varchar(50),
    marital_status varchar(50),
    nationality_code varchar(10),
    gender_type varchar(10),
    residence_country_rating varchar(10),
    domicile_country_rating varchar(10),
    incorporation_country_rating varchar(10),
    curr_address_1 varchar(500),
    curr_address_2 varchar(500),
    curr_address_3 varchar(500),
    curr_city varchar(200),
    curr_state varchar(200),
    curr_zipcode varchar(50),
    curr_country_code varchar(10),
    reg_address_1 varchar(500),
    reg_address_2 varchar(500),
    reg_address_3 varchar(500),
    reg_city varchar(200),
    reg_state varchar(200),
    reg_zipcode varchar(50),
    reg_country_code varchar(10),
    group_code varchar(50),
    group_name varchar(400),
    customer_group_ultimate_parent varchar(400),
    customer_group_immediate_parent varchar(400),
    home_branch_code varchar(50),
    regulator_customer_code varchar(50),
    regulator_group_code varchar(50),
    regulator_group_name varchar(400),
    customer_bank_code varchar(50),
    customer_annual_turnover varchar(100),
    customer_annual_income varchar(100),
    customer_income_indicator varchar(50),
    interested_party_flag varchar(10),
    hnw_flag varchar(10),
    staff_flag varchar(10),
    sme_flag varchar(10),
    sme_category varchar(50),
    sme_sub_category varchar(50),
    customer_legal_status varchar(100),
    suit_filed_flag varchar(10),
    internal_rating varchar(50),
    external_rating_snp varchar(50),
    external_rating_moodys varchar(50),
    external_rating_fitch varchar(50),
    external_rating_oth varchar(50),
    external_final_rating varchar(50),
    final_rating_agency varchar(50),
    external_rating_cqs_score varchar(50),
    external_median_rating varchar(50),
    customer_risk_grading varchar(50),
    resident_flag varchar(10),
    glei varchar(100),
    rm_code varchar(50),
    rm_name varchar(200),
    rm_state varchar(50),
    customer_serial_number varchar(100),
    cutomer_record_id varchar(100),
    customer_pin varchar(50),
    customer_telephone varchar(50),
    customer_auditor varchar(200),
    customer_employer varchar(200),
    date_of_audited_fs varchar(50),
    legal_case_final_judgement_date varchar(50),
    legal_case_country_skipped_date varchar(50),
    legal_case_country_skipped_to varchar(50),
    source_system varchar(100),
    site_code varchar(50),
    business_date varchar(50),
    load_date varchar(50)
);

-- =============================================================
-- 2-8. Mapper / lookup tables
-- =============================================================
CREATE TABLE IF NOT EXISTS stg.bool_flag_mapper (
    bank_value varchar(50),
    smarbl_value varchar(50)
);

CREATE TABLE IF NOT EXISTS stg.gender_type_mapper (
    bank_value varchar(50),
    smarbl_value varchar(50)
);

CREATE TABLE IF NOT EXISTS stg.dim_country_mapper (
    bank_value varchar(50),
    alpha3_code varchar(10)
);

CREATE TABLE IF NOT EXISTS stg.customer_mapper (
    customer_segment varchar(50),
    customer_type varchar(50)
);

CREATE TABLE IF NOT EXISTS stg.resident_flag_mapper (
    bank_value varchar(50),
    smarbl_value varchar(50)
);

CREATE TABLE IF NOT EXISTS stg.sme_category_mapper (
    bank_value varchar(50),
    smarbl_value varchar(50)
);

CREATE TABLE IF NOT EXISTS stg.sme_sub_category_mapper (
    bank_value varchar(50),
    smarbl_value varchar(50)
);

-- =============================================================
-- Seed data — mapper tables
-- =============================================================

INSERT INTO stg.bool_flag_mapper (bank_value, smarbl_value) VALUES
    ('Y', 'Y'), ('N', 'N'), ('1', 'Y'), ('0', 'N'),
    ('Yes', 'Y'), ('No', 'N'), ('True', 'Y'), ('False', 'N');

INSERT INTO stg.gender_type_mapper (bank_value, smarbl_value) VALUES
    ('M', 'M'), ('F', 'F'), ('Male', 'M'), ('Female', 'F'),
    ('U', 'U'), ('Unknown', 'U');

INSERT INTO stg.dim_country_mapper (bank_value, alpha3_code) VALUES
    ('0840', 'USA'), ('784', 'ARE'), ('826', 'GBR'), ('356', 'IND'),
    ('682', 'SAU'), ('414', 'KWT'), ('630', 'PRI'), ('004', 'AFG'),
    ('012', 'DZA'), ('032', 'ARG'), ('036', 'AUS'), ('076', 'BRA'),
    ('124', 'CAN'), ('156', 'CHN'), ('250', 'FRA'), ('276', 'DEU'),
    ('380', 'ITA'), ('392', 'JPN'), ('484', 'MEX'), ('566', 'NGA'),
    ('643', 'RUS'), ('710', 'ZAF'), ('756', 'CHE'), ('792', 'TUR');

INSERT INTO stg.customer_mapper (customer_segment, customer_type) VALUES
    ('SEG01', 'INDIVIDUAL'), ('SEG02', 'CORPORATE'),
    ('SEG03', 'INDIVIDUAL'), ('SEG04', 'CORPORATE'),
    ('SEG05', 'INDIVIDUAL'), ('SEG06', 'CORPORATE'),
    ('SEG07', 'INDIVIDUAL'), ('SEG08', 'CORPORATE');

INSERT INTO stg.resident_flag_mapper (bank_value, smarbl_value) VALUES
    ('R', 'Y'), ('NR', 'N'), ('1', 'Y'), ('0', 'N'),
    ('Resident', 'Y'), ('Non-Resident', 'N');

INSERT INTO stg.sme_category_mapper (bank_value, smarbl_value) VALUES
    ('SME01', 'Micro'), ('SME02', 'Small'), ('SME03', 'Medium'), ('SME04', 'Large'),
    ('MICRO', 'Micro'), ('SMALL', 'Small'), ('MEDIUM', 'Medium'), ('LARGE', 'Large');

INSERT INTO stg.sme_sub_category_mapper (bank_value, smarbl_value) VALUES
    ('SUB01', 'Retail'), ('SUB02', 'Manufacturing'), ('SUB03', 'Services'),
    ('SUB04', 'Technology'), ('SUB05', 'Healthcare'), ('SUB06', 'Finance'),
    ('SUB07', 'Real Estate'), ('SUB08', 'Agriculture');

-- =============================================================
-- Seed data — customer table
-- =============================================================

-- Row 1: Valid individual customer
INSERT INTO stg.customer (
    customer_code, obligor_code, business_segment, customer_segment, customer_type,
    customer_f_name, customer_m_name, customer_l_name, customer_name,
    customer_creation_date, dob,
    residence_country_code, domicile_country_code, incorporation_country_code,
    customer_sector, industry_code, organization_code,
    company_date_of_incorporation, company_registration_number, company_registration_exp_date,
    tax_number, passport_number, passport_number_exp_date,
    national_id_number, national_id_exp_date, marital_status,
    nationality_code, gender_type,
    residence_country_rating, domicile_country_rating, incorporation_country_rating,
    curr_address_1, curr_city, curr_state, curr_zipcode, curr_country_code,
    reg_address_1, reg_city, reg_state, reg_zipcode, reg_country_code,
    group_code, group_name, customer_group_ultimate_parent, customer_group_immediate_parent,
    home_branch_code, regulator_customer_code, regulator_group_code, regulator_group_name,
    customer_bank_code,
    customer_annual_turnover, customer_annual_income, customer_income_indicator,
    interested_party_flag, hnw_flag, staff_flag, sme_flag, sme_category, sme_sub_category,
    customer_legal_status, suit_filed_flag,
    internal_rating, external_rating_snp, external_rating_moodys, external_rating_fitch,
    external_final_rating, final_rating_agency, external_rating_cqs_score,
    external_median_rating, customer_risk_grading,
    resident_flag, glei, rm_code, rm_name, rm_state,
    customer_serial_number, cutomer_record_id, customer_pin, customer_telephone,
    customer_auditor, customer_employer, date_of_audited_fs,
    source_system, site_code, business_date, load_date
) VALUES (
    'C001', 'OBL001', 'RETAIL', 'SEG01', 'IND',
    'John', 'Michael', 'Doe', 'John Michael Doe',
    '2020-01-15', '1985-03-20',
    '0840', '784', '826',
    'Finance', 'IND001', 'ORG001',
    NULL, NULL, NULL,
    'TAX001', 'PP123456', '2028-01-01',
    'NID001', '2027-01-01', 'Married',
    '0840', 'M',
    'A', 'B', 'C',
    '123 Main St', 'New York', 'NY', '10001', '0840',
    '456 Reg Ave', 'Dubai', 'DXB', '00000', '784',
    'GRP001', 'Group One', 'Ultimate Parent Corp', 'Immediate Parent LLC',
    'BR001', 'REG001', 'RGRP001', 'Regulator Group A',
    'BNK001',
    '150000.00', '75000.50', 'HIGH',
    'N', 'Y', 'N', 'N', 'SME01', 'SUB01',
    'Active', 'N',
    'A+', 'Aa2', 'AA', NULL,
    'AA', 'S&P', '1',
    '2', 'RG01',
    'Y', 'GLEI001', 'RM001', 'Jane Smith', 'Active',
    'SN001', 'REC001', 'PIN001', '+1234567890',
    'Auditor Inc', 'Employer Corp', '2023-12-31',
    'CORE_BANKING', 'SITE01', '2024-01-01', '2024-01-15'
);

-- Row 2: Valid corporate customer
INSERT INTO stg.customer (
    customer_code, obligor_code, business_segment, customer_segment, customer_type,
    customer_name,
    customer_creation_date,
    residence_country_code, domicile_country_code, incorporation_country_code,
    customer_sector, industry_code, organization_code,
    company_date_of_incorporation, company_registration_number, company_registration_exp_date,
    tax_number,
    nationality_code,
    residence_country_rating, domicile_country_rating, incorporation_country_rating,
    curr_address_1, curr_city, curr_state, curr_zipcode, curr_country_code,
    reg_address_1, reg_city, reg_state, reg_zipcode, reg_country_code,
    group_code, group_name, customer_group_ultimate_parent, customer_group_immediate_parent,
    home_branch_code, regulator_customer_code, regulator_group_code, regulator_group_name,
    customer_bank_code,
    customer_annual_turnover, customer_annual_income, customer_income_indicator,
    interested_party_flag, hnw_flag, staff_flag, sme_flag, sme_category, sme_sub_category,
    customer_legal_status, suit_filed_flag,
    internal_rating, external_rating_snp, external_rating_moodys, external_rating_fitch,
    external_final_rating, final_rating_agency, external_rating_cqs_score,
    external_median_rating, customer_risk_grading,
    resident_flag, glei, rm_code, rm_name, rm_state,
    customer_serial_number, cutomer_record_id, customer_pin, customer_telephone,
    customer_auditor, customer_employer, date_of_audited_fs,
    source_system, site_code, business_date, load_date
) VALUES (
    'C002', 'OBL002', 'CORPORATE', 'SEG02', 'CORP',
    'Acme Corporation',
    '2018-06-01',
    '784', '0840', '826',
    'Technology', 'IND002', 'ORG002',
    '2010-01-15', 'REG99999', '2030-12-31',
    'TAX002',
    '784',
    'A', 'A', 'A',
    '789 Tech Blvd', 'Dubai', 'DXB', '12345', '784',
    '321 Corp Rd', 'New York', 'NY', '10001', '0840',
    'GRP002', 'Acme Group', 'Acme Global Holdings', 'Acme Regional LLC',
    'BR002', 'REG002', 'RGRP002', 'Regulator Group B',
    'BNK002',
    '5000000.00', '2500000.00', 'VERY_HIGH',
    'N', 'Y', 'N', 'Y', 'SME03', 'SUB03',
    'Active', 'N',
    'AA', 'A1', 'A', 'AA-',
    'AA', 'Moody''s', '1',
    '1', 'RG02',
    'Y', 'GLEI002', 'RM002', 'Bob Manager', 'Active',
    'SN002', 'REC002', 'PIN002', '+971501234567',
    'Big Four Auditors', 'Acme Corporation', '2023-12-31',
    'CORE_BANKING', 'SITE02', '2024-01-01', '2024-01-15'
);

-- Row 3: Individual with bad cast values (tests safe-cast logic)
INSERT INTO stg.customer (
    customer_code, obligor_code, business_segment, customer_segment, customer_type,
    customer_f_name, customer_l_name, customer_name,
    customer_creation_date, dob,
    residence_country_code, domicile_country_code, incorporation_country_code,
    customer_sector, industry_code, organization_code,
    company_date_of_incorporation, company_registration_number, company_registration_exp_date,
    nationality_code, gender_type,
    residence_country_rating, domicile_country_rating, incorporation_country_rating,
    curr_address_1, curr_city, curr_state, curr_zipcode, curr_country_code,
    group_code, group_name,
    home_branch_code,
    customer_bank_code,
    customer_annual_turnover, customer_annual_income,
    interested_party_flag, hnw_flag, staff_flag, sme_flag, sme_category, sme_sub_category,
    customer_legal_status, suit_filed_flag,
    internal_rating,
    customer_risk_grading,
    resident_flag, glei, rm_code, rm_name, rm_state,
    customer_serial_number, cutomer_record_id, customer_pin, customer_telephone,
    source_system, site_code, business_date, load_date
) VALUES (
    'C003', 'OBL003', 'RETAIL', 'SEG03', 'IND',
    'Alice', 'Wonder', 'Alice Wonder',
    'not-a-date', 'also-bad',
    '356', '826', '004',
    'Retail', 'IND003', 'ORG003',
    'bad-date', 'REG11111', '2025-12-31',
    '356', 'F',
    'B', 'C', 'D',
    '456 Park Ave', 'Mumbai', 'MH', '400001', '356',
    'GRP003', 'Wonder Group',
    'BR003',
    'BNK003',
    'not-a-number', 'also-not-a-number',
    'N', 'N', 'N', 'N', 'SME02', 'SUB02',
    'Active', 'N',
    'BBB',
    'RG03',
    'N', 'GLEI003', 'RM003', 'Carol Manager', 'Active',
    'SN003', 'REC003', 'PIN003', '+919876543210',
    'CORE_BANKING', 'SITE03', '2024-02-01', '2024-02-15'
);

-- Row 4: Corporate with some null lookup fields
INSERT INTO stg.customer (
    customer_code, obligor_code, business_segment, customer_segment, customer_type,
    customer_name,
    customer_creation_date,
    residence_country_code, domicile_country_code, incorporation_country_code,
    customer_sector, industry_code, organization_code,
    company_date_of_incorporation, company_registration_number, company_registration_exp_date,
    tax_number,
    nationality_code,
    residence_country_rating, domicile_country_rating, incorporation_country_rating,
    curr_address_1, curr_city, curr_state, curr_zipcode, curr_country_code,
    group_code, group_name,
    home_branch_code,
    customer_bank_code,
    customer_annual_turnover, customer_annual_income,
    interested_party_flag, hnw_flag, staff_flag, sme_flag, sme_category, sme_sub_category,
    customer_legal_status, suit_filed_flag,
    internal_rating,
    customer_risk_grading,
    resident_flag, glei, rm_code, rm_name, rm_state,
    customer_serial_number, cutomer_record_id, customer_pin, customer_telephone,
    source_system, site_code, business_date, load_date
) VALUES (
    'C004', 'OBL004', 'CORPORATE', 'SEG04', 'CORP',
    'Global Trading LLC',
    '2015-03-10',
    '784', '826', '682',
    'Trading', 'IND004', 'ORG004',
    '2005-07-20', 'REG22222', '2028-07-20',
    'TAX004',
    '682',
    'A', 'B', 'A',
    '100 Trade St', 'Riyadh', 'RH', '11564', '682',
    'GRP004', 'Global Group',
    'BR004',
    'BNK004',
    '10000000.00', '8000000.00',
    'N', 'Y', 'Y', 'Y', 'SME04', 'SUB06',
    'Active', 'N',
    'A',
    'RG04',
    'Y', 'GLEI004', 'RM004', 'David Lead', 'Active',
    'SN004', 'REC004', 'PIN004', '+966501234567',
    'CORE_BANKING', 'SITE04', '2024-03-01', '2024-03-15'
);

-- Row 5: Individual with null customer_type (tests lookup_fail validations)
INSERT INTO stg.customer (
    customer_code, obligor_code, business_segment, customer_segment, customer_type,
    customer_f_name, customer_l_name, customer_name,
    customer_creation_date, dob,
    residence_country_code, domicile_country_code, incorporation_country_code,
    nationality_code, gender_type,
    curr_address_1, curr_city, curr_country_code,
    home_branch_code,
    customer_bank_code,
    customer_annual_turnover, customer_annual_income,
    interested_party_flag, hnw_flag, staff_flag, sme_flag,
    customer_legal_status, suit_filed_flag,
    internal_rating,
    customer_risk_grading,
    resident_flag,
    customer_serial_number, cutomer_record_id, customer_pin, customer_telephone,
    source_system, site_code, business_date, load_date
) VALUES (
    'C005', 'OBL005', 'RETAIL', 'SEG99', NULL,
    'Eve', 'Tester', 'Eve Tester',
    '2022-05-01', '1990-07-15',
    '0840', '0840', '0840',
    '0840', 'M',
    '789 Test Rd', 'Chicago', '0840',
    'BR005',
    'BNK005',
    '50000.00', '30000.00',
    'N', 'N', 'N', 'N',
    'Active', 'N',
    'CCC',
    'RG05',
    'Y',
    'SN005', 'REC005', 'PIN005', '+13125551234',
    'CORE_BANKING', 'SITE05', '2024-04-01', '2024-04-15'
);
