-- CreateTable
CREATE TABLE "Photographer" (
    "id" SERIAL NOT NULL,
    "email" TEXT NOT NULL,
    "password_hash" TEXT NOT NULL,

    CONSTRAINT "Photographer_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Client" (
    "id" SERIAL NOT NULL,
    "name" TEXT,
    "email" TEXT NOT NULL,
    "password_hash" TEXT,
    "otp_code" TEXT,
    "otp_expires_at" TIMESTAMP(3),

    CONSTRAINT "Client_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Gallery" (
    "id" SERIAL NOT NULL,
    "photographer_id" INTEGER NOT NULL,
    "name" TEXT NOT NULL,
    "access_code" TEXT NOT NULL,
    "free_limit" INTEGER NOT NULL,
    "extra_photo_price" DECIMAL(65,30) NOT NULL,
    "type" TEXT NOT NULL DEFAULT 'FINAL',
    "status" TEXT NOT NULL DEFAULT 'PENDING',
    "selection_limit" INTEGER NOT NULL DEFAULT 0,
    "expires_at" TIMESTAMP(3) NOT NULL,
    "max_clients_allowed" INTEGER NOT NULL DEFAULT 0,

    CONSTRAINT "Gallery_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "SelectedPhoto" (
    "id" SERIAL NOT NULL,
    "gallery_id" INTEGER NOT NULL,
    "photo_id" INTEGER NOT NULL,
    "client_id" INTEGER NOT NULL,

    CONSTRAINT "SelectedPhoto_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "GalleryAccess" (
    "id" SERIAL NOT NULL,
    "gallery_id" INTEGER NOT NULL,
    "client_id" INTEGER NOT NULL,
    "created_at" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "GalleryAccess_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Photo" (
    "id" SERIAL NOT NULL,
    "gallery_id" INTEGER NOT NULL,
    "thumbnail_url" TEXT NOT NULL,
    "high_res_key" TEXT NOT NULL,
    "is_final" BOOLEAN NOT NULL DEFAULT false,
    "folder" TEXT NOT NULL DEFAULT 'General',

    CONSTRAINT "Photo_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Transaction" (
    "id" SERIAL NOT NULL,
    "client_id" INTEGER NOT NULL,
    "gallery_id" INTEGER NOT NULL,
    "clip_payment_request_id" TEXT,
    "clip_transaction_id" TEXT,
    "status" TEXT NOT NULL,
    "total_amount" DECIMAL(65,30) NOT NULL,

    CONSTRAINT "Transaction_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "UnlockedPhoto" (
    "id" SERIAL NOT NULL,
    "client_id" INTEGER NOT NULL,
    "photo_id" INTEGER NOT NULL,
    "unlock_method" TEXT NOT NULL,
    "transaction_id" INTEGER,

    CONSTRAINT "UnlockedPhoto_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "LandingSettings" (
    "id" SERIAL NOT NULL,
    "hero_images" TEXT[],
    "hero_title" TEXT NOT NULL DEFAULT 'Capturando momentos,',
    "hero_subtitle" TEXT NOT NULL DEFAULT 'contando tu historia.',
    "hero_description" TEXT NOT NULL DEFAULT 'Especializado en fotografía premium de bodas, eventos y retratos.',
    "about_image" TEXT NOT NULL DEFAULT '',
    "about_title" TEXT NOT NULL DEFAULT 'Hola, soy el rostro detrás de Quevedo Contigo.',
    "about_description_1" TEXT NOT NULL DEFAULT 'Mi pasión es congelar el tiempo.',
    "about_description_2" TEXT NOT NULL DEFAULT 'Desde bodas íntimas hasta conciertos vibrantes.',
    "portfolio_images" TEXT[],
    "portfolio_folders" JSONB DEFAULT '[]',
    "portfolio_title" TEXT NOT NULL DEFAULT 'Mis Mejores Trabajos',
    "portfolio_description" TEXT NOT NULL DEFAULT 'Una selección de mis capturas favoritas. Cada imagen es un testimonio de la dedicación y el amor por el arte fotográfico.',
    "brand_name" TEXT NOT NULL DEFAULT 'Quevedo Contigo',
    "logo_image" TEXT NOT NULL DEFAULT '',
    "whatsapp_number" TEXT NOT NULL DEFAULT '521234567890',
    "email" TEXT NOT NULL DEFAULT 'contacto@quevedocontigo.com',
    "instagram_url" TEXT NOT NULL DEFAULT '#',
    "facebook_url" TEXT NOT NULL DEFAULT '#',
    "location_text" TEXT NOT NULL DEFAULT 'México',
    "privacy_policy" TEXT NOT NULL DEFAULT '',
    "terms_conditions" TEXT NOT NULL DEFAULT '',
    "updated_at" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "LandingSettings_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "StoreItem" (
    "id" SERIAL NOT NULL,
    "title" TEXT NOT NULL,
    "description" TEXT NOT NULL,
    "price" DECIMAL(65,30) NOT NULL,
    "category" TEXT NOT NULL DEFAULT 'General',
    "thumbnail_url" TEXT NOT NULL,
    "high_res_key" TEXT NOT NULL,
    "is_active" BOOLEAN NOT NULL DEFAULT true,
    "is_deleted" BOOLEAN NOT NULL DEFAULT false,
    "created_at" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "StoreItem_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "StoreOrder" (
    "id" SERIAL NOT NULL,
    "client_id" INTEGER NOT NULL,
    "status" TEXT NOT NULL DEFAULT 'PENDING',
    "total_amount" DECIMAL(65,30) NOT NULL,
    "payment_method" TEXT,
    "payment_id" TEXT,
    "created_at" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "StoreOrder_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "StoreOrderItem" (
    "id" SERIAL NOT NULL,
    "order_id" INTEGER NOT NULL,
    "store_item_id" INTEGER NOT NULL,
    "price_at_time" DECIMAL(65,30) NOT NULL,
    "quantity" INTEGER NOT NULL,

    CONSTRAINT "StoreOrderItem_pkey" PRIMARY KEY ("id")
);

-- CreateIndex
CREATE UNIQUE INDEX "Photographer_email_key" ON "Photographer"("email");

-- CreateIndex
CREATE UNIQUE INDEX "Client_email_key" ON "Client"("email");

-- CreateIndex
CREATE UNIQUE INDEX "Gallery_access_code_key" ON "Gallery"("access_code");

-- CreateIndex
CREATE UNIQUE INDEX "SelectedPhoto_client_id_photo_id_key" ON "SelectedPhoto"("client_id", "photo_id");

-- CreateIndex
CREATE UNIQUE INDEX "GalleryAccess_gallery_id_client_id_key" ON "GalleryAccess"("gallery_id", "client_id");

-- CreateIndex
CREATE UNIQUE INDEX "UnlockedPhoto_client_id_photo_id_key" ON "UnlockedPhoto"("client_id", "photo_id");

-- AddForeignKey
ALTER TABLE "Gallery" ADD CONSTRAINT "Gallery_photographer_id_fkey" FOREIGN KEY ("photographer_id") REFERENCES "Photographer"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "SelectedPhoto" ADD CONSTRAINT "SelectedPhoto_gallery_id_fkey" FOREIGN KEY ("gallery_id") REFERENCES "Gallery"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "SelectedPhoto" ADD CONSTRAINT "SelectedPhoto_photo_id_fkey" FOREIGN KEY ("photo_id") REFERENCES "Photo"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "SelectedPhoto" ADD CONSTRAINT "SelectedPhoto_client_id_fkey" FOREIGN KEY ("client_id") REFERENCES "Client"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "GalleryAccess" ADD CONSTRAINT "GalleryAccess_gallery_id_fkey" FOREIGN KEY ("gallery_id") REFERENCES "Gallery"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "GalleryAccess" ADD CONSTRAINT "GalleryAccess_client_id_fkey" FOREIGN KEY ("client_id") REFERENCES "Client"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Photo" ADD CONSTRAINT "Photo_gallery_id_fkey" FOREIGN KEY ("gallery_id") REFERENCES "Gallery"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Transaction" ADD CONSTRAINT "Transaction_client_id_fkey" FOREIGN KEY ("client_id") REFERENCES "Client"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Transaction" ADD CONSTRAINT "Transaction_gallery_id_fkey" FOREIGN KEY ("gallery_id") REFERENCES "Gallery"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "UnlockedPhoto" ADD CONSTRAINT "UnlockedPhoto_client_id_fkey" FOREIGN KEY ("client_id") REFERENCES "Client"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "UnlockedPhoto" ADD CONSTRAINT "UnlockedPhoto_photo_id_fkey" FOREIGN KEY ("photo_id") REFERENCES "Photo"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "UnlockedPhoto" ADD CONSTRAINT "UnlockedPhoto_transaction_id_fkey" FOREIGN KEY ("transaction_id") REFERENCES "Transaction"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "StoreOrder" ADD CONSTRAINT "StoreOrder_client_id_fkey" FOREIGN KEY ("client_id") REFERENCES "Client"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "StoreOrderItem" ADD CONSTRAINT "StoreOrderItem_order_id_fkey" FOREIGN KEY ("order_id") REFERENCES "StoreOrder"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "StoreOrderItem" ADD CONSTRAINT "StoreOrderItem_store_item_id_fkey" FOREIGN KEY ("store_item_id") REFERENCES "StoreItem"("id") ON DELETE RESTRICT ON UPDATE CASCADE;
