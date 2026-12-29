
------
-- COPY INTO
------

CREATE TABLE copy_into_table
(
    Dealer_ID VARCHAR(4000),
    Model_ID VARCHAR(4000),
    Branch_ID VARCHAR(4000),
    Date_ID VARCHAR(4000),
    Units_Sold VARCHAR(4000),
    Revenue VARCHAR(4000)
)
WITH
(
    DISTRIBUTION = ROUND_ROBIN
)

--------
---- LOADING DATA
-------

COPY INTO copy_into_table
(
    Dealer_ID 1,
    Model_ID 2,
    Branch_ID 3,
    Date_ID 4,
    Units_Sold 5,
    Revenue 6
)
FROM 'https://suryasynapsestorage.dfs.core.windows.net/raw/cetas_revenue_v2/'
WITH
(
    FILE_TYPE = 'PARQUET',
    CREDENTIAL = (IDENTITY = 'Managed Identity')
)


SELECT * FROM copy_into_table
