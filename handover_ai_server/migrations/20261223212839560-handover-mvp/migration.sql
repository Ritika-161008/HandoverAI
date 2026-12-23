BEGIN;

--
-- ACTION ALTER TABLE
--
ALTER TABLE "handover" ADD COLUMN "employeeName" text NOT NULL DEFAULT ''::text;
ALTER TABLE "handover" ADD COLUMN "handoverDate" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE "handover" ADD COLUMN "completedItemsJson" text NOT NULL DEFAULT '[]'::text;
ALTER TABLE "handover" ADD COLUMN "risksJson" text NOT NULL DEFAULT '[]'::text;
ALTER TABLE "handover" ADD COLUMN "nextShiftInstructionsJson" text NOT NULL DEFAULT '[]'::text;
ALTER TABLE "handover" ADD COLUMN "priority" text NOT NULL DEFAULT 'medium'::text;
ALTER TABLE "handover" ADD COLUMN "authUserId" uuid;
--
-- ACTION ALTER TABLE
--
ALTER TABLE "handover_risk" ADD COLUMN "authUserId" uuid;
--
-- ACTION ALTER TABLE
--
ALTER TABLE "handover_task" ADD COLUMN "authUserId" uuid;
ALTER TABLE "handover_task" ALTER COLUMN "handoverId" DROP NOT NULL;

--
-- MIGRATION VERSION FOR handover_ai
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('handover_ai', '20261223212839560-handover-mvp', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261223212839560-handover-mvp', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod', '20261016112037532', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261016112037532', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod_auth_idp
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod_auth_idp', '20261125164232178', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261125164232178', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod_auth_core
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod_auth_core', '20261016112140362', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261016112140362', "timestamp" = now();


COMMIT;
