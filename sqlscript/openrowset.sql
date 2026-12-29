
-----
--- CREATE CREDENTIALS

CREATE DATABASE SCOPED CREDENTIAL suryacreds
WITH
    IDENTITY = 'Managed Identity'


------
-- CREATE EXTERNAL DATA SOURCE
----

CREATE EXTERNAL DATA SOURCE raw_ext_source
WITH
(
    LOCATION = 'https://suryasynapsestorage.dfs.core.windows.net/raw',
    CREDENTIAL = suryacreds
)


------
-- CREATE EXTERNAL FILE FORMAT
----

CREATE EXTERNAL FILE FORMAT csv_format
WITH
(
    FORMAT_TYPE = DELIMITEDTEXT,
    FORMAT_OPTIONS
    (
        FIELD_TERMINATOR = ''
    )
)


------
---- OPENROWSET FUNCTION
----

SELECT
    *
FROM
    OPENROWSET(
        BULK 'revenue',
        DATA_SOURCE = 'raw_ext_source',
        FORMAT = 'CSV',
        PARSER_VERSION = '2.0',
        HEADER_ROW = TRUE
    ) AS query1


---------
--- CREATE PARQUET FILE FORMAT
--------

CREATE EXTERNAL FILE FORMAT parquet_format
WITH
(
    FORMAT_TYPE = PARQUET,
    DATA_COMPRESSION = 'org.apache.hadoop.io.compress.SnappyCodec'
)


----------------------

CREATE EXTERNAL FILE FORMAT csv_format2
WITH
(
    FORMAT_TYPE = DELIMITEDTEXT,
    FORMAT_OPTIONS
    (
        FIELD_TERMINATOR = ',',
        STRING_DELIMITER = '"',
        FIRST_ROW = 2
    )
)
