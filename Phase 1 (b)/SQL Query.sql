create schema staging;

create schema if not exists staging;

# checking if staging schema is created

select schema_name 
from information_schema.schemata
where schema_name = 'staging';

# creating tables

CREATE TABLE staging.master_data (
    "MedicineID" TEXT,
    "InternalSKU" TEXT,
    "GTIN14" TEXT,
    "GenericName" TEXT,
    "FictionalBrandName" TEXT,
    "DiseaseCategory" TEXT,
    "ICD10Category" TEXT,
    "ATCCode" TEXT,
    "TherapeuticClass" TEXT,
    "DosageForm" TEXT,
    "Strength" TEXT,
    "RouteOfAdministration" TEXT,
    "PackSize" TEXT,
    "BaseUnitOfMeasure" TEXT,
    "PrescriptionClass" TEXT,
    "ControlledMedicineFlag" TEXT,
    "ColdChainFlag" TEXT,
    "StorageMinTempC" TEXT,
    "StorageMaxTempC" TEXT,
    "MaxHumidityPct" TEXT,
    "ShelfLifeMonths" TEXT,
    "MinimumRemainingShelfLifeDays" TEXT,
    "PrimarySupplierID" TEXT,
    "PrimaryPlantID" TEXT,
    "ManufacturingLeadTimeDays" TEXT,
    "StandardBatchSizePacks" TEXT,
    "SafetyStockDays" TEXT,
    "ReorderReviewCycleDays" TEXT,
    "UnitManufacturingCostUSD" TEXT,
    "WholesalePriceUSD" TEXT,
    "RecommendedRetailPriceUSD" TEXT,
    "ProductStatus" TEXT,
    "EffectiveFromDate" TEXT,
    "SourceSystem" TEXT
);

CREATE TABLE staging.warehouse_data (
    "InventorySnapshotID" TEXT,
    "SnapshotDate" TEXT,
    "WarehouseLotID" TEXT,
    "InboundShipmentID" TEXT,
    "InboundShipmentLineNumber" TEXT,
    "ProductionBatchID" TEXT,
    "MedicineID" TEXT,
    "GTIN14" TEXT,
    "WarehouseID" TEXT,
    "WarehouseGLN" TEXT,
    "WarehouseName" TEXT,
    "StorageZoneID" TEXT,
    "StorageCondition" TEXT,
    "BatchExpiryDate" TEXT,
    "DaysToExpiry" TEXT,
    "InventoryStatus" TEXT,
    "OpeningQuantityPacks" TEXT,
    "ReceivedQuantityPacks" TEXT,
    "PutawayQuantityPacks" TEXT,
    "QuarantineQuantityPacks" TEXT,
    "AvailableQuantityPacks" TEXT,
    "ReservedQuantityPacks" TEXT,
    "PickedQuantityPacks" TEXT,
    "ShippedQuantityPacks" TEXT,
    "TransferInQuantityPacks" TEXT,
    "TransferOutQuantityPacks" TEXT,
    "DamagedQuantityPacks" TEXT,
    "ExpiredQuantityPacks" TEXT,
    "AdjustmentQuantityPacks" TEXT,
    "ClosingQuantityPacks" TEXT,
    "StockoutFlag" TEXT,
    "NearExpiryFlag" TEXT,
    "FEFOComplianceFlag" TEXT,
    "CycleCountPerformedFlag" TEXT,
    "CycleCountVariancePacks" TEXT,
    "DockToStockHours" TEXT,
    "OrderPickingAccuracyPct" TEXT,
    "AllocatedBinCapacityPacks" TEXT,
    "WarehouseTotalCapacityPacks" TEXT,
    "WarehouseActivityStatus" TEXT,
    "SourceSystem" TEXT
);

CREATE TABLE staging.hospital_demand_data (
    "HospitalDemandRecordID" TEXT,
    "DemandMonth" TEXT,
    "HospitalID" TEXT,
    "HospitalGLN" TEXT,
    "HospitalName" TEXT,
    "HospitalType" TEXT,
    "HospitalPharmacyID" TEXT,
    "City" TEXT,
    "State" TEXT,
    "CountryCode" TEXT,
    "LicensedBeds" TEXT,
    "ICUBeds" TEXT,
    "AverageOccupancyRatePct" TEXT,
    "TraumaLevel" TEXT,
    "CatchmentPopulation" TEXT,
    "MedicineID" TEXT,
    "GTIN14" TEXT,
    "GenericName" TEXT,
    "DiseaseCategory" TEXT,
    "ICD10Category" TEXT,
    "EstimatedDiseaseCases" TEXT,
    "DiseaseRelatedAdmissions" TEXT,
    "OutpatientEncounters" TEXT,
    "ForecastDemandPacks" TEXT,
    "RequestedQuantityPacks" TEXT,
    "ApprovedQuantityPacks" TEXT,
    "ReceivedQuantityPacks" TEXT,
    "EmergencyRequestQuantityPacks" TEXT,
    "OpeningStockPacks" TEXT,
    "DispensedQuantityPacks" TEXT,
    "ConsumedQuantityPacks" TEXT,
    "WastageQuantityPacks" TEXT,
    "ClosingStockPacks" TEXT,
    "UnfulfilledDemandPacks" TEXT,
    "StockoutDays" TEXT,
    "ServiceLevelPct" TEXT,
    "MedicationRequestStatus" TEXT,
    "FormularyStatus" TEXT,
    "AverageLeadTimeDays" TEXT,
    "DemandTrendIndex" TEXT,
    "SourceSystem" TEXT
);

CREATE TABLE staging.pharmacy_sales_data (
    "SalesTransactionID" TEXT,
    "SalesDate" TEXT,
    "SalesTimestampUTC" TEXT,
    "SalesChannel" TEXT,
    "PharmacyID" TEXT,
    "PharmacyGLN" TEXT,
    "PharmacyName" TEXT,
    "PharmacyType" TEXT,
    "HospitalID" TEXT,
    "PharmacyCity" TEXT,
    "PharmacyState" TEXT,
    "CountryCode" TEXT,
    "PharmacyOrderID" TEXT,
    "PharmacyDeliveryID" TEXT,
    "PharmacyDeliveryDate" TEXT,
    "DeliveryQuantityPacks" TEXT,
    "DeliveryOTIFFlag" TEXT,
    "WarehouseLotID" TEXT,
    "SourceWarehouseID" TEXT,
    "ProductionBatchID" TEXT,
    "MedicineID" TEXT,
    "GTIN14" TEXT,
    "DiseaseCategory" TEXT,
    "GenericName" TEXT,
    "BatchExpiryDate" TEXT,
    "DaysToExpiryAtSale" TEXT,
    "QuantitySoldPacks" TEXT,
    "UnitRetailPriceUSD" TEXT,
    "GrossSalesAmountUSD" TEXT,
    "DiscountAmountUSD" TEXT,
    "NetSalesAmountUSD" TEXT,
    "SalesTaxUSD" TEXT,
    "CostOfGoodsSoldUSD" TEXT,
    "GrossMarginUSD" TEXT,
    "PromotionCode" TEXT,
    "PrescriptionRequiredFlag" TEXT,
    "PrescriptionID" TEXT,
    "CustomerSegment" TEXT,
    "PayerType" TEXT,
    "PaymentMethod" TEXT,
    "EcommerceDeliveryStatus" TEXT,
    "ReturnFlag" TEXT,
    "ReturnedQuantityPacks" TEXT,
    "SaleStatus" TEXT,
    "SourceSystem" TEXT
);

# checking tables are created

select table_name
FROM information_schema.tables
WHERE table_schema = 'staging'
ORDER BY table_name;

# checking my data (loaded correctly or not)

# checking null values

SELECT 'master_data' AS dataset, COUNT(*) AS missing_ids
FROM staging.master_data
WHERE NULLIF(TRIM("MedicineID"), '') IS NULL

UNION ALL

SELECT 'pharmacy_sales_data', COUNT(*)
FROM staging.pharmacy_sales_data
WHERE NULLIF(TRIM("MedicineID"), '') IS NULL

UNION ALL

SELECT 'hospital_demand_data', COUNT(*)
FROM staging.hospital_demand_data
WHERE NULLIF(TRIM("MedicineID"), '') IS NULL

UNION ALL

SELECT 'warehouse_data', COUNT(*)
FROM staging.warehouse_data
WHERE NULLIF(TRIM("MedicineID"), '') IS NULL;

# checking invalid sales prices

SELECT COUNT(*) AS invalid_price_records
FROM staging.pharmacy_sales_data
WHERE
    NULLIF(TRIM("UnitRetailPriceUSD"), '') IS NULL
    OR TRIM("UnitRetailPriceUSD") !~ '^[0-9]+(\.[0-9]+)?$'
    OR TRIM("UnitRetailPriceUSD")::NUMERIC <= 0;

# data format

SELECT "SalesDate"
FROM staging.pharmacy_sales_data
LIMIT 10;

# validating sales data

SELECT COUNT(*) AS invalid_sales_dates
FROM staging.pharmacy_sales_data
WHERE NOT pg_input_is_valid(TRIM("SalesDate"), 'date');

# date column

SELECT
    COUNT(*) FILTER (
        WHERE NOT pg_input_is_valid(TRIM("SnapshotDate"), 'date')
    ) AS invalid_snapshot_dates,
    COUNT(*) FILTER (
        WHERE NOT pg_input_is_valid(TRIM("BatchExpiryDate"), 'date')
    ) AS invalid_expiry_dates
FROM staging.warehouse_data;

SELECT COUNT(*) AS invalid_demand_months
FROM staging.hospital_demand_data
WHERE NOT pg_input_is_valid(TRIM("DemandMonth"), 'date');


# creating dimention table
1) dim_date

CREATE TABLE public."Dim_Date" (
    "DateKey" INT PRIMARY KEY,
    "FullDate" DATE UNIQUE NOT NULL,
    "Day" INT,
    "Month" INT,
    "MonthName" VARCHAR(15),
    "Quarter" INT,
    "Year" INT,
    "DayOfWeek" VARCHAR(10),
    "IsWeekend" CHAR(1),
    "FiscalYear" INT,
    "FiscalQuarter" INT
);

2) din_medicine

CREATE TABLE public."Dim_Medicine" (
    "MedicineSK" INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    "MedicineID" VARCHAR(20) NOT NULL,
    "InternalSKU" VARCHAR(30),
    "GTIN14" VARCHAR(14),
    "GenericName" VARCHAR(100),
    "ICD10Code" VARCHAR(20),
    "DiseaseCat" VARCHAR(100),
    "TherapeuticClass" VARCHAR(100),
    "DosageStrength" VARCHAR(50),
    "AdminRoute" VARCHAR(50),
    "PackSize" INT,
    "PackUnit" VARCHAR(20),
    "PrescClass" VARCHAR(20),
    "LegalControl" CHAR(1),
    "ColdChain" CHAR(1),
    "ShelfLifeMonths" INT,
    "UnitMfgCostUSD" DECIMAL(10,2),
    "WholesalePriceUSD" DECIMAL(10,2),
    "RetailPriceUSD" DECIMAL(10,2),
    "ValidFrom" DATE,
    "ValidTo" DATE,
    "IsCurrent" CHAR(1),
    UNIQUE ("MedicineID", "ValidFrom")
);

3) dim_warehouse

CREATE TABLE public."Dim_Warehouse" (
    "WarehouseSK" INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    "WarehouseID" VARCHAR(20) NOT NULL,
    "StorageZoneID" VARCHAR(30) NOT NULL,
    "WarehouseName" VARCHAR(100),
    "Region" VARCHAR(30),
    "TempZone" VARCHAR(30),
    "StorageConditionRaw" VARCHAR(30),
    "InventoryStatus" VARCHAR(30),
    "NearExpiryFlag" CHAR(1),
    "ValidFrom" DATE,
    "ValidTo" DATE,
    "IsCurrent" CHAR(1),
    UNIQUE ("WarehouseID", "StorageZoneID", "ValidFrom")
);

4) dim_pharmacy

CREATE TABLE public."Dim_Pharmacy" (
    "PharmacySK" INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    "PharmacyID" VARCHAR(13) NOT NULL,
    "PharmacyGLN" VARCHAR(13),
    "PharmacyName" VARCHAR(50),
    "PharmaType" VARCHAR(30),
    "Channel" VARCHAR(100),
    "PharmacyCity" VARCHAR(50),
    "StateCode" CHAR(2),
    "SourceWarehouseSK" INT,
    "PayerType" VARCHAR(50),
    "PaymentMethod" VARCHAR(30),
    "EcomDeliveryStatus" VARCHAR(20),
    "ReturnFlag" CHAR(1),
    "SaleStatus" VARCHAR(30),
    "SourceSystem" VARCHAR(30),
    "ValidFrom" DATE,
    "ValidTo" DATE,
    "IsCurrent" CHAR(1),
    UNIQUE ("PharmacyID", "ValidFrom")
);

5) dim_hospital

CREATE TABLE public."Dim_Hospital" (
    "HospitalSK" INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    "HospitalID" VARCHAR(20) NOT NULL,
    "HospitalName" VARCHAR(100),
    "HospitalType" VARCHAR(50),
    "HospitalCity" VARCHAR(50),
    "StateCode" CHAR(2),
    "HospitalPharmacySK" INT,
    "TraumaLevel" VARCHAR(30),
    "RequestStatus" VARCHAR(30),
    "ValidFrom" DATE,
    "ValidTo" DATE,
    "IsCurrent" CHAR(1),
    UNIQUE ("HospitalID", "ValidFrom")
);

6) junk_dim

CREATE TABLE public."Junk_Dim_TransactionFlags" (
    "TransactionFlagsSK" INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    "ReturnFlag" CHAR(1),
    "SaleStatus" VARCHAR(30),
    "PaymentMethod" VARCHAR(30),
    "EcomDeliveryStatus" VARCHAR(20),
    "PayerType" VARCHAR(50),
    "SourceSystem" VARCHAR(30),
    UNIQUE (
        "ReturnFlag",
        "SaleStatus",
        "PaymentMethod",
        "EcomDeliveryStatus",
        "PayerType",
        "SourceSystem"
    )
);

# verifyong all dim tables

SELECT table_name
FROM information_schema.tables
WHERE table_schema = 'public'
  AND table_name IN (
      'Dim_Date',
      'Dim_Medicine',
      'Dim_Warehouse',
      'Dim_Pharmacy',
      'Dim_Hospital',
      'Junk_Dim_TransactionFlags'
  )
ORDER BY table_name;


# populating dim_medicine

INSERT INTO public."Dim_Medicine" (
    "MedicineID",
    "InternalSKU",
    "GTIN14",
    "GenericName",
    "ICD10Code",
    "DiseaseCat",
    "TherapeuticClass",
    "DosageStrength",
    "AdminRoute",
    "PackSize",
    "PackUnit",
    "PrescClass",
    "LegalControl",
    "ColdChain",
    "ShelfLifeMonths",
    "UnitMfgCostUSD",
    "WholesalePriceUSD",
    "RetailPriceUSD",
    "ValidFrom",
    "ValidTo",
    "IsCurrent"
)
SELECT DISTINCT
    "MedicineID",
    "InternalSKU",
    "GTIN14",
    "GenericName",
    "ICD10Category",
    "DiseaseCategory",
    "TherapeuticClass",
    CONCAT("DosageForm", ' ', "Strength"),
    "RouteOfAdministration",
    NULLIF("PackSize", '')::INT,
    "BaseUnitOfMeasure",
    "PrescriptionClass",
    LEFT("ControlledMedicineFlag", 1),
    LEFT("ColdChainFlag", 1),
    NULLIF("ShelfLifeMonths", '')::INT,
    NULLIF("UnitManufacturingCostUSD", '')::DECIMAL(10,2),
    NULLIF("WholesalePriceUSD", '')::DECIMAL(10,2),
    NULLIF("RecommendedRetailPriceUSD", '')::DECIMAL(10,2),
    NULLIF("EffectiveFromDate", '')::DATE,
    NULL::DATE,
    'Y'
FROM staging.master_data
WHERE "MedicineID" IS NOT NULL
  AND TRIM("MedicineID") <> ''
ON CONFLICT ("MedicineID", "ValidFrom") DO NOTHING;

# verifying

SELECT COUNT(*) AS total_medicines
FROM public."Dim_Medicine";

# populate dim_warehouse

INSERT INTO public."Dim_Warehouse" (
    "WarehouseID",
    "StorageZoneID",
    "WarehouseName",
    "Region",
    "TempZone",
    "StorageConditionRaw",
    "InventoryStatus",
    "NearExpiryFlag",
    "ValidFrom",
    "ValidTo",
    "IsCurrent"
)
SELECT DISTINCT ON ("WarehouseID", "StorageZoneID")
    "WarehouseID",
    "StorageZoneID",
    "WarehouseName",
    NULL,
    "StorageCondition",
    "StorageCondition",
    "InventoryStatus",
    LEFT("NearExpiryFlag", 1),
    NULLIF("SnapshotDate", '')::DATE,
    NULL::DATE,
    'Y'
FROM staging.warehouse_data
WHERE "WarehouseID" IS NOT NULL
  AND TRIM("WarehouseID") <> ''
  AND "StorageZoneID" IS NOT NULL
  AND TRIM("StorageZoneID") <> ''
ORDER BY
    "WarehouseID",
    "StorageZoneID",
    "SnapshotDate" DESC
ON CONFLICT ("WarehouseID", "StorageZoneID", "ValidFrom") DO NOTHING;

# verifying

SELECT COUNT(*) AS total_warehouse_zones
FROM public."Dim_Warehouse";


# populate dim_pharmact

INSERT INTO public."Dim_Pharmacy" (
    "PharmacyID",
    "PharmacyGLN",
    "PharmacyName",
    "PharmaType",
    "Channel",
    "PharmacyCity",
    "StateCode",
    "SourceWarehouseSK",
    "PayerType",
    "PaymentMethod",
    "EcomDeliveryStatus",
    "ReturnFlag",
    "SaleStatus",
    "SourceSystem",
    "ValidFrom",
    "ValidTo",
    "IsCurrent"
)
SELECT DISTINCT ON ("PharmacyID")
    "PharmacyID",
    "PharmacyGLN",
    "PharmacyName",
    "PharmacyType",
    "SalesChannel",
    "PharmacyCity",
    "PharmacyState",
    NULL::INT,
    "PayerType",
    "PaymentMethod",
    "EcommerceDeliveryStatus",
    LEFT("ReturnFlag", 1),
    "SaleStatus",
    "SourceSystem",
    NULLIF("SalesDate", '')::DATE,
    NULL::DATE,
    'Y'
FROM staging.pharmacy_sales_data
WHERE "PharmacyID" IS NOT NULL
  AND TRIM("PharmacyID") <> ''
ORDER BY
    "PharmacyID",
    "SalesDate" DESC
ON CONFLICT ("PharmacyID", "ValidFrom") DO NOTHING;

# verifyin

SELECT COUNT(*) AS total_pharmacies
FROM public."Dim_Pharmacy";

# populate dim_hospital

INSERT INTO public."Dim_Hospital" (
    "HospitalID",
    "HospitalName",
    "HospitalType",
    "HospitalCity",
    "StateCode",
    "HospitalPharmacySK",
    "TraumaLevel",
    "RequestStatus",
    "ValidFrom",
    "ValidTo",
    "IsCurrent"
)
SELECT DISTINCT ON ("HospitalID")
    "HospitalID",
    "HospitalName",
    "HospitalType",
    "City",
    "State",
    NULL::INT,
    "TraumaLevel",
    "MedicationRequestStatus",
    TO_DATE("DemandMonth", 'MM/DD/YYYY'),
    NULL::DATE,
    'Y'
FROM staging.hospital_demand_data
WHERE "HospitalID" IS NOT NULL
  AND TRIM("HospitalID") <> ''
ORDER BY
    "HospitalID",
    TO_DATE("DemandMonth", 'MM/DD/YYYY') DESC
ON CONFLICT ("HospitalID", "ValidFrom") DO NOTHING;

# verifyonhg

SELECT COUNT(*) AS total_hospitals
FROM public."Dim_Hospital";

# populate junk_dim

INSERT INTO public."Junk_Dim_TransactionFlags" (
    "ReturnFlag",
    "SaleStatus",
    "PaymentMethod",
    "EcomDeliveryStatus",
    "PayerType",
    "SourceSystem"
)
SELECT DISTINCT
    LEFT("ReturnFlag", 1),
    "SaleStatus",
    "PaymentMethod",
    "EcommerceDeliveryStatus",
    "PayerType",
    "SourceSystem"
FROM staging.pharmacy_sales_data
ON CONFLICT (
    "ReturnFlag",
    "SaleStatus",
    "PaymentMethod",
    "EcomDeliveryStatus",
    "PayerType",
    "SourceSystem"
) DO NOTHING;


# verifying

SELECT COUNT(*) AS total_transaction_flag_combinations
FROM public."Junk_Dim_TransactionFlags";


# populate dim_date
# min and max dates across the 3 data sets now

SELECT
    MIN("SalesDate") AS min_sales_date,
    MAX("SalesDate") AS max_sales_date
FROM staging.pharmacy_sales_data;

SELECT
    MIN(TO_DATE("DemandMonth", 'MM/DD/YYYY')) AS min_demand_date,
    MAX(TO_DATE("DemandMonth", 'MM/DD/YYYY')) AS max_demand_date
FROM staging.hospital_demand_data;

SELECT
    MIN(TO_DATE("SnapshotDate", 'MM/DD/YYYY')) AS min_snapshot_date,
    MAX(TO_DATE("SnapshotDate", 'MM/DD/YYYY')) AS max_snapshot_date
FROM staging.warehouse_data;

SELECT
    MIN("SnapshotDate") AS min_snapshot_date,
    MAX("SnapshotDate") AS max_snapshot_date
FROM staging.warehouse_data;


INSERT INTO public."Dim_Date" (
    "DateKey",
    "FullDate",
    "Day",
    "Month",
    "MonthName",
    "Quarter",
    "Year",
    "DayOfWeek",
    "IsWeekend",
    "FiscalYear",
    "FiscalQuarter"
)
SELECT
    TO_CHAR(d, 'YYYYMMDD')::INT,
    d,
    EXTRACT(DAY FROM d)::INT,
    EXTRACT(MONTH FROM d)::INT,
    TO_CHAR(d, 'Month'),
    EXTRACT(QUARTER FROM d)::INT,
    EXTRACT(YEAR FROM d)::INT,
    TO_CHAR(d, 'Day'),
    CASE
        WHEN EXTRACT(ISODOW FROM d) IN (6, 7) THEN 'Y'
        ELSE 'N'
    END,
    EXTRACT(YEAR FROM d)::INT,
    EXTRACT(QUARTER FROM d)::INT
FROM GENERATE_SERIES(
    DATE '2023-01-01',
    DATE '2025-12-31',
    INTERVAL '1 day'
) AS dates(d)
ON CONFLICT ("DateKey") DO NOTHING;

# verfyiinh

SELECT COUNT(*) AS total_dates
FROM public."Dim_Date";


# creating fact tables

1) fact_sales

# verifying sales records have same dimension

SELECT
    COUNT(*) AS total_sales_records,
    COUNT(m."MedicineSK") AS matched_medicines,
    COUNT(p."PharmacySK") AS matched_pharmacies
FROM staging.pharmacy_sales_data s
LEFT JOIN public."Dim_Medicine" m
    ON s."MedicineID" = m."MedicineID"
LEFT JOIN public."Dim_Pharmacy" p
    ON s."PharmacyID" = p."PharmacyID";

# validate all sales dimension keys

SELECT
    COUNT(*) AS total_sales,

    COUNT(*) FILTER (
        WHERE NOT EXISTS (
            SELECT 1
            FROM public."Dim_Date" d
            WHERE d."FullDate" = s."SalesDate"::DATE
        )
    ) AS missing_dates,

    COUNT(*) FILTER (
        WHERE NOT EXISTS (
            SELECT 1
            FROM public."Junk_Dim_TransactionFlags" j
            WHERE j."ReturnFlag" IS NOT DISTINCT FROM LEFT(s."ReturnFlag", 1)
              AND j."SaleStatus" IS NOT DISTINCT FROM s."SaleStatus"
              AND j."PaymentMethod" IS NOT DISTINCT FROM s."PaymentMethod"
              AND j."EcomDeliveryStatus" IS NOT DISTINCT FROM s."EcommerceDeliveryStatus"
              AND j."PayerType" IS NOT DISTINCT FROM s."PayerType"
              AND j."SourceSystem" IS NOT DISTINCT FROM s."SourceSystem"
        )
    ) AS missing_transaction_flags

FROM staging.pharmacy_sales_data s;

# creating fact tables

CREATE TABLE IF NOT EXISTS public."Fact_Sales" (
    "SalesFactSK" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    "DateKey" INT REFERENCES public."Dim_Date"("DateKey"),
    "MedicineSK" INT REFERENCES public."Dim_Medicine"("MedicineSK"),
    "PharmacySK" INT REFERENCES public."Dim_Pharmacy"("PharmacySK"),
    "TransactionFlagsSK" INT REFERENCES public."Junk_Dim_TransactionFlags"("TransactionFlagsSK"),
    "SalesTransactionID" VARCHAR(50),
    "PharmacyOrderID" VARCHAR(50),
    "QuantitySoldPacks" INT,
    "UnitRetailPriceUSD" DECIMAL(10,2),
    "GrossSalesAmountUSD" DECIMAL(10,2),
    "DiscountAmountUSD" DECIMAL(10,2),
    "NetSalesAmountUSD" DECIMAL(10,2),
    "SalesTaxUSD" DECIMAL(10,2),
    "CostOfGoodsSoldUSD" DECIMAL(10,2),
    "GrossMarginUSD" DECIMAL(10,2),
    "ReturnedQuantityPacks" INT,
    "DaysToExpiryAtSale" INT
);

# loading sales records
# done on new tab

# creating fact_hospital

CREATE TABLE IF NOT EXISTS public."Fact_HospitalDemand" (
    "DemandFactSK" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,

    "DateKey" INT REFERENCES public."Dim_Date"("DateKey"),
    "MedicineSK" INT REFERENCES public."Dim_Medicine"("MedicineSK"),
    "HospitalSK" INT REFERENCES public."Dim_Hospital"("HospitalSK"),

    "HospitalDemandRecordID" VARCHAR(50),

    "ForecastDemandPacks" INT,
    "RequestedQuantityPacks" INT,
    "ReceivedQuantityPacks" INT,
    "ConsumedQuantityPacks" INT,
    "WastageQuantityPacks" INT,
    "ClosingStockPacks" INT,
    "UnfulfilledDemandPacks" INT,
    "StockoutDays" INT,
    "AverageLeadTimeDays" DECIMAL(10,2),
    "ServiceLevelPct" DECIMAL(10,2)
);

# verifying

SELECT DISTINCT "DemandMonth"
FROM staging.hospital_demand_data
LIMIT 10;

# validating dimension matching

SELECT
    COUNT(*) AS total_records,
    COUNT(d."DateKey") AS matched_dates,
    COUNT(m."MedicineSK") AS matched_medicines,
    COUNT(h."HospitalSK") AS matched_hospitals
FROM staging.hospital_demand_data s
LEFT JOIN public."Dim_Date" d
    ON d."FullDate" = TO_DATE(s."DemandMonth", 'MM/DD/YYYY')
LEFT JOIN public."Dim_Medicine" m
    ON m."MedicineID" = s."MedicineID"
LEFT JOIN public."Dim_Hospital" h
    ON h."HospitalID" = s."HospitalID";

#inserting in fact_hospital

INSERT INTO public."Fact_HospitalDemand" (
    "DateKey",
    "MedicineSK",
    "HospitalSK",
    "HospitalDemandRecordID",
    "ForecastDemandPacks",
    "RequestedQuantityPacks",
    "ReceivedQuantityPacks",
    "ConsumedQuantityPacks",
    "WastageQuantityPacks",
    "ClosingStockPacks",
    "UnfulfilledDemandPacks",
    "StockoutDays",
    "AverageLeadTimeDays",
    "ServiceLevelPct"
)
SELECT
    d."DateKey",
    m."MedicineSK",
    h."HospitalSK",
    s."HospitalDemandRecordID",
    s."ForecastDemandPacks"::INT,
    s."RequestedQuantityPacks"::INT,
    s."ReceivedQuantityPacks"::INT,
    s."ConsumedQuantityPacks"::INT,
    s."WastageQuantityPacks"::INT,
    s."ClosingStockPacks"::INT,
    s."UnfulfilledDemandPacks"::INT,
    s."StockoutDays"::INT,
    s."AverageLeadTimeDays"::DECIMAL(10,2),
    s."ServiceLevelPct"::DECIMAL(10,2)
FROM staging.hospital_demand_data s
JOIN public."Dim_Date" d
    ON d."FullDate" = TO_DATE(s."DemandMonth", 'MM/DD/YYYY')
JOIN public."Dim_Medicine" m
    ON m."MedicineID" = s."MedicineID"
JOIN public."Dim_Hospital" h
    ON h."HospitalID" = s."HospitalID";

# verifyng

SELECT COUNT(*)
FROM public."Fact_HospitalDemand";


# creating fact_inventory
CREATE TABLE IF NOT EXISTS public."Fact_InventorySnapshot" (
    "InventoryFactSK" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,

    "DateKey" INT REFERENCES public."Dim_Date"("DateKey"),
    "MedicineSK" INT REFERENCES public."Dim_Medicine"("MedicineSK"),
    "WarehouseSK" INT REFERENCES public."Dim_Warehouse"("WarehouseSK"),

    "InventorySnapshotID" VARCHAR(50),
    "WarehouseLotID" VARCHAR(50),

    "DaysToExpiry" INT,
    "ReceivedQuantityPacks" INT,
    "AvailableQuantityPacks" INT,
    "ShippedQuantityPacks" INT,
    "ExpiredQuantityPacks" INT,
    "ClosingQuantityPacks" INT
);

# dimension matching

SELECT
    COUNT(*) AS total_records,
    COUNT(d."DateKey") AS matched_dates,
    COUNT(m."MedicineSK") AS matched_medicines,
    COUNT(w."WarehouseSK") AS matched_warehouses
FROM staging.warehouse_data s
LEFT JOIN public."Dim_Date" d
    ON d."FullDate" = TO_DATE(s."SnapshotDate", 'MM/DD/YYYY')
LEFT JOIN public."Dim_Medicine" m
    ON m."MedicineID" = s."MedicineID"
LEFT JOIN public."Dim_Warehouse" w
    ON w."WarehouseID" = s."WarehouseID"
   AND w."StorageZoneID" = s."StorageZoneID";

# inserting

INSERT INTO public."Fact_InventorySnapshot" (
    "DateKey",
    "MedicineSK",
    "WarehouseSK",
    "InventorySnapshotID",
    "WarehouseLotID",
    "DaysToExpiry",
    "ReceivedQuantityPacks",
    "AvailableQuantityPacks",
    "ShippedQuantityPacks",
    "ExpiredQuantityPacks",
    "ClosingQuantityPacks"
)
SELECT
    d."DateKey",
    m."MedicineSK",
    w."WarehouseSK",
    s."InventorySnapshotID",
    s."WarehouseLotID",
    s."DaysToExpiry"::INT,
    s."ReceivedQuantityPacks"::INT,
    s."AvailableQuantityPacks"::INT,
    s."ShippedQuantityPacks"::INT,
    s."ExpiredQuantityPacks"::INT,
    s."ClosingQuantityPacks"::INT
FROM staging.warehouse_data s
JOIN public."Dim_Date" d
    ON d."FullDate" = TO_DATE(s."SnapshotDate", 'MM/DD/YYYY')
JOIN public."Dim_Medicine" m
    ON m."MedicineID" = s."MedicineID"
JOIN public."Dim_Warehouse" w
    ON w."WarehouseID" = s."WarehouseID"
   AND w."StorageZoneID" = s."StorageZoneID";

# verifying

SELECT COUNT(*)
FROM public."Fact_InventorySnapshot";


# final databse verification

SELECT 'Dim_Date' AS table_name, COUNT(*) AS total_rows
FROM public."Dim_Date"

UNION ALL
SELECT 'Dim_Medicine', COUNT(*) FROM public."Dim_Medicine"

UNION ALL
SELECT 'Dim_Warehouse', COUNT(*) FROM public."Dim_Warehouse"

UNION ALL
SELECT 'Dim_Pharmacy', COUNT(*) FROM public."Dim_Pharmacy"

UNION ALL
SELECT 'Dim_Hospital', COUNT(*) FROM public."Dim_Hospital"

UNION ALL
SELECT 'Junk_Dim_TransactionFlags', COUNT(*)
FROM public."Junk_Dim_TransactionFlags"

UNION ALL
SELECT 'Fact_Sales', COUNT(*) FROM public."Fact_Sales"

UNION ALL
SELECT 'Fact_HospitalDemand', COUNT(*)
FROM public."Fact_HospitalDemand"

UNION ALL
SELECT 'Fact_InventorySnapshot', COUNT(*)
FROM public."Fact_InventorySnapshot";


# sales intelligence
# monthly sales performance

SELECT
    d."Year",
    d."Month",
    d."MonthName",
    SUM(f."QuantitySoldPacks") AS total_quantity_sold,
    SUM(f."GrossSalesAmountUSD") AS gross_revenue,
    SUM(f."NetSalesAmountUSD") AS net_revenue,
    SUM(f."GrossMarginUSD") AS total_gross_margin
FROM public."Fact_Sales" f
JOIN public."Dim_Date" d
    ON f."DateKey" = d."DateKey"
GROUP BY
    d."Year",
    d."Month",
    d."MonthName"
ORDER BY
    d."Year",
    d."Month";

# sales performance by pharmacy

SELECT
    p."PharmacyName",
    p."PharmacyCity",
    SUM(f."QuantitySoldPacks") AS total_quantity_sold,
    SUM(f."NetSalesAmountUSD") AS net_revenue,
    SUM(f."GrossMarginUSD") AS gross_margin
FROM public."Fact_Sales" f
JOIN public."Dim_Pharmacy" p
    ON f."PharmacySK" = p."PharmacySK"
GROUP BY
    p."PharmacyName",
    p."PharmacyCity"
ORDER BY
    net_revenue DESC;

# top selling medicine

SELECT
    m."GenericName",
    m."DiseaseCat",
    SUM(f."QuantitySoldPacks") AS total_quantity_sold,
    SUM(f."NetSalesAmountUSD") AS net_revenue,
    SUM(f."GrossMarginUSD") AS gross_margin
FROM public."Fact_Sales" f
JOIN public."Dim_Medicine" m
    ON f."MedicineSK" = m."MedicineSK"
GROUP BY
    m."GenericName",
    m."DiseaseCat"
ORDER BY
    total_quantity_sold DESC
LIMIT 10;


# hospital demnd intelligence

SELECT
    h."HospitalName",
    h."HospitalCity",
    SUM(f."ForecastDemandPacks") AS forecast_demand,
    SUM(f."RequestedQuantityPacks") AS requested_quantity,
    SUM(f."ReceivedQuantityPacks") AS received_quantity,
    SUM(f."UnfulfilledDemandPacks") AS unfulfilled_demand,
    SUM(f."StockoutDays") AS total_stockout_days
FROM public."Fact_HospitalDemand" f
JOIN public."Dim_Hospital" h
    ON f."HospitalSK" = h."HospitalSK"
GROUP BY
    h."HospitalName",
    h."HospitalCity"
ORDER BY
    unfulfilled_demand DESC;

# monthly hospital dmeand trends

SELECT
    d."Year",
    d."Month",
    d."MonthName",
    SUM(f."ForecastDemandPacks") AS forecast_demand,
    SUM(f."RequestedQuantityPacks") AS requested_quantity,
    SUM(f."ReceivedQuantityPacks") AS received_quantity,
    SUM(f."UnfulfilledDemandPacks") AS unfulfilled_demand
FROM public."Fact_HospitalDemand" f
JOIN public."Dim_Date" d
    ON f."DateKey" = d."DateKey"
GROUP BY
    d."Year",
    d."Month",
    d."MonthName"
ORDER BY
    d."Year",
    d."Month";

# inventory intellignece
# stocks analysis

SELECT
    w."WarehouseID",
    w."WarehouseName",
    SUM(f."ReceivedQuantityPacks") AS total_received,
    SUM(f."AvailableQuantityPacks") AS available_stock,
    SUM(f."ShippedQuantityPacks") AS total_shipped,
    SUM(f."ExpiredQuantityPacks") AS expired_stock,
    SUM(f."ClosingQuantityPacks") AS closing_stock
FROM public."Fact_InventorySnapshot" f
JOIN public."Dim_Warehouse" w
    ON f."WarehouseSK" = w."WarehouseSK"
GROUP BY
    w."WarehouseID",
    w."WarehouseName"
ORDER BY
    available_stock DESC;

#Near-expiry and expired inventory

SELECT
    m."GenericName",
    w."WarehouseName",
    SUM(f."AvailableQuantityPacks") AS available_stock,
    MIN(f."DaysToExpiry") AS minimum_days_to_expiry,
    SUM(f."ExpiredQuantityPacks") AS expired_stock
FROM public."Fact_InventorySnapshot" f
JOIN public."Dim_Medicine" m
    ON f."MedicineSK" = m."MedicineSK"
JOIN public."Dim_Warehouse" w
    ON f."WarehouseSK" = w."WarehouseSK"
WHERE f."DaysToExpiry" <= 90
GROUP BY
    m."GenericName",
    w."WarehouseName"
ORDER BY
    minimum_days_to_expiry ASC;

# Inventory trend by month

SELECT
    d."Year",
    d."Month",
    d."MonthName",
    SUM(f."ReceivedQuantityPacks") AS received_stock,
    SUM(f."ShippedQuantityPacks") AS shipped_stock,
    SUM(f."ExpiredQuantityPacks") AS expired_stock,
    SUM(f."ClosingQuantityPacks") AS closing_stock
FROM public."Fact_InventorySnapshot" f
JOIN public."Dim_Date" d
    ON f."DateKey" = d."DateKey"
GROUP BY
    d."Year",
    d."Month",
    d."MonthName"
ORDER BY
    d."Year",
    d."Month";

# Sales by sales channel

SELECT
    p."Channel",
    COUNT(*) AS total_transactions,
    SUM(f."QuantitySoldPacks") AS quantity_sold,
    SUM(f."NetSalesAmountUSD") AS net_revenue,
    SUM(f."GrossMarginUSD") AS gross_margin
FROM public."Fact_Sales" f
JOIN public."Dim_Pharmacy" p
    ON f."PharmacySK" = p."PharmacySK"
GROUP BY
    p."Channel"
ORDER BY
    net_revenue DESC;

# Sales performance by disease category

SELECT
    m."DiseaseCat",
    SUM(f."QuantitySoldPacks") AS quantity_sold,
    SUM(f."NetSalesAmountUSD") AS net_revenue,
    SUM(f."GrossMarginUSD") AS gross_margin,
    COUNT(*) AS total_transactions
FROM public."Fact_Sales" f
JOIN public."Dim_Medicine" m
    ON f."MedicineSK" = m."MedicineSK"
GROUP BY
    m."DiseaseCat"
ORDER BY
    net_revenue DESC;

# Hospital service-level analysis

SELECT
    h."HospitalName",
    h."HospitalCity",
    ROUND(AVG(f."ServiceLevelPct"), 2) AS average_service_level,
    SUM(f."UnfulfilledDemandPacks") AS unfulfilled_demand,
    SUM(f."StockoutDays") AS total_stockout_days
FROM public."Fact_HospitalDemand" f
JOIN public."Dim_Hospital" h
    ON f."HospitalSK" = h."HospitalSK"
GROUP BY
    h."HospitalName",
    h."HospitalCity"
ORDER BY
    average_service_level ASC;

# Top medicines by hospital demand

SELECT
    m."GenericName",
    m."DiseaseCat",
    SUM(f."ForecastDemandPacks") AS forecast_demand,
    SUM(f."RequestedQuantityPacks") AS requested_quantity,
    SUM(f."ReceivedQuantityPacks") AS received_quantity,
    SUM(f."UnfulfilledDemandPacks") AS unfulfilled_demand
FROM public."Fact_HospitalDemand" f
JOIN public."Dim_Medicine" m
    ON f."MedicineSK" = m."MedicineSK"
GROUP BY
    m."GenericName",
    m."DiseaseCat"
ORDER BY
    forecast_demand DESC
LIMIT 10;

# Latest inventory position by medicine

WITH LatestInventory AS (
    SELECT DISTINCT ON (
        f."MedicineSK",
        f."WarehouseSK"
    )
        f."MedicineSK",
        f."WarehouseSK",
        f."DateKey",
        f."AvailableQuantityPacks",
        f."ClosingQuantityPacks",
        f."DaysToExpiry"
    FROM public."Fact_InventorySnapshot" f
    ORDER BY
        f."MedicineSK",
        f."WarehouseSK",
        f."DateKey" DESC
)
SELECT
    m."GenericName",
    w."WarehouseName",
    d."FullDate" AS snapshot_date,
    li."AvailableQuantityPacks",
    li."ClosingQuantityPacks",
    li."DaysToExpiry"
FROM LatestInventory li
JOIN public."Dim_Medicine" m
    ON li."MedicineSK" = m."MedicineSK"
JOIN public."Dim_Warehouse" w
    ON li."WarehouseSK" = w."WarehouseSK"
JOIN public."Dim_Date" d
    ON li."DateKey" = d."DateKey"
ORDER BY
    m."GenericName",
    w."WarehouseName";