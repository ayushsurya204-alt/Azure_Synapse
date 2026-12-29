
CREATE EXTERNAL TABLE parquet_table2
(
    Dealer_ID VARCHAR(4000),
    Model_ID VARCHAR(4000),
    Branch_ID VARCHAR(4000),
    Date_ID VARCHAR(4000),
    Units_Sold BIGINT,
    Revenue BIGINT
)
WITH
(
    LOCATION = 'cetas_revenue_v2',
    DATA_SOURCE = raw_ext_source_abffs,
    FILE_FORMAT = parquet_format
)


----- CTAS (POLYBASE)

CREATE TABLE poly_table
WITH
(
    DISTRIBUTION = ROUND_ROBIN
)
AS
SELECT * FROM parquet_table2

SELECT * FROM poly_table
