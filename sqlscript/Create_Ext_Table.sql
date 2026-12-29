
------------
--- CREATE EXTERNAL TABLE
------------

CREATE EXTERNAL TABLE revenue_ext_table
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
    LOCATION = 'revenue',
    DATA_SOURCE = raw_ext_source,
    FILE_FORMAT = csv_format
)

SELECT * FROM revenue_ext_table

-------------------------------

CREATE EXTERNAL TABLE revenue_ext_table2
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
    LOCATION = 'revenue',
    DATA_SOURCE = raw_ext_source,
    FILE_FORMAT = csv_format2
)

SELECT * FROM revenue_ext_table2
