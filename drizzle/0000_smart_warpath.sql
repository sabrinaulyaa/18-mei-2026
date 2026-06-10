CREATE TYPE "public"."device_status_enum" AS ENUM('online', 'offline', 'deleted');--> statement-breakpoint
CREATE TABLE "device" (
	"id" uuid PRIMARY KEY DEFAULT gen_random_uuid() NOT NULL,
	"name" varchar(100) NOT NULL,
	"status" "device_status_enum" DEFAULT 'online',
	"installed_at" timestamp DEFAULT now(),
	"updated_at" timestamp
);
