BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "ai_resource" (
    "id" bigserial PRIMARY KEY,
    "title" text NOT NULL,
    "category" text NOT NULL,
    "description" text NOT NULL,
    "url" text NOT NULL,
    "authorName" text NOT NULL,
    "upvotes" bigint NOT NULL,
    "createdAt" timestamp without time zone NOT NULL
);

--
-- ACTION CREATE TABLE
--
CREATE TABLE "prompt_template" (
    "id" bigserial PRIMARY KEY,
    "title" text NOT NULL,
    "useCase" text NOT NULL,
    "promptText" text NOT NULL,
    "authorName" text NOT NULL,
    "createdAt" timestamp without time zone NOT NULL
);


--
-- MIGRATION VERSION FOR ai_for_all
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('ai_for_all', '20261216155902031', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261216155902031', "timestamp" = now();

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
