CREATE TABLE "company_test" (
    "id" bigserial   NOT NULL,
    "ref_no" varchar   NOT NULL,
    "company_name" varchar   NOT NULL,
    "addresses_id" bigint   NOT NULL,
    "users_id" bigint   NOT NULL,
    CONSTRAINT "pk_company_test" PRIMARY KEY (
        "id"
     ),
    CONSTRAINT "uc_company_test_ref_no" UNIQUE (
        "ref_no"
    ),
    CONSTRAINT "uc_company_test_company_name" UNIQUE (
        "company_name"
    )
);

ALTER TABLE "company_test" ADD CONSTRAINT "fk_company_test_addresses_id" FOREIGN KEY("addresses_id")
REFERENCES "addresses" ("id");

ALTER TABLE "company_test" ADD CONSTRAINT "fk_company_test_users_id" FOREIGN KEY("users_id")
REFERENCES "users" ("id");