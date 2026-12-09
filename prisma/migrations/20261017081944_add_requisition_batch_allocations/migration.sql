-- CreateTable
CREATE TABLE "RequisitionItemBatchAllocation" (
    "id" TEXT NOT NULL,
    "requisition_item_id" TEXT NOT NULL,
    "stock_batch_id" TEXT NOT NULL,
    "quantity" INTEGER NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "RequisitionItemBatchAllocation_pkey" PRIMARY KEY ("id")
);

-- CreateIndex
CREATE INDEX "RequisitionItemBatchAllocation_stock_batch_id_idx" ON "RequisitionItemBatchAllocation"("stock_batch_id");

-- CreateIndex
CREATE UNIQUE INDEX "RequisitionItemBatchAllocation_requisition_item_id_stock_ba_key" ON "RequisitionItemBatchAllocation"("requisition_item_id", "stock_batch_id");

-- AddForeignKey
ALTER TABLE "RequisitionItemBatchAllocation" ADD CONSTRAINT "RequisitionItemBatchAllocation_requisition_item_id_fkey" FOREIGN KEY ("requisition_item_id") REFERENCES "RequisitionItems"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "RequisitionItemBatchAllocation" ADD CONSTRAINT "RequisitionItemBatchAllocation_stock_batch_id_fkey" FOREIGN KEY ("stock_batch_id") REFERENCES "StockBatch"("id") ON DELETE RESTRICT ON UPDATE CASCADE;
