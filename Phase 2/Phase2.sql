from datetime import datetime

from airflow.sdk import dag, task
from airflow.providers.postgres.hooks.postgres import PostgresHook


@dag(
    dag_id="sdi_phase2_inventory_daily",
    start_date=datetime(2026, 12, 6),
    schedule="@daily",
    catchup=False,
    tags=["SDI", "Phase2", "Inventory"],
)
def sdi_phase2_inventory_daily():

    @task
    def load_new_inventory_snapshots():
        hook = PostgresHook(postgres_conn_id="sdi_postgres")

        sql = """
        INSERT INTO phase2."Fact_InventorySnapshot" (
            "InventorySnapshotID",
            "SnapshotDate",
            "DateKey",
            "MedicineSK",
            "WarehouseLocationSK",
            "StorageZoneSK",
            "OpeningQuantityPacks",
            "ReceivedQuantityPacks",
            "PutawayQuantityPacks",
            "QuarantineQuantityPacks",
            "AvailableQuantityPacks",
            "ReservedQuantityPacks",
            "PickedQuantityPacks",
            "ShippedQuantityPacks",
            "TransferInQuantityPacks",
            "TransferOutQuantityPacks",
            "DamagedQuantityPacks",
            "ExpiredQuantityPacks",
            "AdjustmentQuantityPacks",
            "ClosingQuantityPacks",
            "DaysToExpiry",
            "StockoutFlag",
            "NearExpiryFlag",
            "FEFOComplianceFlag",
            "CycleCountVariancePacks",
            "DockToStockHours",
            "OrderPickingAccuracyPct",
            "AllocatedBinCapacityPacks",
            "WarehouseTotalCapacityPacks"
        )
        SELECT
            s."InventorySnapshotID",
            s."SnapshotDate",
            d."DateKey",
            m."MedicineSK",
            w."WarehouseLocationSK",
            z."StorageZoneSK",
            s."OpeningQuantityPacks",
            s."ReceivedQuantityPacks",
            s."PutawayQuantityPacks",
            s."QuarantineQuantityPacks",
            s."AvailableQuantityPacks",
            s."ReservedQuantityPacks",
            s."PickedQuantityPacks",
            s."ShippedQuantityPacks",
            s."TransferInQuantityPacks",
            s."TransferOutQuantityPacks",
            s."DamagedQuantityPacks",
            s."ExpiredQuantityPacks",
            s."AdjustmentQuantityPacks",
            s."ClosingQuantityPacks",
            s."DaysToExpiry",
            s."StockoutFlag",
            s."NearExpiryFlag",
            s."FEFOComplianceFlag",
            s."CycleCountVariancePacks",
            s."DockToStockHours",
            s."OrderPickingAccuracyPct",
            s."AllocatedBinCapacityPacks",
            s."WarehouseTotalCapacityPacks"
        FROM staging.warehouse_inventory_data s
        JOIN public."Dim_Date" d
            ON d."FullDate" = s."SnapshotDate"
        JOIN public."Dim_Medicine" m
            ON m."MedicineID" = s."MedicineID"
        JOIN phase2."Dim_WarehouseLocation" w
            ON w."WarehouseID" = s."WarehouseID"
        JOIN phase2."Dim_StorageZone" z
            ON z."StorageZoneID" = s."StorageZoneID"
        ON CONFLICT ("InventorySnapshotID", "SnapshotDate")
        DO NOTHING;
        """

        hook.run(sql)

        count = hook.get_first(
            'SELECT COUNT(*) FROM phase2."Fact_InventorySnapshot"'
        )[0]

        print(f"Inventory snapshot load completed. Total records: {count}")

    load_new_inventory_snapshots()


sdi_phase2_inventory_daily()
