
---CREATE CREDENTIALS

CREATE DATABASE SCOPED CREDENTIAL suryacreds
WITH
    IDENTITY = 'Managed Identity'


------
-- CREATE EXTERNAL DATA SOURCE
------

CREATE EXTERNAL DATA SOURCE raw_ext_source
WITH
(
    LOCATION = 'https://suryasynapsestorage.dfs.core.windows.net/raw',
    CREDENTIAL = suryacreds
)


---------
--- CREATE PARQUET FILE FORMAT
--------

CREATE EXTERNAL FILE FORMAT parquet_format
WITH
(
    FORMAT_TYPE = PARQUET,
    DATA_COMPRESSION = 'org.apache.hadoop.io.compress.SnappyCodec'
)


------
-- CREATE EXTERNAL DATA SOURCE (ABFSS)
------

CREATE EXTERNAL DATA SOURCE raw_ext_source_abffs
WITH
(
    LOCATION = 'abfss://raw@suryasynapsestorage.dfs.core.windows.net/',
    CREDENTIAL = suryacreds
)
