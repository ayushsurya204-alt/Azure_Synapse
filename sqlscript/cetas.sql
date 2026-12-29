
-----------
--- CETAS
-----------

--CREATE EXTERNAL TABLE revenue_cetas
--WITH(
--    LOCATION = 'cetas_revenue',
--    DATA_SOURCE = raw_ext_source,
--    FILE_FORMAT = parquet_format
--)
--AS
--SELECT
--    *
--FROM
--    OPENROWSET(
--        BULK 'revenue',
--        DATA_SOURCE = 'raw_ext_source',
--        FORMAT = 'CSV',
--        PARSER_VERSION = '2.0',
--        HEADER_ROW = TRUE
--    ) as query1


CREATE EXTERNAL TABLE revenue_cetas
WITH
(
    LOCATION = 'cetas_revenue_v2',
    DATA_SOURCE = raw_ext_source,
    FILE_FORMAT = parquet_format
)
AS
SELECT
    Dealer_ID,
    Model_ID,
    Branch_ID,
    Date_ID
    -- Add your remaining columns here
FROM
    OPENROWSET
    (
        BULK 'revenue',
        DATA_SOURCE = 'raw_ext_source',
        FORMAT = 'CSV',
        PARSER_VERSION = '2.0',
        HEADER_ROW = TRUE
    )
    WITH
    (
        Dealer_ID VARCHAR(50) COLLATE Latin1_General_100_BIN2_UTF8,
        Model_ID VARCHAR(50) COLLATE Latin1_General_100_BIN2_UTF8,
        Branch_ID VARCHAR(50) COLLATE Latin1_General_100_BIN2_UTF8,
        Date_ID VARCHAR(50) COLLATE Latin1_General_100_BIN2_UTF8
    ) AS query1;

SELECT * FROM revenue_cetas;
