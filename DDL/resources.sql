-- snow flake doesnt know to raed file type 
-- used to create CSV fiele type
CREATE FILE FORMAT IF NOT EXISTS csv_format
  TYPE = 'CSV' 
  FIELD_DELIMITER = ','
  SKIP_HEADER = 1
  ERROR_ON_COLUMN_COUNT_MISMATCH = FALSE;

SHOW FILE FORMATS;

-- CRAETING STAGES 
CREATE OR REPLACE STAGE snowstage
FILE_FORMAT = csv_format
URL='your_s3_bucket_path';
    
SHOW STAGES;

COPY INTO <your_table_name> -- the table name from snowflake database
FRoM @snowstage
FILES=('your_file_name.csv') -- the same file name from S3
CREDENTIALS=(aws_key_id = 'yourkey', aws_secret_key = 'yoursecretkey'); -- FROM AWS IAM USER 

