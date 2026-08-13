-- CreateEnum
CREATE TYPE "OrderStatus" AS ENUM ('ACTIVE', 'COMPLETED', 'DUMPED');

-- CreateEnum
CREATE TYPE "OrderType" AS ENUM ('NORMAL', 'URGENT', 'STOCK');

-- CreateEnum
CREATE TYPE "ProcessStatus" AS ENUM ('PENDING', 'DONE', 'REJECTED');

-- CreateEnum
CREATE TYPE "Role" AS ENUM ('ADMIN', 'USER');

-- CreateTable
CREATE TABLE "User" (
    "id" TEXT NOT NULL,
    "userId" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "password" TEXT NOT NULL,
    "role" "Role" NOT NULL DEFAULT 'USER',
    "accessPages" TEXT[],
    "weekOff" TEXT NOT NULL DEFAULT 'Sunday',
    "isActive" BOOLEAN NOT NULL DEFAULT true,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,
    "email" TEXT,
    "phoneNumber" TEXT,
    "profileImage" TEXT,

    CONSTRAINT "User_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "BanglePolishSubmission" (
    "id" TEXT NOT NULL,
    "orderId" TEXT NOT NULL,
    "ghatWeight" DOUBLE PRECISION,
    "afterMeena" DOUBLE PRECISION,
    "afterBanglePolishWeight" DOUBLE PRECISION,
    "weightLoss" DOUBLE PRECISION,
    "balanceWeight" DOUBLE PRECISION,
    "voucherNo" TEXT,
    "status" TEXT NOT NULL DEFAULT 'Pending',
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "BanglePolishSubmission_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Category" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "isActive" BOOLEAN NOT NULL DEFAULT true,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "Category_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Company" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "contactPerson" TEXT,
    "phone" TEXT,
    "address" TEXT,
    "isActive" BOOLEAN NOT NULL DEFAULT true,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Company_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "DeliveryLocation" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "isActive" BOOLEAN NOT NULL DEFAULT true,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "DeliveryLocation_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Karigar" (
    "id" TEXT NOT NULL,
    "code" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "phone" TEXT,
    "email" TEXT,
    "address" TEXT,
    "aadhaar" TEXT,
    "type" TEXT NOT NULL DEFAULT 'FACTORY',
    "verifyBy" TEXT,
    "karigarImage" TEXT,
    "aadharImage" TEXT,
    "isActive" BOOLEAN NOT NULL DEFAULT true,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Karigar_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "MeenaSubmission" (
    "id" TEXT NOT NULL,
    "orderId" TEXT NOT NULL,
    "karigar" TEXT,
    "voucherNo" TEXT,
    "serialNo" TEXT,
    "ghatWeight" DOUBLE PRECISION,
    "chillaiWeight" DOUBLE PRECISION,
    "afterMeenaWeight" DOUBLE PRECISION,
    "meenaWeight" DOUBLE PRECISION,
    "remarks" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "MeenaSubmission_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Melting" (
    "id" TEXT NOT NULL,
    "type" TEXT NOT NULL,
    "purity" TEXT NOT NULL,
    "isActive" BOOLEAN NOT NULL DEFAULT true,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "Melting_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Order" (
    "id" TEXT NOT NULL,
    "orderNo" TEXT NOT NULL,
    "orderDate" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "companyId" TEXT NOT NULL,
    "karigarId" TEXT,
    "category" TEXT NOT NULL,
    "subcategory" TEXT,
    "quantity" INTEGER NOT NULL DEFAULT 1,
    "quantityText" TEXT,
    "weight" DOUBLE PRECISION,
    "fromWeight" DOUBLE PRECISION,
    "toWeight" DOUBLE PRECISION,
    "metalType" TEXT,
    "melting" TEXT,
    "meena" TEXT,
    "length" TEXT,
    "size" TEXT,
    "broadness" TEXT,
    "screw" TEXT,
    "karigarNotes" TEXT,
    "narration1" TEXT,
    "narration2" TEXT,
    "qc" TEXT,
    "sampleWeight" DOUBLE PRECISION,
    "totalWeight" DOUBLE PRECISION,
    "currentStage" TEXT NOT NULL DEFAULT 'ORDER',
    "orderStage" TEXT NOT NULL DEFAULT '',
    "orderType" "OrderType" NOT NULL DEFAULT 'NORMAL',
    "status" "OrderStatus" NOT NULL DEFAULT 'ACTIVE',
    "dueDate" TIMESTAMP(3),
    "expectedDeliveryDate" TIMESTAMP(3),
    "karigarDeliveryDate" TIMESTAMP(3),
    "deliveryLocation" TEXT,
    "description" TEXT,
    "remarks" TEXT,
    "images" TEXT[],
    "karigarPdfUrl" TEXT,
    "customerPdfUrl" TEXT,
    "createdBy" TEXT,
    "parentOrderId" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,
    "companyPhone" TEXT,

    CONSTRAINT "Order_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "OrderStage" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "sequence" INTEGER NOT NULL,
    "isActive" BOOLEAN NOT NULL DEFAULT true,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "OrderStage_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "PolishSubmission" (
    "id" TEXT NOT NULL,
    "orderId" TEXT NOT NULL,
    "ghatWeight" DOUBLE PRECISION,
    "afterMeena" DOUBLE PRECISION,
    "finishWeight" DOUBLE PRECISION,
    "polishLoss" DOUBLE PRECISION,
    "polishBalance" DOUBLE PRECISION,
    "voucherNo" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "status" TEXT NOT NULL DEFAULT 'Pending',

    CONSTRAINT "PolishSubmission_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "ProcessHistory" (
    "id" TEXT NOT NULL,
    "orderId" TEXT NOT NULL,
    "stage" TEXT NOT NULL,
    "status" "ProcessStatus" NOT NULL DEFAULT 'PENDING',
    "data" JSONB NOT NULL DEFAULT '{}',
    "userId" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "ProcessHistory_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Settings" (
    "id" TEXT NOT NULL,
    "key" TEXT NOT NULL,
    "value" TEXT NOT NULL,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Settings_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Shift" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "startTime" TEXT NOT NULL,
    "endTime" TEXT NOT NULL,
    "isDefault" BOOLEAN NOT NULL DEFAULT false,
    "isActive" BOOLEAN NOT NULL DEFAULT true,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Shift_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Subcategory" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "categoryId" TEXT NOT NULL,
    "isActive" BOOLEAN NOT NULL DEFAULT true,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "Subcategory_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "TatSetup" (
    "id" TEXT NOT NULL,
    "stage" TEXT NOT NULL,
    "durationValue" DOUBLE PRECISION NOT NULL DEFAULT 1,
    "durationType" TEXT NOT NULL DEFAULT 'day',
    "isActive" BOOLEAN NOT NULL DEFAULT true,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "TatSetup_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "alloy_conversion_entries" (
    "id" UUID NOT NULL DEFAULT gen_random_uuid(),
    "timestamp" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "serial_no" TEXT NOT NULL,
    "production_plan" TEXT NOT NULL,
    "target_karat" TEXT NOT NULL,
    "batch_number" TEXT NOT NULL,
    "input_24k" DECIMAL(12,3) NOT NULL,
    "purity" DECIMAL(5,2) NOT NULL,
    "expected_output" DECIMAL(12,3) NOT NULL,
    "actual_output" DECIMAL(12,3) NOT NULL,
    "estimated_loss" DECIMAL(12,3) NOT NULL,
    "alloy" DECIMAL(12,3),
    "silver" DECIMAL(12,3),
    "zinc" DECIMAL(12,3),
    "created_at" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "storage_location" TEXT,

    CONSTRAINT "alloy_conversion_entries_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "department_issue_entries" (
    "id" UUID NOT NULL DEFAULT gen_random_uuid(),
    "timestamp" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "issue_no" TEXT NOT NULL,
    "serial_no" TEXT NOT NULL,
    "order_no" TEXT NOT NULL,
    "issue_weight" DECIMAL(12,3) NOT NULL,
    "karigar_name" TEXT NOT NULL,
    "authorized_by" TEXT NOT NULL,
    "planned_status" TEXT NOT NULL DEFAULT 'pending',
    "dept" TEXT,
    "melting_type" TEXT DEFAULT '',
    "planned2" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "actual2" TIMESTAMPTZ(6),
    "delay2" TEXT NOT NULL DEFAULT '0:00:00',
    "created_at" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "department_issue_entries_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "department_receipt_entries" (
    "id" UUID NOT NULL DEFAULT gen_random_uuid(),
    "issue_no" TEXT NOT NULL,
    "receipt_no" TEXT NOT NULL,
    "finished_net" DECIMAL(12,3) NOT NULL DEFAULT 0,
    "scrap_metal" DECIMAL(12,3) NOT NULL DEFAULT 0,
    "dust_weight" DECIMAL(12,3) NOT NULL DEFAULT 0,
    "metal_loss" DECIMAL(12,3) NOT NULL DEFAULT 0,
    "return_type" TEXT NOT NULL,
    "received_by" TEXT NOT NULL,
    "remarks" TEXT,
    "created_at" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "dept" TEXT,
    "partial_ref" TEXT,

    CONSTRAINT "department_receipt_entries_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "karigar_issue_entries" (
    "id" UUID NOT NULL DEFAULT gen_random_uuid(),
    "timestamp" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "issue_no" TEXT NOT NULL,
    "order_no" TEXT NOT NULL,
    "total_weight" DECIMAL(12,3) NOT NULL,
    "melting_type" TEXT NOT NULL,
    "karigar_name" TEXT NOT NULL,
    "expected_delivery" TEXT DEFAULT '',
    "authorized_by" TEXT NOT NULL,
    "direct_metal" DECIMAL(12,3) NOT NULL DEFAULT 0,
    "die" DECIMAL(12,3) NOT NULL DEFAULT 0,
    "chain" DECIMAL(12,3) NOT NULL DEFAULT 0,
    "taar" DECIMAL(12,3) NOT NULL DEFAULT 0,
    "kdm" DECIMAL(12,3) NOT NULL DEFAULT 0,
    "planned" TEXT DEFAULT '',
    "created_at" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "karigar_issue_entries_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "karigar_receipt_entries" (
    "id" UUID NOT NULL DEFAULT gen_random_uuid(),
    "issue_no" TEXT NOT NULL,
    "delay" TEXT NOT NULL DEFAULT '0',
    "voucher_number" TEXT NOT NULL,
    "pcs" INTEGER NOT NULL DEFAULT 0,
    "ghat_jama_weight" DECIMAL(12,3) NOT NULL DEFAULT 0,
    "ghat_melting" DECIMAL(12,3) NOT NULL DEFAULT 0,
    "ghat_wastage" DECIMAL(12,3) NOT NULL DEFAULT 0,
    "total_weight" DECIMAL(12,3) NOT NULL DEFAULT 0,
    "created_at" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "subcategory" TEXT,
    "stone_weight" DECIMAL(12,3) NOT NULL DEFAULT 0,
    "net_weight" DECIMAL(12,3) NOT NULL DEFAULT 0,
    "remarks" TEXT,

    CONSTRAINT "karigar_receipt_entries_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "master_categories" (
    "id" UUID NOT NULL DEFAULT gen_random_uuid(),
    "name" TEXT NOT NULL,
    "is_active" BOOLEAN NOT NULL DEFAULT true,
    "created_at" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "master_categories_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "master_delivery_locations" (
    "id" UUID NOT NULL DEFAULT gen_random_uuid(),
    "name" TEXT NOT NULL,
    "is_active" BOOLEAN NOT NULL DEFAULT true,
    "created_at" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "master_delivery_locations_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "master_dropdown" (
    "id" UUID NOT NULL DEFAULT gen_random_uuid(),
    "storage_location" TEXT,
    "karigar_name" TEXT,
    "authorized_by" TEXT,
    "created_at" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "master_dropdown_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "master_meltings" (
    "id" UUID NOT NULL DEFAULT gen_random_uuid(),
    "type" TEXT NOT NULL,
    "purity" TEXT NOT NULL,
    "is_active" BOOLEAN NOT NULL DEFAULT true,
    "created_at" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "master_meltings_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "master_order_stages" (
    "id" UUID NOT NULL DEFAULT gen_random_uuid(),
    "name" TEXT NOT NULL,
    "sequence" INTEGER NOT NULL,
    "is_active" BOOLEAN NOT NULL DEFAULT true,
    "created_at" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "master_order_stages_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "master_subcategories" (
    "id" UUID NOT NULL DEFAULT gen_random_uuid(),
    "name" TEXT NOT NULL,
    "category_id" UUID NOT NULL,
    "is_active" BOOLEAN NOT NULL DEFAULT true,
    "created_at" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "master_subcategories_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "metal_stock_entries" (
    "id" UUID NOT NULL DEFAULT gen_random_uuid(),
    "timestamp" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "serial_no" TEXT NOT NULL,
    "customer_name" TEXT NOT NULL,
    "invoice_number" TEXT NOT NULL,
    "gross_weight" DECIMAL(12,3) NOT NULL,
    "purity" DECIMAL(5,2) NOT NULL,
    "storage_location" TEXT NOT NULL,
    "entry_date" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "assay_certification" TEXT DEFAULT '',
    "created_at" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "metal_stock_entries_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "process_history" (
    "id" UUID NOT NULL DEFAULT gen_random_uuid(),
    "order_id" TEXT NOT NULL,
    "stage" TEXT NOT NULL,
    "status" TEXT NOT NULL DEFAULT 'PENDING',
    "data" JSONB NOT NULL DEFAULT '{}',
    "user_id" TEXT,
    "created_at" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "process_history_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "production_planning_entries" (
    "id" UUID NOT NULL DEFAULT gen_random_uuid(),
    "timestamp" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "serial_no" TEXT NOT NULL,
    "order_no" TEXT NOT NULL,
    "melting_type" TEXT NOT NULL,
    "karigar_name" TEXT DEFAULT '',
    "category" TEXT DEFAULT '',
    "design_code" TEXT DEFAULT '',
    "total_weight" DECIMAL(12,3) NOT NULL,
    "customer" TEXT DEFAULT '',
    "dept" TEXT NOT NULL,
    "planned_weight" DECIMAL(12,3) NOT NULL,
    "wastage_percent" DECIMAL(5,2) DEFAULT 0.00,
    "planned" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "planned1" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "actual1" TIMESTAMPTZ(6),
    "delay1" TEXT NOT NULL DEFAULT '0:00:00',
    "issue_timestamp" TIMESTAMPTZ(6),
    "issue_ref" TEXT DEFAULT '',
    "issue_weight" DECIMAL(12,3) NOT NULL DEFAULT 0.000,
    "remaining_weight" DECIMAL(12,3) NOT NULL,
    "status" TEXT NOT NULL DEFAULT 'pending',
    "created_at" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "production_planning_entries_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "products" (
    "id" UUID NOT NULL DEFAULT gen_random_uuid(),
    "sku" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "category" TEXT NOT NULL,
    "purity" TEXT NOT NULL,
    "gross_weight" DECIMAL(12,3) NOT NULL,
    "net_weight" DECIMAL(12,3) NOT NULL,
    "created_at" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "products_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "shifts" (
    "id" UUID NOT NULL DEFAULT gen_random_uuid(),
    "name" TEXT NOT NULL,
    "start_time" TEXT NOT NULL,
    "end_time" TEXT NOT NULL,
    "is_default" BOOLEAN NOT NULL DEFAULT false,
    "is_active" BOOLEAN NOT NULL DEFAULT true,
    "created_at" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "shifts_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "tat_setups" (
    "id" UUID NOT NULL DEFAULT gen_random_uuid(),
    "stage" TEXT NOT NULL,
    "duration_value" DOUBLE PRECISION NOT NULL DEFAULT 1,
    "duration_type" TEXT NOT NULL DEFAULT 'day',
    "is_active" BOOLEAN NOT NULL DEFAULT true,
    "created_at" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "tat_setups_pkey" PRIMARY KEY ("id")
);

-- CreateIndex
CREATE UNIQUE INDEX "User_userId_key" ON "User"("userId");

-- CreateIndex
CREATE INDEX "BanglePolishSubmission_orderId_idx" ON "BanglePolishSubmission"("orderId");

-- CreateIndex
CREATE UNIQUE INDEX "Category_name_key" ON "Category"("name");

-- CreateIndex
CREATE UNIQUE INDEX "DeliveryLocation_name_key" ON "DeliveryLocation"("name");

-- CreateIndex
CREATE UNIQUE INDEX "Karigar_code_key" ON "Karigar"("code");

-- CreateIndex
CREATE INDEX "MeenaSubmission_orderId_idx" ON "MeenaSubmission"("orderId");

-- CreateIndex
CREATE UNIQUE INDEX "Order_orderNo_key" ON "Order"("orderNo");

-- CreateIndex
CREATE INDEX "Order_companyId_idx" ON "Order"("companyId");

-- CreateIndex
CREATE INDEX "Order_companyPhone_idx" ON "Order"("companyPhone");

-- CreateIndex
CREATE INDEX "Order_createdAt_idx" ON "Order"("createdAt" DESC);

-- CreateIndex
CREATE INDEX "Order_karigarId_idx" ON "Order"("karigarId");

-- CreateIndex
CREATE INDEX "Order_parentOrderId_idx" ON "Order"("parentOrderId");

-- CreateIndex
CREATE INDEX "Order_status_currentStage_idx" ON "Order"("status", "currentStage");

-- CreateIndex
CREATE INDEX "Order_status_idx" ON "Order"("status");

-- CreateIndex
CREATE UNIQUE INDEX "OrderStage_name_key" ON "OrderStage"("name");

-- CreateIndex
CREATE INDEX "PolishSubmission_orderId_idx" ON "PolishSubmission"("orderId");

-- CreateIndex
CREATE INDEX "ProcessHistory_orderId_idx" ON "ProcessHistory"("orderId");

-- CreateIndex
CREATE INDEX "ProcessHistory_orderId_stage_idx" ON "ProcessHistory"("orderId", "stage");

-- CreateIndex
CREATE UNIQUE INDEX "Settings_key_key" ON "Settings"("key");

-- CreateIndex
CREATE UNIQUE INDEX "TatSetup_stage_key" ON "TatSetup"("stage");

-- CreateIndex
CREATE UNIQUE INDEX "alloy_conversion_entries_serial_no_unique" ON "alloy_conversion_entries"("serial_no");

-- CreateIndex
CREATE UNIQUE INDEX "department_issue_entries_issue_no_unique" ON "department_issue_entries"("issue_no");

-- CreateIndex
CREATE UNIQUE INDEX "department_receipt_entries_receipt_no_unique" ON "department_receipt_entries"("receipt_no");

-- CreateIndex
CREATE UNIQUE INDEX "karigar_issue_entries_issue_no_unique" ON "karigar_issue_entries"("issue_no");

-- CreateIndex
CREATE UNIQUE INDEX "karigar_receipt_entries_voucher_number_unique" ON "karigar_receipt_entries"("voucher_number");

-- CreateIndex
CREATE UNIQUE INDEX "master_categories_name_unique" ON "master_categories"("name");

-- CreateIndex
CREATE UNIQUE INDEX "master_delivery_locations_name_unique" ON "master_delivery_locations"("name");

-- CreateIndex
CREATE UNIQUE INDEX "master_order_stages_name_unique" ON "master_order_stages"("name");

-- CreateIndex
CREATE UNIQUE INDEX "metal_stock_entries_serial_no_unique" ON "metal_stock_entries"("serial_no");

-- CreateIndex
CREATE UNIQUE INDEX "production_planning_entries_serial_no_unique" ON "production_planning_entries"("serial_no");

-- CreateIndex
CREATE UNIQUE INDEX "products_sku_unique" ON "products"("sku");

-- CreateIndex
CREATE UNIQUE INDEX "tat_setups_stage_unique" ON "tat_setups"("stage");

-- AddForeignKey
ALTER TABLE "BanglePolishSubmission" ADD CONSTRAINT "BanglePolishSubmission_orderId_fkey" FOREIGN KEY ("orderId") REFERENCES "Order"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "MeenaSubmission" ADD CONSTRAINT "MeenaSubmission_orderId_fkey" FOREIGN KEY ("orderId") REFERENCES "Order"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Order" ADD CONSTRAINT "Order_companyId_fkey" FOREIGN KEY ("companyId") REFERENCES "Company"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Order" ADD CONSTRAINT "Order_karigarId_fkey" FOREIGN KEY ("karigarId") REFERENCES "Karigar"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "PolishSubmission" ADD CONSTRAINT "PolishSubmission_orderId_fkey" FOREIGN KEY ("orderId") REFERENCES "Order"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "ProcessHistory" ADD CONSTRAINT "ProcessHistory_orderId_fkey" FOREIGN KEY ("orderId") REFERENCES "Order"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Subcategory" ADD CONSTRAINT "Subcategory_categoryId_fkey" FOREIGN KEY ("categoryId") REFERENCES "Category"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "department_issue_entries" ADD CONSTRAINT "department_issue_entries_serial_no_production_planning_entries_" FOREIGN KEY ("serial_no") REFERENCES "production_planning_entries"("serial_no") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "department_receipt_entries" ADD CONSTRAINT "department_receipt_entries_issue_no_department_issue_entries_is" FOREIGN KEY ("issue_no") REFERENCES "department_issue_entries"("issue_no") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "karigar_receipt_entries" ADD CONSTRAINT "karigar_receipt_entries_issue_no_karigar_issue_entries_issue_no" FOREIGN KEY ("issue_no") REFERENCES "karigar_issue_entries"("issue_no") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "master_subcategories" ADD CONSTRAINT "master_subcategories_category_id_master_categories_id_fk" FOREIGN KEY ("category_id") REFERENCES "master_categories"("id") ON DELETE CASCADE ON UPDATE NO ACTION;
