#!/bin/bash

# "=========================================="
# "          Prerequisites                   "
# "=========================================="

# need to make sure installed
# sudo apt install awscli aws-vault

# to configure sso and profile details
# aws configure sso

# SSO session name (Recommended): sso-session
# SSO start URL [None]: https://xyz.awsapps.com/start
# SSO region [None]: eu-west-2
# SSO registration scopes: sso:account:access

# this will prompt to configure settings can use generated url link to authenticate
# keep a note of the -profile {your_profile} as every aws command requires it

# "=========================================="
# "          How to log in                   "
# "=========================================="

# log in to sso
# aws sso login --profile {your_profile}

# "=========================================="
# "          Bash script                     "
# "=========================================="

# get the user profile
read -p "Enter your user profile:" usr_input
default="--profile {your_profile}"
usr_profile=${usr_input:-$default}

# set the environment
ENV = development

# retrieve e.g. delta tables (parquet files) and save to parquet folder in current directory
for t in table1 table2; do
	aws s3 sync "s3://$ENV-parquet-data/$t/" "./parquet/$t/" $usr_profile
done

# retrieve csv files for folders in named e.g. table and save to csv folder in current directory
TABLE_NAMES = $(aws s3 ls "s3://$ENV-tables-data/" $usr_profile | awk '{print $2}' | grep -- '-table/$' | sed 's-#-table/##'

for c in TABLE_NAMES; do
	for t in table1 table 2; do
		aws s3 cp "s3://$ENV-tables-data/$c-table/$t.csv" "./csv/$t/$c.csv" $usr_profile
done

# "=========================================="
# "          When finished                   "
# "=========================================="

# log out of sso
# aws sso logout

