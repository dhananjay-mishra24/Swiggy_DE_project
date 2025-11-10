-- use sysadmin role

use role sysadmin;

-- create development sandbox database/schema if does not exist
create database if not exists sandbox;
use database sandbox;


create schema if not exists stage_sch;
create schema if not exists clean_sch;
create schema if not exists consumption_sch;
create schema if not exists common;

use schema stage_sch;

-- Let us create a csv file format
create file format if not exists stage_sch.csv_file_format
    type = 'csv'
    compression = 'auto'
    field_delimiter = ','
    record_delimiter = '\n'
    skip_header = 1
    field_optionally_enclosed_by = '\042'
    null_if = ('\N');

-- Let us create a stage
create stage stage_sch.csv_stg
    directory = (enable=true)
    comment = 'this is the snowflake internal stage'


-- Let us create some policy tag and masking policy
create or replace tag
    common.pii_policy_tag
    allowed_values 'PII','PRICE','SENSITIVE','EMAIL'
    comment = 'This is a PII policy tag object';

create or replace masking policy
    common.pii_masking_policy as (pii_text string)
    returns string ->
    to_varchar('** PII **');

create or replace masking policy
    common.email_masking_policy as (email_text string)
    returns string ->
    to_varchar('** EMAIL **');

create or replace masking policy
    common.phone_masking_policy as (phone_text string)
    returns string ->
    to_varchar('** Phone **');


