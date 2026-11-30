SELECT
    pid,
    state,
    NOW() - query_start AS running_time,
    wait_event_type,
    wait_event,
    LEFT(query, 100) AS query_preview
FROM pg_stat_activity
WHERE datname = 'SDI_DWH'
  AND state = 'active'
  AND query ILIKE '%INSERT INTO public."Fact_Sales"%';

  SELECT
    COUNT(*) AS inserted_rows
FROM public."Fact_Sales";

SELECT
    pid,
    state,
    NOW() - query_start AS running_time,
    wait_event_type,
    wait_event
FROM pg_stat_activity
WHERE pid = 9484;


SELECT
    relname,
    n_live_tup,
    n_dead_tup
FROM pg_stat_user_tables
WHERE relname = 'Fact_Sales';

SELECT pg_cancel_backend(9484);

SELECT COUNT(*)
FROM public."Fact_Sales";


CREATE TEMP TABLE temp_junk_flag_lookup AS
SELECT
    jsonb_build_array(
        "ReturnFlag",
        "SaleStatus",
        "PaymentMethod",
        "EcomDeliveryStatus",
        "PayerType",
        "SourceSystem"
    )::TEXT AS "FlagKey",
    "TransactionFlagsSK"
FROM public."Junk_Dim_TransactionFlags";

CREATE INDEX idx_temp_flag_key
ON temp_junk_flag_lookup ("FlagKey");

ANALYZE temp_junk_flag_lookup;

SELECT COUNT(*)
FROM temp_junk_flag_lookup;

EXPLAIN
SELECT
    s."SalesTransactionID",
    j."TransactionFlagsSK"
FROM staging.pharmacy_sales_data s
JOIN temp_junk_flag_lookup j
    ON j."FlagKey" = jsonb_build_array(
        LEFT(s."ReturnFlag", 1),
        s."SaleStatus",
        s."PaymentMethod",
        s."EcommerceDeliveryStatus",
        s."PayerType",
        s."SourceSystem"
    )::TEXT;


INSERT INTO public."Fact_Sales" (
    "DateKey",
    "MedicineSK",
    "PharmacySK",
    "TransactionFlagsSK",
    "SalesTransactionID",
    "PharmacyOrderID",
    "QuantitySoldPacks",
    "UnitRetailPriceUSD",
    "GrossSalesAmountUSD",
    "DiscountAmountUSD",
    "NetSalesAmountUSD",
    "SalesTaxUSD",
    "CostOfGoodsSoldUSD",
    "GrossMarginUSD",
    "ReturnedQuantityPacks",
    "DaysToExpiryAtSale"
)
SELECT
    TO_CHAR(s."SalesDate"::DATE, 'YYYYMMDD')::INT,
    m."MedicineSK",
    p."PharmacySK",
    j."TransactionFlagsSK",
    s."SalesTransactionID",
    s."PharmacyOrderID",
    s."QuantitySoldPacks"::INT,
    s."UnitRetailPriceUSD"::DECIMAL(10,2),
    s."GrossSalesAmountUSD"::DECIMAL(10,2),
    s."DiscountAmountUSD"::DECIMAL(10,2),
    s."NetSalesAmountUSD"::DECIMAL(10,2),
    s."SalesTaxUSD"::DECIMAL(10,2),
    s."CostOfGoodsSoldUSD"::DECIMAL(10,2),
    s."GrossMarginUSD"::DECIMAL(10,2),
    s."ReturnedQuantityPacks"::INT,
    s."DaysToExpiryAtSale"::INT
FROM staging.pharmacy_sales_data s
JOIN public."Dim_Date" d
    ON d."FullDate" = s."SalesDate"::DATE
JOIN public."Dim_Medicine" m
    ON m."MedicineID" = s."MedicineID"
JOIN public."Dim_Pharmacy" p
    ON p."PharmacyID" = s."PharmacyID"
JOIN temp_junk_flag_lookup j
    ON j."FlagKey" = jsonb_build_array(
        LEFT(s."ReturnFlag", 1),
        s."SaleStatus",
        s."PaymentMethod",
        s."EcommerceDeliveryStatus",
        s."PayerType",
        s."SourceSystem"
    )::TEXT;

SELECT COUNT(*) 
FROM public."Fact_Sales";