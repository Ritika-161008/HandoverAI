BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "handover" (
    "id" bigserial PRIMARY KEY,
    "title" text NOT NULL,
    "shiftName" text NOT NULL,
    "sourceText" text NOT NULL,
    "summary" text NOT NULL,
    "status" text NOT NULL,
    "createdAt" timestamp without time zone NOT NULL,
    "approvedAt" timestamp without time zone
);

--
-- ACTION CREATE TABLE
--
CREATE TABLE "handover_risk" (
    "id" bigserial PRIMARY KEY,
    "handoverId" bigint NOT NULL,
    "description" text NOT NULL,
    "severity" text NOT NULL,
    "sourceQuote" text NOT NULL,
    "status" text NOT NULL,
    "createdAt" timestamp without time zone NOT NULL
);

--
-- ACTION CREATE TABLE
--
CREATE TABLE "handover_task" (
    "id" bigserial PRIMARY KEY,
    "handoverId" bigint NOT NULL,
    "title" text NOT NULL,
    "description" text NOT NULL,
    "priority" text NOT NULL,
    "status" text NOT NULL,
    "category" text NOT NULL,
    "sourceQuote" text NOT NULL,
    "assignedTo" text,
    "dueAt" timestamp without time zone,
    "createdAt" timestamp without time zone NOT NULL
);


--
-- MIGRATION VERSION FOR handover_ai
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('handover_ai', '20261223195837656-handover-models', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261223195837656-handover-models', "timestamp" = now();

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
