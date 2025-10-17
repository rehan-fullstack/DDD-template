-- -- Exported from QuickDBD: https://www.quickdatabasediagrams.com/
-- -- Link to schema: https://app.quickdatabasediagrams.com/#/d/D5efbj
-- -- NOTE! If you have used non-SQL datatypes in your design, you will have to change these here.

CREATE TABLE "facts" (
    	"id" bigserial   NOT NULL,
	"title" varchar     NOT NULL,
	"icon_url" varchar     NOT NULL,
    "title_ar" varchar NOT NULL,
       CONSTRAINT "pk_facts" PRIMARY KEY (
        "id"
     )
);

CREATE TABLE "sub_communities" (
    "id" bigserial   NOT NULL,
    "sub_community" varchar(255)   NOT NULL,
    "communities_id" bigint   NULL,
    "created_at" timestamptz  DEFAULT now() NOT NULL,
    "updated_at" timestamptz  DEFAULT now() NOT NULL,
    "lng" float   NULL,
    "lat" float   NULL,
    "status" bigint NOT NULL,
    "deleted_at" timestamptz NULL,
    "updated_by" bigint NOT NULL,
    "sub_community_ar" varchar NULL,
    CONSTRAINT "pk_sub_communities" PRIMARY KEY (
        "id"
     )
);

CREATE TABLE "communities" (
    "id" bigserial   NOT NULL,
    "community" varchar(255)   NOT NULL,
    "cities_id" bigint   NULL,
    "created_at" timestamptz  DEFAULT now() NOT NULL,
    "updated_at" timestamptz  DEFAULT now() NOT NULL,
    "lat" float   NULL,
    "lng" float   NULL,
    "status" bigint NOT NULL,
    "deleted_at" timestamptz NULL,
    "updated_by" bigint NOT NULL,
    "community_ar" varchar NULL,
    CONSTRAINT "pk_communities" PRIMARY KEY (
        "id"
     )
);

CREATE TABLE "cities" (
    "id" bigserial   NOT NULL,
    "city" varchar(255)   NOT NULL,
    "states_id" bigint   NULL,
    "created_at" timestamptz  DEFAULT now() NOT NULL,
    "updated_at" timestamptz  DEFAULT now() NOT NULL,
    "lat" float   NULL,
    "lng" float   NULL,
    "status" bigint NOT NULL,
    "deleted_at" timestamptz NULL,
    "updated_by" bigint NOT NULL,
    "city_ar" varchar NULL,
    "cover_image" TEXT NULL,
    "description" TEXT NULL,
    CONSTRAINT "pk_cities" PRIMARY KEY (
        "id"
     )
);

CREATE TABLE "states" (
    "id" bigserial   NOT NULL,
    "state" varchar(255)   NOT NULL,
    "countries_id" bigint   NULL,
    "is_capital" BOOLEAN DEFAULT FALSE,
    "created_at" timestamptz  DEFAULT now() NOT NULL,
    "updated_at" timestamptz  DEFAULT now() NOT NULL,
    "lat" float   NULL,
    "lng" float   NULL,
    "status" bigint NOT NULL,
    "deleted_at" timestamptz NULL,
    "updated_by" bigint NOT NULL,
    "state_ar" varchar NULL,
    CONSTRAINT "pk_states" PRIMARY KEY (
        "id"
     )
);

CREATE TABLE "countries" (
    "id" bigserial   NOT NULL,
    "country" varchar(255)   NOT NULL,
    "flag" varchar   NOT NULL,
    "created_at" timestamptz  DEFAULT now() NOT NULL,
    "updated_at" timestamptz  DEFAULT now() NOT NULL,
    "alpha2_code" varchar   NULL,
    "alpha3_code" varchar   NULL,
    "country_code" bigint   NULL,
    "lat" float   NULL,
    "lng" float   NULL,
    "name" varchar NOT NULL,
    "numcode" bigint NULL,
    "default_settings" jsonb NULL,
    "status" bigint NOT NULL,
    "deleted_at" timestamptz NULL,
    "updated_by" bigint NOT NULL,
    "country_ar" varchar NULL,
    CONSTRAINT "pk_countries" PRIMARY KEY (
        "id"
     )
);

CREATE TABLE "locations" (
    "id" bigserial   NOT NULL,
    "lat" varchar(255)  DEFAULT '0.0' NOT NULL,
    "lng" varchar(255)  DEFAULT '0.0' NOT NULL,
    "created_at" timestamptz  DEFAULT now() NOT NULL,
    "updated_at" timestamptz  DEFAULT now() NOT NULL,
    CONSTRAINT "pk_locations" PRIMARY KEY (
        "id"
     )
);

CREATE TABLE "addresses" (
    "id" bigserial   NOT NULL,
    "countries_id" bigint   NULL,
    "states_id" bigint   NULL,
    "cities_id" bigint   NULL,
    "communities_id" bigint   NULL,
    "sub_communities_id" bigint   NULL,
    "locations_id" bigint   NULL,
    "created_at" timestamptz  DEFAULT now() NOT NULL,
    "updated_at" timestamptz  DEFAULT now() NOT NULL,
    "property_map_location_id" bigint NULL,
    "full_address" varchar NULL,
    "full_address_ar" varchar NULL,
    CONSTRAINT "pk_addresses" PRIMARY KEY (
        "id"
     )
);

CREATE TABLE "all_languages" (
    "id" bigserial   NOT NULL,
    "language" varchar(255)   NOT NULL,
    "created_at" timestamptz  DEFAULT now() NOT NULL,
    "updated_at" timestamptz  DEFAULT now() NOT NULL,
    "code" varchar   NULL,
    "flag" varchar   NULL,
    "language_ar" varchar(255) NULL,
    "status" bigint NOT NULL DEFAULT 2,
    CONSTRAINT "pk_all_languages" PRIMARY KEY (
        "id"
    ),
    CONSTRAINT "uq_all_languages" UNIQUE (
        "language"
    )
);

CREATE TABLE "ranks" (
    "id" bigserial   NOT NULL,
    "rank" varchar   NOT NULL,
    "price" bigint   NOT NULL,
    "status" bigint   NOT NULL,
    "created_at" timestamptz  DEFAULT now() NOT NULL,
    "updated_at" timestamptz  DEFAULT now() NOT NULL,
    CONSTRAINT "pk_ranks" PRIMARY KEY (
        "id"
     )
);

CREATE TABLE "broker_company_agents" (
    "id" bigserial   NOT NULL,
    "brn" varchar(255)   NOT NULL,
    "experience_since" timestamptz   NULL,
    -- agent user id
    "users_id" bigint   NOT NULL,
    "nationalities" bigint[]   NOT NULL,
    "brn_expiry" timestamptz   NOT NULL,
    -- any documnet use for verification of the agent
    "verification_document_url" varchar(255)   NOT NULL,
    "about" varchar(255)   NULL,
    "about_arabic" varchar(255)   NULL,
    "linkedin_profile_url" varchar(255)   NULL,
    "facebook_profile_url" varchar(255)   NULL,
    "twitter_profile_url" varchar(255)   NULL,
    "broker_companies_id" bigint   NULL,
    "created_at" timestamptz  DEFAULT now() NOT NULL,
    "updated_at" timestamptz  DEFAULT now() NOT NULL,
    "status" bigint  DEFAULT 1 NOT NULL,
    "is_verified" bool  DEFAULT false NOT NULL,
    -- profile of the same user
    "profiles_id" bigint   NOT NULL,
    "telegram" varchar   NULL,
    "botim" varchar   NULL,
    "tawasal" varchar   NULL,
    -- foreign keys of cities table, the cities specified for the agent from where the agent will have properties or units
    "service_areas" bigint[]   NULL,
    "agent_rank" bigint   NOT NULL,
    CONSTRAINT "pk_broker_company_agents" PRIMARY KEY (
        "id"
     )
);

CREATE TABLE "currency" (
    "id" bigserial   NOT NULL,
    "currency" varchar(255)   NOT NULL,
    "currency_ar" VARCHAR NULL,
    "code" varchar(255)   NOT NULL,
    "flag" varchar   NOT NULL,
    "created_at" timestamptz  DEFAULT now() NOT NULL,
    "updated_at" timestamptz  DEFAULT now() NOT NULL,
    "currency_rate" float8 NOT NULL,
    "status" bigint NOT NULL,
    "deleted_at" timestamptz NULL,
    "updated_by" bigint NOT NULL,
    CONSTRAINT "pk_currency" PRIMARY KEY (
        "id"
     ),
    CONSTRAINT "uc_currency_currency" UNIQUE (
        "currency"
    ),
    CONSTRAINT "uc_currency_code" UNIQUE (
        "code"
    )

);
CREATE TABLE "bank_account_details" (
    "id" bigserial   NOT NULL,
    "account_name" varchar   NOT NULL,
    "account_number" varchar   NOT NULL,
    "iban" varchar   NOT NULL,
    "countries_id" bigint   NOT NULL,
    "currency_id" bigint   NOT NULL,
    "bank_name" varchar   NOT NULL,
    "bank_branch" varchar   NOT NULL,
    "swift_code" varchar   NOT NULL,
    "created_at" timestamptz  DEFAULT now() NOT NULL,
    "updated_at" timestamptz  DEFAULT now() NOT NULL,
    "entity_type_id" bigint   NOT NULL,
    "entity_id" bigint   NOT NULL,
    -- fk - users.id
    "updated_by" bigint   NULL,
    CONSTRAINT "pk_bank_account_details" PRIMARY KEY (
        "id"
     )
);

CREATE TABLE "views" (
    "id" bigserial   NOT NULL,
    "title" varchar(255)   NOT NULL,
    "status" bigint NOT NULL,
    "icon"  varchar NULL, 
    "created_at" timestamptz  DEFAULT now() NOT NULL,
    "updated_at" timestamptz  DEFAULT now() NOT NULL,
    "title_ar" varchar NULL,
    CONSTRAINT "pk_views" PRIMARY KEY (
        "id"
     )
);

CREATE TABLE "projects" (
    "id" bigserial   NOT NULL,
    "project_name" varchar   NOT NULL,
    "project_name_ar" varchar NULL,
    "ref_number" varchar  NOT NULL,
    "no_of_views" bigint  DEFAULT 0 NOT NULL,
    "is_verified" bool   NOT NULL,
    "project_rank" bigint  DEFAULT 1 NOT NULL,
    "addresses_id" bigint   NOT NULL,
    -- phases_id bigint[]
    "status" bigint  DEFAULT 1 NOT NULL,
    "developer_companies_id" bigint   NOT NULL,  -- > new company table 
    "developer_company_branches_id" bigint   NULL,
    -- is_shared bool DEFAULT=false
    "countries_id" bigint   NOT NULL,
    "created_at" timestamptz  DEFAULT now() NOT NULL,
    "updated_at" timestamptz  DEFAULT now() NOT NULL,
    "is_multiphase" bool   NOT NULL,
    "live_status" bool  DEFAULT true NOT NULL,
    "project_no" varchar   NOT NULL,
    "license_no" varchar   NOT NULL,
    "users_id" bigint   NOT NULL,
    -- we are already managing this from facts
    -- completion_status bigint
    -- completion_percentage float NULL
    -- completion_percentage_date timestamptz NULL
    "description" varchar   NOT NULL,
    "description_arabic" varchar   NULL,
    "rating" float  DEFAULT 0.0 NOT NULL,
    "polygon_coords" jsonb   NOT NULL,
    "facts" jsonb NOT NULL,
    "exclusive" boolean NOT NULL DEFAULT false,
    "start_date" DATE NULL,
    "end_date" DATE NULL,
    "slug" varchar(255) NOT NULL,
    "deleted_at" timestamptz NULL,
    "bank_name" VARCHAR NULL,
    "registration_date" DATE NULL,
    "escrow_number" VARCHAR NULL,
    "refreshed_at"timestamptz NULL,
    CONSTRAINT "pk_projects" PRIMARY KEY (
        "id"
     ),
    CONSTRAINT "uc_projects_ref_number" UNIQUE (
        "ref_number"
    )
);

CREATE TABLE "project_promotions" (
    "id" bigserial   NOT NULL,
    "promotion_types_id" bigint   NOT NULL,
    "description" varchar   NOT NULL,
    "expiry_date" timestamptz   NOT NULL,
    "status" bigint  DEFAULT 1 NOT NULL,
    "projects_id" bigint   NOT NULL,
    "phases_id" bigint   NULL,
    "created_at" timestamptz  DEFAULT now() NOT NULL,
    "updated_at" timestamptz  DEFAULT now() NOT NULL,
    "live_status" bool  DEFAULT true NOT NULL,
    "ref_no" varchar   NOT NULL,
    "is_phase" bool  DEFAULT false NOT NULL,
    CONSTRAINT "pk_project_promotions" PRIMARY KEY (
        "id"
     ),
    CONSTRAINT "uc_project_promotions_ref_no" UNIQUE (
        "ref_no"
    )
);

CREATE TABLE "promotion_types" (
    "id" bigserial   NOT NULL,
    "types" varchar   NOT NULL,
    "status" bigint  DEFAULT 1 NOT NULL,
    "created_at" timestamptz  DEFAULT now() NOT NULL,
    "updated_at" timestamptz  DEFAULT now() NOT NULL,
    CONSTRAINT "pk_promotion_types" PRIMARY KEY (
        "id"
     ),
    CONSTRAINT "uc_promotion_types_types" UNIQUE (
        "types"
    )
);

CREATE TABLE "project_requests" (
    "id" bigserial   NOT NULL,
    "request_type" bigint   NOT NULL,
    "profiles_id" bigint   NOT NULL,
    "projects_id" bigint   NOT NULL,
    "created_at" timestamptz  DEFAULT now() NOT NULL,
    "updated_at" timestamptz  DEFAULT now() NOT NULL,
    "status" bigint  DEFAULT 1 NOT NULL,
    "ref_no" varchar   NOT NULL,
    "users_id" bigint   NOT NULL,
    CONSTRAINT "pk_project_requests" PRIMARY KEY (
        "id"
     ),
    CONSTRAINT "uc_project_requests_ref_no" UNIQUE (
        "ref_no"
    )
);

CREATE TABLE "documents_category" (
    "id" bigserial   NOT NULL,
    "category" varchar   NOT NULL,
    "created_at" timestamptz  DEFAULT now() NOT NULL,
    "updated_at" timestamptz  DEFAULT now() NOT NULL,
    "status" bigint  DEFAULT 1 NOT NULL,
    "category_ar" varchar NULL,
    CONSTRAINT "pk_documents_category" PRIMARY KEY (
        "id"
     )
);

CREATE TABLE "documents_subcategory" (
    "id" bigserial   NOT NULL,
    "sub_category" varchar   NOT NULL,
    "created_at" timestamptz  DEFAULT now() NOT NULL,
    "updated_at" timestamptz  DEFAULT now() NOT NULL,
    "documents_category_id" bigint   NOT NULL,
    "status" bigint  DEFAULT 1 NOT NULL,
    "sub_category_ar" varchar NULL,
    CONSTRAINT "pk_documents_subcategory" PRIMARY KEY (
        "id"
     )
);

-- composite_unique_phase_name_projects_id
-- because of phase name must be unique inside same project id but can be same in different project
CREATE TABLE "phases" (
    "id" bigserial   NOT NULL,
    "phase_name" varchar NOT NULL,
    -- added by creenx 2024-02-27 1756
    "addresses_id" bigint   NULL,
    -- no_of_unit_types bigint
    "created_at" timestamptz  DEFAULT now() NOT NULL,
    "updated_at" timestamptz  DEFAULT now() NOT NULL,
    "status" bigint   NOT NULL,
    "live_status" bool  DEFAULT true NOT NULL,
    "ref_no" varchar   NOT NULL,
    -- "openhouse_start_datetime" timestamptz   NULL,
    -- "openhouse_end_datetime" timestamptz   NULL,
    -- later make it not null & foriegn key with projects table & remove phases id list in project table
    "projects_id" bigint   NOT NULL,
    "rating" float  DEFAULT 0.0 NOT NULL,
    "description" varchar   NOT NULL,
    "description_ar" varchar   NULL,
    "polygon_coords" jsonb   NOT NULL,
    "facts" jsonb NOT NULL,
    "exclusive" boolean NOT NULL DEFAULT false,
    "start_date" DATE NULL,
    "end_date" DATE NULL,
    "bank_name" VARCHAR NOT NULL,
    "registration_date" DATE NOT NULL,
    "escrow_number" VARCHAR NOT NULL,
    CONSTRAINT "pk_phases" PRIMARY KEY (
        "id"
     ),
    CONSTRAINT "uc_phases_ref_no" UNIQUE (
        "ref_no"
    )
);

-- new changes
CREATE TABLE "profiles" (
    "id" bigserial   NOT NULL,
    "first_name" varchar   NOT NULL,
    "last_name" varchar   NOT NULL,
    -- email varchar unique
    "addresses_id" bigint   NOT NULL,
    "profile_image_url" varchar   NULL,
    "secondary_number" varchar   NULL,
    "whatsapp_number" varchar   NULL,
    "show_whatsapp_number" bool   NULL,
    "botim_number" varchar   NULL,
    "show_botim_number" bool   NULL,
    "tawasal_number" varchar   NULL,
    "show_tawasal_number" bool   NULL,
    -- better using enum
    "gender" bigint   NULL,
    "created_at" timestamptz  DEFAULT now() NOT NULL,
    "updated_at" timestamptz  DEFAULT now() NOT NULL,
    "ref_no" varchar   NOT NULL,
    "cover_image_url" varchar   NULL,
    -- noc_no varchar
    -- noc_image_url varchar
    -- noc_expiry_date timestamptz
    -- added by Reyan 4-Sep-2024
    "passport_no" varchar   NULL,
    -- added by Reyan 4-Sep-2024
    "passport_image_url" varchar   NULL,
    "passport_expiry_date" timestamptz NULL,
     "about" varchar   NULL,
    "about_arabic" varchar   NULL,
    "users_id" bigint NOT NULL,
    "telegram_number" varchar NULL,
    CONSTRAINT "pk_profiles" PRIMARY KEY (
        "id"
    )
);
 

CREATE TABLE "user_types" (
    "id" bigserial   NOT NULL,
    "user_type" varchar(255)   NOT NULL,
    "created_at" timestamptz  DEFAULT now() NOT NULL,
    "updated_at" timestamptz  DEFAULT now() NOT NULL,
    "user_type_ar" varchar NULL,
    CONSTRAINT "pk_user_types" PRIMARY KEY (
        "id"
     )
);



CREATE TABLE "users" (
    "id" bigserial   NOT NULL,
    -- saif -should have another email in profile 26/09/2024
    "email" varchar   NOT NULL,
    "username" varchar   NOT NULL,
    "password" varchar   NOT NULL,
    "status" bigint   NOT NULL,
    -- FK >- roles.id
    "roles_id" bigint   NULL,
    "user_types_id" bigint   NOT NULL,
    "social_login" varchar   NULL,
    -- added by Reyan 5-Sep-2024
    "show_hide_details" bool  DEFAULT false NOT NULL,
    -- prefers_language varchar default=US-EN
    "experience_since" timestamptz   NULL,
    "is_verified" bool  DEFAULT false NOT NULL,
    "created_at" timestamptz  DEFAULT now() NOT NULL,
    "updated_at" timestamptz  DEFAULT now() NOT NULL,
    "phone_number" varchar NULL, -- must be unique from code side, if there is phone number
    "is_phone_verified" bool DEFAULT false NOT NULL,
    "is_email_verified" bool DEFAULT false NOT NULL,
    "active_company" bigint NULL,
    "country_code" bigint NULL,
    "profile_views" bigint DEFAULT 0 NOT NULL,
    CONSTRAINT "pk_users" PRIMARY KEY (
        "id"
     ),
    CONSTRAINT "uc_users_email" UNIQUE (
        "email"
    ),
    CONSTRAINT "uc_users_username" UNIQUE (
        "username"
    )
);
 
CREATE TABLE "company_types" (
    "id" bigserial   NOT NULL,
    "title" varchar   NOT NULL,
    "industry_id" bigint   NOT NULL,
    -- Title -->
    "image_url" varchar   NULL,
    "created_at" timestamptz  DEFAULT now() NOT NULL,
    "updated_at" timestamptz  DEFAULT now() NOT NULL,
    "title_ar" varchar NULL,
    CONSTRAINT "pk_company_types" PRIMARY KEY (
        "id"
     ),
    CONSTRAINT "uc_company_types_title" UNIQUE (
        "title"
    )
);

-- default data -- don't remove
INSERT INTO company_types(
    title
)VALUES('Broker Company'),('Developer Company'),('Services Company'),('Product Company');


CREATE TABLE "company_activities" (
    "id" bigserial   NOT NULL, 
    "company_category_id" bigint   NOT NULL,
    "activity_name" varchar   NOT NULL,
    "icon_url" varchar   NULL,
    -- FK >-  tags.id
    "tags" varchar[]   NOT NULL,
    "created_by" bigint   NOT NULL,
    "created_at" timestamptz  DEFAULT now() NOT NULL,
    "updated_at" timestamptz  DEFAULT now() NOT NULL,
    -- fk - users.id
    "updated_by" bigint   NULL,
    "description" varchar   NULL,
    "description_ar" varchar   NULL,
    "status" bigint DEFAULT 2 NOT NULL,
    "activity_name_ar" varchar NULL,
    "horizontal_image" varchar NULL,
    CONSTRAINT "pk_company_activities" PRIMARY KEY (
        "id"
     ),
    CONSTRAINT "uc_company_activities_company_category_id_activity_name" UNIQUE (
        "company_category_id","activity_name"
    )
);

CREATE TABLE "services" (
    "id" bigserial   NOT NULL,
    "ref_no" varchar   NOT NULL,
    "company_id" bigint   NOT NULL,
    "company_activities_id" bigint   NOT NULL,
    "service_name" varchar   NOT NULL,
    "description" varchar   NOT NULL,
    "description_ar" varchar   NOT NULL,
    "price" float   NOT NULL,
    "tag_id" bigint[]   NOT NULL,
    "service_rank" int   NOT NULL,
    "created_by" bigint   NOT NULL,
    "created_at" timestamptz  DEFAULT now() NOT NULL,
    "updated_at" timestamptz  DEFAULT now() NOT NULL,
    "status" bigint DEFAULT 1 NOT NULL,
    "slug" varchar(255) NOT NULL,
    "service_name_ar" varchar NULL,
    CONSTRAINT "pk_services" PRIMARY KEY (
        "id"
     )
);

CREATE TABLE "blog_categories" (
    "id" bigserial   NOT NULL,
    "category_title" varchar   NOT NULL,
    "status" bigint   NOT NULL,
    "created_at" timestamptz  DEFAULT now() NOT NULL,
    "updated_at" timestamptz  DEFAULT now() NOT NULL,
    "description" varchar NULL,
    "category_title_ar" varchar NULL,
    "description_ar" varchar NULL,
    CONSTRAINT "pk_blog_categories" PRIMARY KEY (
        "id"
     )
);

CREATE TABLE "roles_permissions" (
    "id" bigserial   NOT NULL,
    "roles_id" bigint   NOT NULL,
    -- its list of permissions table
    "permissions_id" bigint[]   NOT NULL,
    "sub_section_permission" bigint[]   NOT NULL,
    "created_at" timestamptz  DEFAULT now() NOT NULL,
    "updated_at" timestamptz  DEFAULT now() NOT NULL,
    CONSTRAINT "pk_roles_permissions" PRIMARY KEY (
        "id"
     )
);

CREATE TABLE "xml_url" (
    "id" bigserial   NOT NULL,
    "url" varchar   NOT NULL,
    "company_id" bigint   NOT NULL,
    "contact_email" varchar NOT NULL,
    "status" bigint   NOT NULL,
    "created_at" timestamptz  DEFAULT now() NOT NULL,
    "updated_at" timestamptz  DEFAULT now() NOT NULL,
    "last_update" timestamptz NULL,
    "last_report" varchar NULL,
    CONSTRAINT "pk_xml_url" PRIMARY KEY (
        "id"
     )
);

CREATE TABLE "exchange_offer_category" (
    "id" bigserial   NOT NULL,
    "title" varchar   NOT NULL,
    "ref_id" varchar   NOT NULL,
    CONSTRAINT "pk_exchange_offer_category" PRIMARY KEY (
        "id"
     )
);

CREATE TABLE "leaders" (
    "id" bigserial   NOT NULL,
    "name" varchar   NOT NULL,
    "position" varchar   NOT NULL,
    "description" varchar   NOT NULL,
    "image_url" varchar   NOT NULL,
    "is_branch" boolean   NOT NULL,
    -- 1 => broker company , 2 => developer , 3 => service company
    "company_type" bigint   NOT NULL,
    "company_id" bigint   NOT NULL,
    -- create by user id ...
    "users_id" bigint   NOT NULL,
    "created_at" timestamptz  DEFAULT now() NOT NULL,
    "updated_at" timestamptz  DEFAULT now() NOT NULL,
    -- added for verification
    "is_verified" bool  DEFAULT false NOT NULL,
    CONSTRAINT "pk_leaders" PRIMARY KEY (
        "id"
     )
);

CREATE TABLE "company_users" (
    "id" bigserial   NOT NULL,
    -- get type
    "users_id" bigint   NOT NULL,
    "extension" varchar null,
    "company_id" bigint   NOT NULL,
    "company_department" bigint  NULL,
    "company_roles" bigint   NULL,
    "user_rank" bigint   NOT NULL,
    "leader_id" bigint NULL,
    -- status bigint
    "is_verified" bool   NOT NULL,
    -- profiles_id bigint FK >- profiles.id
    "created_by" bigint   NOT NULL,
    "created_at" timestamptz  DEFAULT now() NOT NULL,
    "updated_at" timestamptz  DEFAULT now() NOT NULL,
    "active_listings" BIGINT DEFAULT 0,
    CONSTRAINT "pk_company_users" PRIMARY KEY (
        "id"
     )
);

ALTER TABLE "company_users" ADD CONSTRAINT "fk_company_users_users_id" FOREIGN KEY("users_id")
REFERENCES "users" ("id");

ALTER TABLE "company_users" ADD CONSTRAINT "fk_company_users_company_id" FOREIGN KEY("company_id")
REFERENCES "companies" ("id");

ALTER TABLE "company_users" ADD CONSTRAINT "fk_company_users_company_department" FOREIGN KEY("company_department")
REFERENCES "department" ("id");

ALTER TABLE "company_users" ADD CONSTRAINT "fk_company_users_company_roles" FOREIGN KEY("company_roles")
REFERENCES "roles" ("id");

ALTER TABLE "company_users" ADD CONSTRAINT "fk_company_users_created_by" FOREIGN KEY("created_by")
REFERENCES "users" ("id");

CREATE TABLE "document_categories" (
    "id" bigserial   NOT NULL,
    "parent_category_id" bigint   NOT NULL,
    "title" varchar   NOT NULL,
    "title_ar" varchar   NOT NULL,
    CONSTRAINT "pk_document_categories" PRIMARY KEY (
        "id"
     )
);

CREATE TABLE "section_permission" (
    "id" bigserial   NOT NULL,
    "title" varchar   NOT NULL,
    "sub_title" varchar   NULL,
    "indicator" bigint  DEFAULT 0 NOT NULL,
    "created_at" timestamptz  DEFAULT now() NOT NULL,
    "updated_at" timestamptz  DEFAULT now() NOT NULL,
    CONSTRAINT "pk_section_permission" PRIMARY KEY (
        "id"
     )
);

CREATE TABLE "permissions" (
    "id" bigserial   NOT NULL,
    "title" varchar   NOT NULL,
    "sub_title" varchar   NULL,
    "indicator" bigint  DEFAULT 0 NOT NULL,
    "section_permission_id" bigint   NOT NULL,
    "created_at" timestamptz  DEFAULT now() NOT NULL,
    "updated_at" timestamptz  DEFAULT now() NOT NULL,
    CONSTRAINT "pk_permissions" PRIMARY KEY (
        "id"
     )
);

CREATE TABLE "sub_section" (
    "id" bigserial   NOT NULL,
    "sub_section_name" varchar   NOT NULL,
    "sub_section_name_constant" varchar   NOT NULL,
    "permissions_id" bigint   NOT NULL,
    "indicator" bigint  DEFAULT 0 NOT NULL,
    "sub_section_button_id" bigint   NOT NULL,
    "sub_section_button_action" varchar   NOT NULL,
    "created_at" timestamptz  DEFAULT now() NOT NULL,
    "updated_at" timestamptz  DEFAULT now() NOT NULL,
    CONSTRAINT "pk_sub_section" PRIMARY KEY (
        "id","sub_section_button_id"
     )
);

CREATE TABLE "tags" (
    "id" bigserial   NOT NULL,
    "tag_name" varchar   NOT NULL,
    "created_at" timestamptz  DEFAULT now() NOT NULL,
    "type_name_ar" varchar NULL,
    CONSTRAINT "pk_tags" PRIMARY KEY (
        "id"
     )
);

CREATE TABLE "candidates_milestone" (
    "id" bigserial   NOT NULL,
    "candidates_id" bigint   NOT NULL,
    "application_status" bigint   NOT NULL,
    "status_date" timestamptz  DEFAULT now() NOT NULL,
    CONSTRAINT "pk_candidates_milestone" PRIMARY KEY (
        "id"
     )
);

CREATE TABLE "webportals" (
    "id" bigserial   NOT NULL,
    -- company_type_id bigint
    -- companies_id bigint
    -- is_branch bool
    "portal_name" varchar   NOT NULL,
    "contact_person" varchar   NOT NULL,
    "portal_url" varchar   NOT NULL,
    "portal_subscription" bigint   NOT NULL,
    "publish_status" varchar   NOT NULL,
    "description" varchar   NOT NULL,
    "is_favorite" bool   NOT NULL,
    "xml_structure" bigint   NOT NULL,
    "xml_file_url" varchar   NOT NULL,
    "portal_logo_url" varchar   NOT NULL,
    "created_at" timestamptz  DEFAULT now() NOT NULL,
    "created_by" bigint   NOT NULL,
    CONSTRAINT "pk_webportals" PRIMARY KEY (
        "id"
     )
);

CREATE TABLE "banks" (
    "id" bigserial   NOT NULL,
    "bank_name" varchar   NOT NULL,
    "bank_logo_url" varchar   NOT NULL,
    "created_at" timestamptz  DEFAULT now() NOT NULL,
    CONSTRAINT "pk_banks" PRIMARY KEY (
        "id"
     )
);

CREATE TABLE "global_tagging" (
    "id" bigserial NOT NULL,
    "section" varchar  NOT NULL,
    "tag_name" varchar   NOT NULL,
    "created_at" timestamptz  DEFAULT now() NOT NULL,
    "text_color" varchar NULL,
    "background_color" varchar NULL,
    "company_id" BIGINT NOT NULL,
    CONSTRAINT "pk_global_tagging" PRIMARY KEY (
        "id"
     ),
    CONSTRAINT "uc_global_tagging_tag_name" UNIQUE (
        "tag_name"
    )
);

CREATE TABLE "openhouse" (
    "id" bigserial   NOT NULL,
    "ref_no" varchar   NOT NULL,
    "created_by" bigint   NOT NULL,
    "property_id" bigint   NOT NULL,
    "start_date" timestamptz   NOT NULL,
    "end_date" timestamptz   NOT NULL,
    -- status bigint DEFAULT=1
    "created_at" timestamptz  DEFAULT now() NOT NULL,
    "updated_at" timestamptz  DEFAULT now() NOT NULL,
    "sessions" jsonb   NOT NULL,
    CONSTRAINT "pk_openhouse" PRIMARY KEY (
        "id"
     ),
    CONSTRAINT "uc_openhouse_ref_no" UNIQUE (
        "ref_no"
    )
);

CREATE TABLE "timeslots" (
    "id" bigserial   NOT NULL,
    "date" timestamptz   NOT NULL,
    "start_time" timestamptz   NOT NULL,
    "end_time" timestamptz   NOT NULL,
    "status" bigint  DEFAULT 1 NOT NULL,
    "entity_type_id" bigint   NOT NULL,
    "entity_id" bigint   NOT NULL,
    CONSTRAINT "pk_timeslots" PRIMARY KEY (
        "id"
     )
);

CREATE TABLE "appointment" (
    "id" bigserial   NOT NULL,
    "timeslots_id" bigint   NOT NULL,
    "created_by" bigint   NOT NULL,
    "status" bigint  DEFAULT 1 NOT NULL,
    "client_id" bigint   NULL,
    "remarks" varchar   NULL,
    "created_at" timestamptz  DEFAULT now() NOT NULL,
    "updated_at" timestamptz  DEFAULT now() NOT NULL,
    "background_color" varchar   NOT NULL,
    "appoinment_type" BIGINT NOT NULL,
    "appoinment_app" BIGINT  NULL,
    "valid_id" BIGINT NOT NULL,
    CONSTRAINT "pk_appointment" PRIMARY KEY (
        "id"
     )
);

CREATE TABLE "schedule_view" (
    "id" bigserial   NOT NULL,
    "ref_no" varchar   NOT NULL,
    "created_by" bigint   NOT NULL,
    "owner_id" bigint   NULL,
    "entity_type_id" bigint   NOT NULL,
    "entity_id" bigint   NOT NULL,
    "start_date" timestamptz   NOT NULL,
    "end_date" timestamptz   NOT NULL,
    "created_at" timestamptz  DEFAULT now() NOT NULL,
    "updated_at" timestamptz  DEFAULT now() NOT NULL,
    "interval_time" bigint   NOT NULL,
    "sessions" jsonb   NOT NULL,
    "lat" varchar NOT NULL,
    "lng" varchar NOT NULL,
    CONSTRAINT "pk_schedule_view" PRIMARY KEY (
        "id"
     ),
    CONSTRAINT "uc_schedule_view_ref_no" UNIQUE (
        "ref_no"
    )
);
-- --------------------------- Pages Section ---------------------------------
-- --------------------------- creenx 2024-05-25 1555H -----------------------
CREATE TABLE "pages" (
    "id" bigserial   NOT NULL,
    "title" varchar   NOT NULL,
    "page_category" bigint   NOT NULL,
    -- Page Category
    "page_type" bigint   NOT NULL,
    -- Page Type
    "wysiwyg" varchar   NOT NULL,
    "status" bigint   NOT NULL,
    -- Status
    "created_at" timestamptz  DEFAULT now() NOT NULL,
    "updated_at" timestamptz   NULL,
    CONSTRAINT "pk_pages" PRIMARY KEY (
        "id"
     )
);

CREATE TABLE "quality_score_policies" (
    "id" bigserial   NOT NULL,
    "policy_name" varchar   NOT NULL,
    "policy_type" varchar   NOT NULL,
    "parameter_name" varchar   NOT NULL,
    "parameter_value" varchar   NOT NULL,
    CONSTRAINT "pk_policies" PRIMARY KEY (
        "id"
     )
);
-- default data -- don't remove
INSERT INTO quality_score_policies(policy_name, policy_type, parameter_name, parameter_value) VALUES
('title', 'char', 'min', '40'),
('title', 'char', 'max', '60'),
('description', 'char', 'min', '750'),
('description', 'char', 'max', '2000'),
('address', 'field', 'required', 'country,state,city,community'),
('media', 'file', 'min', '5'),
('media', 'file', 'max', '30');

CREATE TABLE "companies" (
    "id" bigserial   NOT NULL,
    "ref_no" varchar   NOT NULL,
    "company_name" varchar   NOT NULL,
    -- company_category_id bigint FK >-  company_category.id
    -- FK >-  company_activities.id
    "company_activities_id" bigint[]   NOT NULL,
    -- self-reference
    "company_parent_id" bigint   NULL,
    "tag_line" varchar   NULL,
    "description" varchar   NOT NULL,
    "description_ar" varchar   NULL,
    "logo_url" varchar   NOT NULL,
    "email" varchar   NOT NULL,
    "phone_number" varchar   NOT NULL,
    "whatsapp_number" varchar   NULL,
    "is_verified" bool   NOT NULL,
    "website_url" varchar   NULL,
    "cover_image_url" varchar   NOT NULL,
    "no_of_employees" bigint   NULL,
    "company_rank" bigint  DEFAULT 1 NOT NULL,
    "status" bigint   NOT NULL,
    "company_type" bigint[] NULL,
    "addresses_id" bigint   NOT NULL,
    "users_id" bigint   NOT NULL,
    -- country_id bigint FK >- countries.id
    "created_by" bigint   NOT NULL,
    "created_at" timestamptz  DEFAULT now() NOT NULL,
    "updated_at" timestamptz  DEFAULT now() NOT NULL,
    -- FK - users.id
    "updated_by" bigint   NULL,
    "location_url" varchar NULL,
    "vat_no" varchar NULL,
    "vat_status" bigint NULL,
    "vat_file_url" varchar NULL,
    "company_name_ar" varchar NULL,
    "horizontal_image" varchar NULL,
    "company_map_url" VARCHAR NULL,
    "total_rate_limit" bigint NULL,
    CONSTRAINT "pk_companies" PRIMARY KEY (
        "id"
     ),
    CONSTRAINT "uc_companies_ref_no" UNIQUE (
        "ref_no"
    ),
    CONSTRAINT "uc_companies_company_name" UNIQUE (
        "company_name"
    )
);

CREATE TABLE "companies_leadership" (
    "id" bigserial   NOT NULL,
    "name" varchar   NOT NULL,
    "position" varchar   NOT NULL,
    "sort_order" bigint NULL,
    "description_ar" varchar NULL,
    "description" varchar   NOT NULL,
    "image_url" varchar   NOT NULL,
    "is_verified" bool  DEFAULT false NOT NULL,
    "companies_id" bigint   NOT NULL,
    "created_by" bigint   NOT NULL,
    "created_at" timestamptz  DEFAULT now() NOT NULL,
    "updated_at" timestamptz  DEFAULT now() NOT NULL,
    "position_ar" varchar  NULL,
    "name_ar" varchar  NULL,
    CONSTRAINT "pk_companies_leadership" PRIMARY KEY (
        "id"
     )
);

ALTER TABLE "sub_communities" ADD CONSTRAINT "fk_sub_communities_communities_id" FOREIGN KEY("communities_id")
REFERENCES "communities" ("id");

ALTER TABLE "communities" ADD CONSTRAINT "fk_communities_cities_id" FOREIGN KEY("cities_id")
REFERENCES "cities" ("id");

ALTER TABLE "cities" ADD CONSTRAINT "fk_cities_states_id" FOREIGN KEY("states_id")
REFERENCES "states" ("id");

ALTER TABLE "states" ADD CONSTRAINT "fk_states_countries_id" FOREIGN KEY("countries_id")
REFERENCES "countries" ("id");

ALTER TABLE "addresses" ADD CONSTRAINT "fk_addresses_countries_id" FOREIGN KEY("countries_id")
REFERENCES "countries" ("id");

ALTER TABLE "addresses" ADD CONSTRAINT "fk_addresses_states_id" FOREIGN KEY("states_id")
REFERENCES "states" ("id");

ALTER TABLE "addresses" ADD CONSTRAINT "fk_addresses_cities_id" FOREIGN KEY("cities_id")
REFERENCES "cities" ("id");

ALTER TABLE "addresses" ADD CONSTRAINT "fk_addresses_communities_id" FOREIGN KEY("communities_id")
REFERENCES "communities" ("id");

ALTER TABLE "addresses" ADD CONSTRAINT "fk_addresses_sub_communities_id" FOREIGN KEY("sub_communities_id")
REFERENCES "sub_communities" ("id");

ALTER TABLE "addresses" ADD CONSTRAINT "fk_addresses_locations_id" FOREIGN KEY("locations_id")
REFERENCES "locations" ("id");

ALTER TABLE "projects" ADD CONSTRAINT "fk_projects_addresses_id" FOREIGN KEY("addresses_id")
REFERENCES "addresses" ("id");

ALTER TABLE "projects" ADD CONSTRAINT "fk_projects_developer_companies_id" FOREIGN KEY("developer_companies_id")
REFERENCES "companies" ("id");

ALTER TABLE "projects" ADD CONSTRAINT "fk_projects_countries_id" FOREIGN KEY("countries_id")
REFERENCES "countries" ("id");

ALTER TABLE "projects" ADD CONSTRAINT "fk_projects_users_id" FOREIGN KEY("users_id")
REFERENCES "users" ("id");

ALTER TABLE "profiles" ADD CONSTRAINT "fk_profiles_addresses_id" FOREIGN KEY("addresses_id")
REFERENCES "addresses" ("id");

ALTER TABLE "profiles" ADD CONSTRAINT "fk_profiles_users_id" FOREIGN KEY("users_id")
REFERENCES "users" ("id");

ALTER TABLE "users" ADD CONSTRAINT "fk_users_user_types_id" FOREIGN KEY("user_types_id")
REFERENCES "user_types" ("id");

ALTER TABLE "services" ADD CONSTRAINT "fk_services_company_id" FOREIGN KEY("company_id")
REFERENCES "companies" ("id");

ALTER TABLE "services" ADD CONSTRAINT "fk_services_company_activities_id" FOREIGN KEY("company_activities_id")
REFERENCES "company_activities" ("id");

ALTER TABLE "services" ADD CONSTRAINT "fk_services_created_by" FOREIGN KEY("created_by")
REFERENCES "users" ("id");

ALTER TABLE "leaders" ADD CONSTRAINT "fk_leaders_users_id" FOREIGN KEY("users_id")
REFERENCES "users" ("id");

ALTER TABLE "webportals" ADD CONSTRAINT "fk_webportals_created_by" FOREIGN KEY("created_by")
REFERENCES "users" ("id");

ALTER TABLE "community_guides" ADD CONSTRAINT "fk_community_guides_countries_id" FOREIGN KEY("countries_id")
REFERENCES "countries" ("id");

ALTER TABLE "community_guides" ADD CONSTRAINT "fk_community_guides_states_id" FOREIGN KEY("states_id")
REFERENCES "states" ("id");

ALTER TABLE "community_guides" ADD CONSTRAINT "fk_community_guides_cities_id" FOREIGN KEY("cities_id")
REFERENCES "cities" ("id");

ALTER TABLE "community_guides" ADD CONSTRAINT "fk_community_guides_community_id" FOREIGN KEY("community_id")
REFERENCES "communities" ("id");

ALTER TABLE "community_guides" ADD CONSTRAINT "fk_community_guides_subcommunity_id" FOREIGN KEY("subcommunity_id")
REFERENCES "sub_communities" ("id");

ALTER TABLE "community_guides" ADD CONSTRAINT "fk_community_guides_created_by" FOREIGN KEY("created_by")
REFERENCES "users" ("id");

ALTER TABLE "units" ADD CONSTRAINT "fk_units_created_by" FOREIGN KEY("created_by")
REFERENCES "users" ("id");

ALTER TABLE "openhouse" ADD CONSTRAINT "fk_openhouse_created_by" FOREIGN KEY("created_by")
REFERENCES "users" ("id");

ALTER TABLE "openhouse" ADD CONSTRAINT "fk_openhouse_property_id" FOREIGN KEY("property_id")
REFERENCES "property" ("id");

ALTER TABLE "timeslots" ADD CONSTRAINT "fk_timeslots_entity_type_id" FOREIGN KEY("entity_type_id")
REFERENCES "entity_type" ("id");

ALTER TABLE "appointment" ADD CONSTRAINT "fk_appointment_timeslots_id" FOREIGN KEY("timeslots_id")
REFERENCES "timeslots" ("id");

ALTER TABLE "appointment" ADD CONSTRAINT "fk_appointment_created_by" FOREIGN KEY("created_by")
REFERENCES "users" ("id");

ALTER TABLE "schedule_view" ADD CONSTRAINT "fk_schedule_view_created_by" FOREIGN KEY("created_by")
REFERENCES "users" ("id");

ALTER TABLE "schedule_view" ADD CONSTRAINT "fk_schedule_view_entity_type_id" FOREIGN KEY("entity_type_id")
REFERENCES "entity_type" ("id");
 
CREATE INDEX "idx_appointment_client_id"
ON "appointment" ("client_id");

CREATE MATERIALIZED VIEW autocomplete_view AS
SELECT 
    sub_community AS name,
    'sub_community' AS type
FROM sub_communities
UNION ALL
SELECT 
    community,
    'community'
FROM communities
UNION ALL
SELECT 
    city,
    'city'
FROM cities
UNION ALL
SELECT 
    state,
    'state'
FROM states
UNION ALL
SELECT 
    country,
    'country'
FROM countries;

CREATE MATERIALIZED VIEW section_permission_mv AS
SELECT * FROM section_permission;

CREATE MATERIALIZED VIEW permissions_mv AS
SELECT * FROM permissions;

CREATE MATERIALIZED VIEW sub_section_mv AS
SELECT * FROM sub_section;

ALTER TABLE "companies" ADD CONSTRAINT "fk_companies_addresses_id" FOREIGN KEY("addresses_id")
REFERENCES "addresses" ("id");

ALTER TABLE "companies" ADD CONSTRAINT "fk_companies_users_id" FOREIGN KEY("users_id")
REFERENCES "users" ("id");

ALTER TABLE "companies" ADD CONSTRAINT "fk_companies_created_by" FOREIGN KEY("created_by")
REFERENCES "users" ("id");

COMMENT ON TABLE companies IS 'table for company information';
COMMENT ON COLUMN companies.company_rank IS 'rank of the company i.e. standard,featured, premium,top deal etc.';
COMMENT ON COLUMN companies.users_id IS 'admin user of the company';

ALTER TABLE "companies_leadership" ADD CONSTRAINT "fk_companies_leadership_companies_id" FOREIGN KEY("companies_id")
REFERENCES "companies" ("id");

ALTER TABLE "companies_leadership" ADD CONSTRAINT "fk_companies_leadership_created_by" FOREIGN KEY("created_by")
REFERENCES "users" ("id");

CREATE TABLE "financial_providers" (
    "id" bigserial   NOT NULL,
    "ref_no" varchar   NOT NULL,
    "provider_type" bigint   NOT NULL,
    "provider_name" varchar   NOT NULL,
    "logo_url" varchar   NOT NULL,
    "created_at" timestamptz  DEFAULT now() NOT NULL,
    "updated_at" timestamptz  DEFAULT now() NOT NULL,
    CONSTRAINT "pk_financial_providers" PRIMARY KEY (
        "id"
     ),
    CONSTRAINT "uc_financial_providers_ref_no" UNIQUE (
        "ref_no"
    )
);

CREATE TABLE "project_financial_provider" (
    "id" bigserial   NOT NULL,
    "projects_id" bigint   NOT NULL,
    "phases_id" bigint   NULL,
    -- FK >- financial_providers.id
    "financial_providers_id" bigint[]   NULL,
    CONSTRAINT "pk_project_financial_provider" PRIMARY KEY (
        "id"
     )
);

ALTER TABLE "project_financial_provider" ADD CONSTRAINT "fk_project_financial_provider_projects_id" FOREIGN KEY("projects_id")
REFERENCES "projects" ("id");


COMMENT ON COLUMN financial_providers.provider_type IS '1 => Bank & 2 => Financial Institution';
COMMENT ON COLUMN project_financial_provider.financial_providers_id IS 'foriegn key ids of table financial_providers';
 
CREATE TABLE IF NOT EXISTS auctions (
    id BIGSERIAL PRIMARY KEY,
    ref_no VARCHAR UNIQUE,
    auction_title VARCHAR UNIQUE,
    auction_description VARCHAR(255),
    auction_category BIGINT,
    -- Categories (Constant)
    -- 1 - On-site
    -- 2 - Online
    companies_id BIGINT REFERENCES companies(id),
    mobile_number VARCHAR,
    email_address VARCHAR,
    whatsapp VARCHAR,
    select_type BIGINT NOT NULL,
    property_name VARCHAR,
    property_category BIGINT,
    -- Property Types (Constant)
    -- 1 - Residential
    -- 2 - Commercial
    -- 3 - Agriculture
    -- 4 - Industrial
    property_usage BIGINT REFERENCES property_types(id),
    properties_unites_id BIGINT,
    -- either Properties.id or units.id
    plot_no VARCHAR NOT NULL,
    sector_no VARCHAR NOT NULL,
    has_tenants BOOL DEFAULT FALSE,
    lat FLOAT,
    lng FLOAT,
    prebid_start_date TIMESTAMPTZ,
    start_date TIMESTAMPTZ,
    end_date TIMESTAMPTZ,
    min_bid_amount FLOAT,
    min_increment_amount FLOAT,
    winning_bid_amount FLOAT,
    auction_url VARCHAR,
    -- for online auction
    auction_type BIGINT,
    -- If it is open for International or For that particular country only
    -- 1 - local
    -- 2 - international
    description VARCHAR NOT NULL,
    description_ar VARCHAR,
    addresses_id BIGINT,
    -- [ref: > addresses.id]
    location_url VARCHAR,
    -- Google Map Link
    ownership_id BIGINT,
    -- Ownerships
    -- 1 - Freehold
    -- 2 - GCC
    -- 3 - Local
    -- 4 - Leasehold
    -- 5 - USUFRUCT
    -- 6 - Freezone
    -- 7 - Others
    auction_status BIGINT,
    -- AUCTION STATUS (CONSTANT)
    -- 1 - DRAFT
    -- 2 - LIVE
    -- 3 - PUBLISHED
    -- 4 - ENDED
    -- 5 - CANCELLED
    -- 6 - DELETED
    tags_id BIGINT[],
    -- [ref: > tags.id]
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    updated_at TIMESTAMPTZ,
    deleted_at TIMESTAMPTZ
);

ALTER TABLE projects ADD CONSTRAINT uc_projects_project_name_countries_id UNIQUE (project_name, countries_id);
ALTER TABLE projects ADD CONSTRAINT uc_projects_project_no_countries_id UNIQUE (project_no, countries_id);
ALTER TABLE projects ADD CONSTRAINT uc_projects_license_no_countries_id UNIQUE (license_no, countries_id);

CREATE TABLE "user_company_permissions" (
    "id" bigserial   NOT NULL,
    "user_id" bigint   NOT NULL,
    "company_id" bigint,
    "permissions_id" bigint[],
    "sub_sections_id" bigint[],
    CONSTRAINT "pk_user_company_permissions" PRIMARY KEY (
        "id"
     )
);
ALTER TABLE "user_company_permissions" ADD CONSTRAINT "fk_user_company_permissions_user_id" FOREIGN KEY("user_id")
REFERENCES "users" ("id");
ALTER TABLE "user_company_permissions" ADD CONSTRAINT "fk_user_company_permissions_company_id" FOREIGN KEY("company_id")
REFERENCES "companies" ("id");

CREATE TABLE "property" (
    "id" bigserial   NOT NULL,
    "company_id" bigint  NULL,
    "property_type_id" bigint   NOT NULL,
    "unit_type_id" bigint[]   NULL,
    "property_title" varchar  NOT NULL,
    "property_title_arabic" varchar  NULL,
    "is_verified" bool  DEFAULT false NOT NULL,
    -- "property_rank" bigint  DEFAULT 1 NOT NULL,
    "addresses_id" bigint   NOT NULL,
    "entity_type_id" bigint   NOT NULL,
    "entity_id" bigint   NOT NULL,
    "status" bigint  DEFAULT 1 NOT NULL,
    "is_show_owner_info" bool  DEFAULT true NOT NULL,
    "property_name" varchar   NOT NULL,
    "description" varchar   NOT NULL,
    "description_arabic" varchar  NULL,
    "owner_users_id" bigint   NULL,
    "user_id" bigint  NOT NULL,
    "updated_by" bigint  NOT NULL,
    "from_xml" bool  DEFAULT false NOT NULL,
    "facts" jsonb NOT NULL,
    "notes" varchar  NULL,
    "created_at" timestamptz  DEFAULT now() NOT NULL,
    "updated_at" timestamptz  DEFAULT now() NOT NULL,
    "notes_ar" varchar NULL,
    "is_public_note" boolean NOT NULL DEFAULT false,
    "is_project_property" boolean NOT NULL DEFAULT false,
    "exclusive" boolean NOT NULL DEFAULT false,
    "start_date" DATE NULL,
    "end_date" DATE NULL,
    CONSTRAINT "pk_property" PRIMARY KEY (
        "id"
     )
);

ALTER TABLE "property" ADD CONSTRAINT "fk_property_property_type_id" FOREIGN KEY("property_type_id")
REFERENCES "global_property_type" ("id");	

ALTER TABLE "property" ADD CONSTRAINT "fk_property_addresses_id" FOREIGN KEY("addresses_id")
REFERENCES "addresses" ("id");

ALTER TABLE "property" ADD CONSTRAINT "fk_property_user_id" FOREIGN KEY("user_id")
REFERENCES "users" ("id");

ALTER TABLE "property" ADD CONSTRAINT "fk_property_updated_by" FOREIGN KEY("updated_by")
REFERENCES "users" ("id");

ALTER TABLE "swap_requirement" ADD CONSTRAINT "fk_swap_requirement_addresses_id" FOREIGN KEY("addresses_id")
REFERENCES "addresses" ("id");

ALTER TABLE "swap_requirement" ADD CONSTRAINT "fk_swap_requirement_property_id" FOREIGN KEY("property_id")
REFERENCES "property" ("id");

ALTER TABLE "swap_requirement" ADD CONSTRAINT "fk_swap_requirement_property_type" FOREIGN KEY("property_type")
REFERENCES "global_property_type" ("id");

ALTER TABLE "swap_requirement" ADD CONSTRAINT "fk_swap_requirement_unit_types" FOREIGN KEY("unit_types")
REFERENCES "unit_type" ("id");

-- only linked from code new table
CREATE TABLE "entity_type" (
    "id" bigserial   NOT NULL,
    "name" varchar   NOT NULL,
    CONSTRAINT "pk_entity_type" PRIMARY KEY (
        "id"
     ),
    CONSTRAINT "uc_entity_type_name" UNIQUE (
        "name"
    )
);

CREATE TABLE "global_media" (
    "id" bigserial   NOT NULL,
    "file_urls" varchar[]   NOT NULL,
    "gallery_type" varchar   NOT NULL,
    "media_type" bigint   NOT NULL,
    -- only linked from code
    "entity_id" bigint   NOT NULL,
    "entity_type_id" bigint   NOT NULL,
    "created_at" timestamptz  DEFAULT now() NOT NULL,
    "updated_at" timestamptz  DEFAULT now() NOT NULL,
    "gallery_type_ar" varchar NULL,
    CONSTRAINT "pk_global_media" PRIMARY KEY (
        "id"
     )
);

ALTER TABLE "global_media" ADD CONSTRAINT "fk_global_media_entity_type_id" FOREIGN KEY("entity_type_id")
REFERENCES "entity_type" ("id");

CREATE TABLE "global_documents" (
    "id" bigserial   NOT NULL,
    "documents_category_id" bigint   NOT NULL,
    "documents_subcategory_id" bigint   NOT NULL,
    "file_url" varchar[]   NOT NULL,
    -- only linked from code
    "entity_id" bigint   NOT NULL,
    "entity_type_id" bigint   NOT NULL,
    "created_at" timestamptz  DEFAULT now() NOT NULL,
    "updated_at" timestamptz  DEFAULT now() NOT NULL,
    CONSTRAINT "pk_global_documents" PRIMARY KEY (
        "id"
     )
);

ALTER TABLE "global_documents" ADD CONSTRAINT "fk_global_documents_entity_type_id" FOREIGN KEY("entity_type_id")
REFERENCES "entity_type" ("id");

-- default data -- don't remove
INSERT INTO "entity_type"(name)
VALUES('Project'),('Phase'),('Property'),('Exhibitions'),('Unit'),('Company'),('Profile'),('Freelancer'),('User'),('Holiday'),('Service'),('Open House'),('Schedule View'),('Unit Versions'),('Property Versions');

--  new tables for units
CREATE TABLE "units" (
    "id" bigserial   NOT NULL,
    "unit_no" varchar   NOT NULL,
    -- companies_id bigint FK >- companies.id
    "unitno_is_public" bool  DEFAULT false NOT NULL,
    "notes" varchar   NOT NULL,
    "unit_title" varchar   NOT NULL,
    "description" varchar   NOT NULL,
    "description_arabic" varchar   NOT NULL,
    "unit_title_arabic" varchar   NOT NULL,
    "notes_arabic" varchar   NOT NULL,
    "notes_public" bool  DEFAULT false NOT NULL,
    "is_verified" bool  DEFAULT false NOT NULL,
    "entity_type_id" bigint  NULL,
    -- linked by code
    "entity_id" bigint  NULL,
    "created_at" timestamptz  DEFAULT now() NOT NULL,
    "updated_at" timestamptz  DEFAULT now() NOT NULL,
    "addresses_id" bigint   NOT NULL,
    -- countries_id bigint
    "unit_type_id" bigint   NOT NULL,
    "created_by" bigint   NOT NULL,
    "updated_by" bigint   NOT NULL,
    -- section varchar
    -- can be nullable
    "type_name_id" bigint    NULL,
    "owner_users_id" bigint   NULL,
    "from_xml" bool  DEFAULT false NOT NULL,
    "company_id" bigint  NULL,
    "status" bigint  DEFAULT 1 NOT NULL,
    -- new field for facts
    "facts" jsonb   NOT NULL,
    "is_project_unit" bool  DEFAULT false NOT NULL,
    "exclusive" boolean NOT NULL DEFAULT false,
    "start_date" DATE NULL,
    "end_date" DATE NULL,
    CONSTRAINT "pk_units" PRIMARY KEY (
        "id"
     )
);

-- add new record every time unit is added or updated
CREATE TABLE "unit_versions" (
    "id" bigserial   NOT NULL,
    "title" varchar   NOT NULL,
    "views_count" bigint  DEFAULT 0  NOT NULL,
    "title_arabic" varchar   NULL,
    "description" varchar   NOT NULL,
    "description_arabic" varchar   NULL,
    "unit_id" bigint   NOT NULL,
    "ref_no" varchar   NOT NULL,
    "status" bigint  DEFAULT 1 NOT NULL,
    "type" bigint   NOT NULL,
    -- need to add this for ranking
    "unit_rank" bigint   NOT NULL,
    "created_at" timestamptz  DEFAULT now() NOT NULL,
    "updated_at" timestamptz  DEFAULT now() NOT NULL,
    "created_by" bigint   NOT NULL,
    "updated_by" bigint   NOT NULL,
    -- new field for facts
    "facts" jsonb   NOT NULL,
    -- if agent is null then owner user id
    "listed_by" bigint   NOT NULL,
    "has_gallery" boolean DEFAULT false,
    "has_plans" boolean DEFAULT false,
    "is_main" BOOLEAN DEFAULT FALSE NOT NULL,
    "is_verified" BOOLEAN DEFAULT FALSE NOT NULL,
    "exclusive" BOOLEAN DEFAULT FALSE NOT NULL,
    "start_date" DATE NULL,
    "end_date" DATE NULL,
    "slug" varchar(255) NOT NULL,
    "is_hotdeal" boolean NOT NULL DEFAULT false,
    "refreshed_at"timestamptz NULL,
    "permit_date" DATE NULL,
    "notes" varchar NULL,
    "listing_type" varchar NULL,
    CONSTRAINT "pk_unit_versions" PRIMARY KEY (
        "id"
     ),
    CONSTRAINT "uc_unit_versions_ref_no" UNIQUE (
        "ref_no"
    )
);

-- new table
CREATE TABLE "unit_versions_agents" (
    "id" bigserial   NOT NULL,
    "agent_id" bigint   NOT NULL,
    "unit_version_id" bigint   NOT NULL,
    CONSTRAINT "pk_unit_versions_agents" PRIMARY KEY (
        "id"
     )
);

CREATE TABLE "unit_type" (
    "id" bigserial   NOT NULL,
    "type" varchar   NOT NULL,
    "code" varchar   NOT NULL,
    "facts" jsonb   NOT NULL,
    "listing_facts" bigint[] NOT NULL,
    -- unit_facts_id bigint[] FK >- unit_facts.id
    "usage" bigint   NOT NULL,
    "created_at" timestamptz  DEFAULT now() NOT NULL,
    "updated_at" timestamptz  DEFAULT now() NOT NULL,
    "status" bigint  DEFAULT 2 NOT NULL,
    "icon" varchar   NULL,
    "type_ar" varchar NULL,
    CONSTRAINT "pk_unit_type" PRIMARY KEY (
        "id"
     )
);

ALTER TABLE "units" ADD CONSTRAINT "fk_units_entity_type_id" FOREIGN KEY("entity_type_id")
REFERENCES "entity_type" ("id");

ALTER TABLE "units" ADD CONSTRAINT "fk_units_unit_type_id" FOREIGN KEY("unit_type_id")
REFERENCES "unit_type" ("id");

ALTER TABLE "units" ADD CONSTRAINT "fk_units_created_by" FOREIGN KEY("created_by")
REFERENCES "users" ("id");

ALTER TABLE "units" ADD CONSTRAINT "fk_units_updated_by" FOREIGN KEY("updated_by")
REFERENCES "users" ("id");

ALTER TABLE "unit_versions" ADD CONSTRAINT "fk_unit_versions_unit_id" FOREIGN KEY("unit_id")
REFERENCES "units" ("id");

ALTER TABLE "unit_versions" ADD CONSTRAINT "fk_unit_versions_created_by" FOREIGN KEY("created_by")
REFERENCES "users" ("id");

ALTER TABLE "unit_versions" ADD CONSTRAINT "fk_unit_versions_updated_by" FOREIGN KEY("updated_by")
REFERENCES "users" ("id");

ALTER TABLE "unit_versions" ADD CONSTRAINT "fk_unit_versions_agent_id" FOREIGN KEY("agent_id")
REFERENCES "users" ("id");

ALTER TABLE "unit_versions_agents" ADD CONSTRAINT "fk_unit_versions_agents_agent_id" FOREIGN KEY("agent_id")
REFERENCES "users" ("id");

ALTER TABLE "unit_versions_agents" ADD CONSTRAINT "fk_unit_versions_agents_unit_version_id" FOREIGN KEY("unit_version_id")
REFERENCES "unit_versions" ("id");

CREATE TABLE IF NOT EXISTS "plans" (
    "id" bigserial   NOT NULL,
    "entity_type_id" bigint   NOT NULL,
    "entity_id" bigint   NOT NULL,
    "title" varchar   NOT NULL,
    "file_urls" varchar[]   NOT NULL,
    "created_at" timestamptz  DEFAULT now() NOT NULL,
    "updated_at" timestamptz  DEFAULT now() NOT NULL,
    "uploaded_by" bigint   NOT NULL,
    "updated_by" bigint   NOT NULL,
    "title_ar" varchar   NULL,
    CONSTRAINT "pk_plans" PRIMARY KEY (
        "id"
     )
);

ALTER TABLE "plans" ADD CONSTRAINT "fk_plans_entity_type_id" FOREIGN KEY("entity_type_id")
REFERENCES "entity_type" ("id");
 
ALTER TABLE "plans" ADD CONSTRAINT "fk_plans_uploaded_by" FOREIGN KEY("uploaded_by")
REFERENCES "users" ("id");
 
ALTER TABLE "plans" ADD CONSTRAINT "fk_plans_updated_by" FOREIGN KEY("updated_by")
REFERENCES "users" ("id");

CREATE TABLE "categories" (
    "id" bigserial   NOT NULL,
    "category" varchar   NOT NULL,
    -- status bigint
    "created_at" timestamptz  DEFAULT now() NOT NULL,
    "updated_at" timestamptz  DEFAULT now() NOT NULL,
    "updated_by" bigint   NOT NULL,
    "type" bigint NOT NULL,
    "category_ar" varchar NULL,
    CONSTRAINT "pk_categories" PRIMARY KEY (
        "id"
     )
);

-- new table
CREATE TABLE "facilities_amenities" (
    "id" bigserial   NOT NULL,
    "icon_url" varchar   NOT NULL,
    "title" varchar   NOT NULL,
    "type" bigint   NOT NULL,
    -- Types:
    -- 1- Facility
    -- 2- Amenity
    "created_at" timestamptz  DEFAULT now() NOT NULL,
    "updated_at" timestamptz  DEFAULT now() NOT NULL,
    "categories" bigint   NOT NULL,
    "updated_by" bigint   NOT NULL,
    "title_ar" varchar NULL,
    "status" bigint default 2 NOT NULL ,
    CONSTRAINT "pk_facilities_amenities" PRIMARY KEY (
        "id"
     )
);

-- new table
CREATE TABLE "facilities_amenities_entity" (
    "id" bigserial   NOT NULL,
    "entity_type_id" bigint   NOT NULL,
    "entity_id" bigint   NOT NULL,
    "facility_amenity_id" bigint   NOT NULL,
    CONSTRAINT "pk_facilities_amenities_entity" PRIMARY KEY (
        "id"
     )
);

ALTER TABLE "categories" ADD CONSTRAINT "fk_categories_updated_by" FOREIGN KEY("updated_by")
REFERENCES "users" ("id");

ALTER TABLE "facilities_amenities" ADD CONSTRAINT "fk_facilities_amenities_categories" FOREIGN KEY("categories")
REFERENCES "categories" ("id");

ALTER TABLE "facilities_amenities" ADD CONSTRAINT "fk_facilities_amenities_updated_by" FOREIGN KEY("updated_by")
REFERENCES "users" ("id");

ALTER TABLE "facilities_amenities_entity" ADD CONSTRAINT "fk_facilities_amenities_entity_entity_type_id" FOREIGN KEY("entity_type_id")
REFERENCES "entity_type" ("id");

ALTER TABLE "facilities_amenities_entity" ADD CONSTRAINT "fk_facilities_amenities_entity_facility_amenity_id" FOREIGN KEY("facility_amenity_id")
REFERENCES "facilities_amenities" ("id");

COMMENT ON COLUMN facilities_amenities.type IS '1=>Facility & 2=>Amenity';

CREATE TABLE "global_property_type" (
    "id" bigserial   NOT NULL,
    "type" varchar   NOT NULL,
    "code" varchar   NOT NULL,
    "property_type_facts" jsonB NOT NULL,
    "listing_facts" bigint[] NOT NULL,
    "usage" bigint   NOT NULL,
    "created_at" timestamptz  DEFAULT now() NOT NULL,
    "updated_at" timestamptz  DEFAULT now() NOT NULL,
    "status" bigint  DEFAULT 2 NOT NULL,
    "icon" varchar   NULL,
    "is_project" bool DEFAULT false NOT NULL,
    "type_ar" varchar NULL,
    CONSTRAINT "pk_global_property_type" PRIMARY KEY (
        "id"
     )
);

CREATE TABLE "property_versions" (
    "id" bigserial   NOT NULL,
    "title" varchar   NOT NULL,
    "views_count" bigint  DEFAULT 0  NOT NULL,
    "title_arabic" varchar   NULL,
    "description" varchar   NOT NULL,
    "description_arabic" varchar   NULL,
    "property_rank" bigint  DEFAULT 1 NOT NULL,
    "property_id" bigint   NOT NULL,
    "facts" jsonb   NOT NULL,
    "created_at" timestamptz  DEFAULT now() NOT NULL,
    "updated_at" timestamptz  DEFAULT now() NOT NULL,
    "updated_by" bigint   NOT NULL,
    "status" bigint  DEFAULT 1 NOT NULL,
    "agent_id" bigint   NOT NULL,
    -- nullable
    "ref_no" varchar   NOT NULL,
    "category" bigint  DEFAULT 1 NOT NULL,
    "has_gallery" boolean DEFAULT false,
    "has_plans" boolean DEFAULT false,
    "is_main" BOOLEAN DEFAULT FALSE NOT NULL,
    "is_verified" BOOLEAN DEFAULT FALSE NOT NULL,
    "exclusive" BOOLEAN DEFAULT FALSE NOT NULL,
    "start_date" DATE NULL,
    "end_date" DATE NULL,
    "slug" varchar(255) NOT NULL,
    "is_hotdeal" boolean NOT NULL DEFAULT false,
    "refreshed_at"timestamptz NULL,
    "permit_date" DATE NULL,
    "notes" varchar NULL,
    "listing_type" varchar NULL,
    CONSTRAINT "pk_property_versions" PRIMARY KEY (
        "id"
     ),
    CONSTRAINT "uc_property_versions_ref_no" UNIQUE (
        "ref_no"
    )
);

CREATE TABLE "property_agents" (
    "id" bigserial   NOT NULL,
    "property_id" bigint   NOT NULL,
    "agent_id" bigint   NOT NULL, 
    "note" VARCHAR   NOT NULL,
    "assignment_date" timestamptz  DEFAULT now() NOT NULL,
    "created_at" timestamptz  DEFAULT now() NOT NULL,
    "updated_at" timestamptz  DEFAULT now() NOT NULL,
    CONSTRAINT "pk_property_agents" PRIMARY KEY (
        "id"
     )
);

CREATE TABLE "unit_type_variation" (
    "id" bigserial   NOT NULL,
    "description" varchar   NOT NULL,
    "min_area" float8   NOT NULL,
    "max_area" float8   NOT NULL,
    "min_price" float8   NOT NULL,
    "max_price" float8   NOT NULL,
    "parking" bigint  DEFAULT 0 NOT NULL,
    "balcony" bigint  DEFAULT 0 NOT NULL,
    "bedrooms" varchar   NULL,
    "bathroom" varchar   NULL,
    "property_id" bigint   NOT NULL,
    "unit_type_id" bigint NOT NULL,
    -- unit_facts jsonB
    "title" varchar   NOT NULL,
    "image_url" varchar[]   NOT NULL,
    "description_ar" varchar   NULL,
    "status" bigint  DEFAULT 1 NOT NULL,
    "ref_no" varchar   NOT NULL,
    "created_at" timestamptz  DEFAULT now() NOT NULL,
    "updated_at" timestamptz  DEFAULT now() NOT NULL,
    "title_ar" varchar NULL,
    CONSTRAINT "pk_unit_type_variation" PRIMARY KEY (
        "id"
     )
);


ALTER TABLE "property_versions" ADD CONSTRAINT "fk_property_versions_property_id" FOREIGN KEY("property_id")
REFERENCES "property" ("id");

ALTER TABLE "property_versions" ADD CONSTRAINT "fk_property_versions_agent_id" FOREIGN KEY("agent_id")
REFERENCES "users" ("id");

ALTER TABLE "property_agents" ADD CONSTRAINT "fk_property_agents_property_id" FOREIGN KEY("property_id")
REFERENCES "property" ("id");

ALTER TABLE "property_agents" ADD CONSTRAINT "fk_property_agents_agent_id" FOREIGN KEY("agent_id")
REFERENCES "users" ("id");

ALTER TABLE "unit_type_variation" ADD CONSTRAINT "fk_unit_type_variation_property_id" FOREIGN KEY("property_id")
REFERENCES "property" ("id");

ALTER TABLE "unit_type_variation" ADD CONSTRAINT "fk_unit_type_variation_unit_type_id" FOREIGN KEY("unit_type_id")
REFERENCES "unit_type" ("id");

COMMENT ON COLUMN unit_versions.type IS '1=>Sale, 2=>Rent, 3=>Swap & 4=>Booking';
COMMENT ON COLUMN property_versions.category IS '1=>Sale, 2=>Rent & 3=>Swap';


CREATE TABLE "license" (
    "id" bigserial   NOT NULL,
    "license_file_url" varchar   NULL,
    "license_no" varchar   NOT NULL,
    "license_issue_date" timestamptz   NULL,
    "license_registration_date" timestamptz   NULL,
    "license_expiry_date" timestamptz   NULL,
    "license_type_id" bigint   NOT NULL,
    -- license_state_fields_id bigint FK >- state_license_fields.id
    "state_id" bigint   NOT NULL,
    -- new field
    "entity_type_id" bigint   NOT NULL,
    "entity_id" bigint   NOT NULL,
    -- to store original filename, extension etc
    "metadata" jsonb   NULL,
    CONSTRAINT "pk_license" PRIMARY KEY (
        "id"
    ),
    CONSTRAINT "uc_license_license_no_entity_type_id" UNIQUE (
        "license_no","entity_type_id"
    )
);

CREATE TABLE "service_areas" (
    "id" bigserial   NOT NULL,
    "company_users_id" bigint   NOT NULL,
    -- address -> sub community
    "service_areas_id" bigint   NOT NULL,
    "entity_type_id" bigint   NOT NULL,
    "entity_id" bigint   NOT NULL,
    CONSTRAINT "pk_service_areas" PRIMARY KEY (
        "id"
     )
);

-- new table
CREATE TABLE "license_type" (
    "id" bigserial   NOT NULL,
    "name" varchar   NOT NULL,
    CONSTRAINT "pk_license_type" PRIMARY KEY (
        "id"
     ),
    CONSTRAINT "uc_license_type_name" UNIQUE (
        "name"
    )
);

-- default data -- don't remove
INSERT INTO license_type(
    name
)VALUES('Commercial License'),('Rera Number'),('ORN License'),('Extra License'),('BRN License'),('NOC License');

-- new table
CREATE TABLE "state_license_fields" (
    "id" bigserial   NOT NULL,
    "field_name" varchar   NOT NULL,
    -- trakhees_permit_no only for dubai
    -- license_dcci_no   only for dubai
    -- register_no  only for dubai
    "field_value" varchar   NOT NULL,
    "license_id" bigint   NOT NULL,
    CONSTRAINT "pk_state_license_fields" PRIMARY KEY (
        "id"
     ),
    CONSTRAINT "uc_state_license_fields_field_value" UNIQUE (
        "field_value"
    )
);

ALTER TABLE "license" ADD CONSTRAINT "fk_license_license_type_id" FOREIGN KEY("license_type_id")
REFERENCES "license_type" ("id");

ALTER TABLE "license" ADD CONSTRAINT "fk_license_state_id" FOREIGN KEY("state_id")
REFERENCES "states" ("id");

ALTER TABLE "license" ADD CONSTRAINT "fk_license_entity_type_id" FOREIGN KEY("entity_type_id")
REFERENCES "entity_type" ("id");

ALTER TABLE "state_license_fields" ADD CONSTRAINT "fk_state_license_fields_license_id" FOREIGN KEY("license_id")
REFERENCES "license" ("id");


CREATE TABLE "company_category" (
    "id" bigserial   NOT NULL,
    "category_name" varchar   NOT NULL,
    "created_by" bigint   NOT NULL,
    "created_at" timestamptz  DEFAULT now() NOT NULL,
    "updated_at" timestamptz  DEFAULT now() NOT NULL,
    -- fk - users.id
    "updated_by" bigint   NULL,
    "status" bigint DEFAULT 2 NOT NULL,
    "company_type" bigint NOT NULL,
    "category_name_ar" varchar NULL,
    CONSTRAINT "pk_company_category" PRIMARY KEY (
        "id"
     ),
    CONSTRAINT "uc_company_category_category_name_company_type" UNIQUE (
        "category_name",
        "company_type"
    )
);

ALTER TABLE "company_category" ADD CONSTRAINT "fk_company_category_created_by" FOREIGN KEY("created_by")
REFERENCES "users" ("id");

ALTER TABLE "service_areas" ADD CONSTRAINT "fk_service_areas_company_users_id" FOREIGN KEY("company_users_id")
REFERENCES "company_users" ("id");

ALTER TABLE "service_areas" ADD CONSTRAINT "fk_service_areas_entity_type_id" FOREIGN KEY("entity_type_id")
REFERENCES "entity_type" ("id");

ALTER TABLE "service_areas" ADD CONSTRAINT "fk_service_areas_service_areas_id" FOREIGN KEY("service_areas_id")
REFERENCES "sub_communities" ("id");

ALTER TABLE "company_activities" ADD CONSTRAINT "fk_company_activities_company_category_id" FOREIGN KEY("company_category_id")
REFERENCES "company_category" ("id");

ALTER TABLE "company_activities" ADD CONSTRAINT "fk_company_activities_created_by" FOREIGN KEY("created_by")
REFERENCES "users" ("id");

CREATE TABLE "social_media_profile" (
    "id" bigserial   NOT NULL,
    "social_media_name" varchar  NOT NULL,
    "social_media_url" varchar   NOT NULL,
    "entity_type_id" bigint   NOT NULL,
    "entity_id" bigint   NOT NULL,
    CONSTRAINT "pk_social_media_profile" PRIMARY KEY (
        "id"
     )
);

ALTER TABLE "social_media_profile" ADD CONSTRAINT "fk_social_media_profile_entity_type_id" FOREIGN KEY("entity_type_id")
REFERENCES "entity_type" ("id");

CREATE TABLE "real_estate_agents" (
    "id" bigserial   NOT NULL,
    "entity_type_id" bigint   NOT NULL,
    -- linked by code
    "entity_id" bigint   NOT NULL,
    "agent_id" bigint   NOT NULL,
    "note" varchar   NOT NULL,
    "assignment_date" timestamptz  DEFAULT now() NOT NULL,
    "created_at" timestamptz  DEFAULT now() NOT NULL,
    "updated_at" timestamptz  DEFAULT now() NOT NULL,
    CONSTRAINT "pk_real_estate_agents" PRIMARY KEY (
        "id"
     )
);

ALTER TABLE "real_estate_agents" ADD CONSTRAINT "fk_real_estate_agents_entity_type_id" FOREIGN KEY("entity_type_id")
REFERENCES "entity_type" ("id");

ALTER TABLE "real_estate_agents" ADD CONSTRAINT "fk_real_estate_agents_agent_id" FOREIGN KEY("agent_id")
REFERENCES "company_users" ("id");

CREATE TABLE "user_review" (
    "id" bigserial   NOT NULL,
    "ref_no" varchar   NOT NULL,
    "user_id" bigint   NOT NULL,
    "knowledge" int   NOT NULL,
    "expertise" int   NOT NULL,
    "responsiveness" int   NOT NULL,
    "negotiation" int   NOT NULL,
    "review_description" varchar   NOT NULL,
    "proof_images" varchar[]   NOT NULL,
    "reviewed_by" bigint   NOT NULL,
    "reviewed_at" timestamptz  DEFAULT now() NOT NULL,
    CONSTRAINT "pk_user_review" PRIMARY KEY (
        "id"
     )
);

ALTER TABLE "user_review" ADD CONSTRAINT "fk_user_review_user_id" FOREIGN KEY("user_id")
REFERENCES "users" ("id");

ALTER TABLE "user_review" ADD CONSTRAINT "fk_user_review_reviewed_by" FOREIGN KEY("reviewed_by")
REFERENCES "users" ("id");

COMMENT ON COLUMN timeslots.entity_type_id IS 'only 12=>Open House or 13=> Schedule View';

CREATE TABLE "payment_plans" (
    "id" bigserial   NOT NULL,
    "reference_no" varchar   NOT NULL,
    "payment_plan_title" varchar   NOT NULL,
    "payment_plan_title_ar" varchar  NULL,
    "no_of_installments" bigint   NOT NULL,
    "is_enabled" bool DEFAULT TRUE NOT NULL,
    CONSTRAINT "pk_payment_plans" PRIMARY KEY (
        "id"
     )
);

CREATE TABLE "plan_installments" (
    "id" bigserial   NOT NULL,
    "payment_plans" bigint   NOT NULL,
    "percentage" varchar   NOT NULL,
    "date" timestamptz   NULL,
    "milestone" varchar   NOT NULL,
    "milestone_ar" varchar  NULL,
    CONSTRAINT "pk_plan_installments" PRIMARY KEY (
        "id"
     )
);

CREATE TABLE "payment_plans_packages" (
    "id" bigserial   NOT NULL,
    "no_of_plans" bigint   NOT NULL,
    "entity_type_id" bigint   NOT NULL,
    "entity_id" bigint   NOT NULL,
    -- FK - payment_plans.id
    "payment_plans_id" bigint[]   NOT NULL,
    "created_at" timestamptz  DEFAULT now() NOT NULL,
    "updated_at" timestamptz  DEFAULT now() NOT NULL,
    CONSTRAINT "pk_payment_plans_packages" PRIMARY KEY (
        "id"
     )
);

ALTER TABLE "plan_installments" ADD CONSTRAINT "fk_plan_installments_payment_plans" FOREIGN KEY("payment_plans")
REFERENCES "payment_plans" ("id");

ALTER TABLE "payment_plans_packages" ADD CONSTRAINT "fk_payment_plans_packages_entity_type_id" FOREIGN KEY("entity_type_id")
REFERENCES "entity_type" ("id");


CREATE TABLE "real_estate_history" (
    "id" bigserial   NOT NULL,
    "category" bigint   NOT NULL,
    "entity_type_id" bigint   NOT NULL,
    "entity_id" bigint   NOT NULL,
    "price" float   NOT NULL,
    "payment_type" bigint   NULL,
    -- for sale & rent
    "effectivity_date" timestamptz   NOT NULL,
    "contract_end" timestamptz   NULL,
    CONSTRAINT "pk_real_estate_history" PRIMARY KEY (
        "id"
     )
);

ALTER TABLE "real_estate_history" ADD CONSTRAINT "fk_real_estate_history_entity_type_id" FOREIGN KEY("entity_type_id")
REFERENCES "entity_type" ("id");

CREATE TABLE "department" (
    "id" bigserial   NOT NULL,
    "department" varchar(255)   NOT NULL,
    "department_ar" varchar NULL,
    "status" bigint  DEFAULT 1 NOT NULL,
    -- FK - companies.id
    "company_id" bigint   NULL,
    "created_at" timestamptz  DEFAULT now() NOT NULL,
    "updated_at" timestamptz  DEFAULT now() NOT NULL,
    CONSTRAINT "pk_department" PRIMARY KEY (
        "id"
     )
);


CREATE TABLE "roles" (
    "id" bigserial   NOT NULL,
    "role" varchar(255)   NOT NULL,
    "created_at" timestamptz  DEFAULT now() NOT NULL,
    "updated_at" timestamptz  DEFAULT now() NOT NULL,
    "department_id" bigint  NULL,
    "role_ar" varchar  NULL,
    CONSTRAINT "pk_roles" PRIMARY KEY (
        "id"
     )
);

ALTER TABLE "roles" ADD CONSTRAINT "fk_roles_department_id" FOREIGN KEY("department_id")
REFERENCES "department" ("id");

ALTER TABLE "draft_contracts" ADD CONSTRAINT "fk_draft_contracts_created_by" FOREIGN KEY("created_by")
REFERENCES "users" ("id");

DROP MATERIALIZED VIEW IF EXISTS hierarchical_location_view;

CREATE MATERIALIZED VIEW hierarchical_location_view AS

WITH RECURSIVE location_hierarchy AS (
    -- Country level
    SELECT 
        co.id AS location_id,
        co.id AS country_id,
        0::bigint AS state_id,
        0::bigint AS city_id,
        0::bigint AS community_id,
        0::bigint AS sub_community_id,
        0::bigint AS property_map_id,
        co.country AS last_attribute,
        co.country AS location_string,
        co.country AS location_without,
        co.country_ar AS last_attribute_ar,
        co.country_ar AS location_string_ar,
        co.country_ar AS location_without_ar,
        1 AS level,
        setweight(to_tsvector('simple', coalesce(co.country,'')), 'A') AS search_vector,
        setweight(to_tsvector('simple', coalesce(co.country_ar,'')), 'A') AS search_vector_ar
    FROM countries co

    UNION ALL

    -- State level
    SELECT 
        s.id,
        co.id,
        s.id,
        0::bigint,
        0::bigint,
        0::bigint,
        0::bigint AS property_map_id,
        s.state,
        s.state || ', ' || co.country,
        co.country,
        s.state_ar,
        s.state_ar || ', ' || co.country_ar,
        co.country_ar,
        2,
        setweight(to_tsvector('simple', coalesce(co.country,'')), 'A') ||
        setweight(to_tsvector('simple', coalesce(s.state,'')), 'B'),
        setweight(to_tsvector('simple', coalesce(co.country_ar,'')), 'A') ||
        setweight(to_tsvector('simple', coalesce(s.state_ar,'')), 'B')
    FROM states s
    JOIN countries co ON s.countries_id = co.id

    UNION ALL

    -- City level
    SELECT 
        c.id,
        co.id,
        s.id,
        c.id,
        0::bigint,
        0::bigint,
        0::bigint AS property_map_id,
        c.city,
        c.city || ', ' || s.state,
        s.state,
        c.city_ar,
        c.city_ar || ', ' || s.state_ar,
        s.state_ar,
        3,
        setweight(to_tsvector('simple', coalesce(co.country,'')), 'A') ||
        setweight(to_tsvector('simple', coalesce(s.state,'')), 'B') ||
        setweight(to_tsvector('simple', coalesce(c.city,'')), 'C'),
        setweight(to_tsvector('simple', coalesce(co.country_ar,'')), 'A') ||
        setweight(to_tsvector('simple', coalesce(s.state_ar,'')), 'B') ||
        setweight(to_tsvector('simple', coalesce(c.city_ar,'')), 'C')
    FROM cities c
    JOIN states s ON c.states_id = s.id
    JOIN countries co ON s.countries_id = co.id

    UNION ALL

    -- Community level
    SELECT 
        cm.id,
        co.id,
        s.id,
        c.id,
        cm.id,
        0::bigint,
        0::bigint AS property_map_id,
        cm.community,
        cm.community || ', ' || c.city || ', ' || s.state,
        c.city || ', ' || s.state,
        cm.community_ar,
        cm.community_ar || ', ' || c.city_ar || ', ' || s.state_ar,
        c.city_ar || ', ' || s.state_ar,
        4,
        setweight(to_tsvector('simple', coalesce(co.country,'')), 'A') ||
        setweight(to_tsvector('simple', coalesce(s.state,'')), 'B') ||
        setweight(to_tsvector('simple', coalesce(c.city,'')), 'C') ||
        setweight(to_tsvector('simple', coalesce(cm.community,'')), 'D'),
        setweight(to_tsvector('simple', coalesce(co.country_ar,'')), 'A') ||
        setweight(to_tsvector('simple', coalesce(s.state_ar,'')), 'B') ||
        setweight(to_tsvector('simple', coalesce(c.city_ar,'')), 'C') ||
        setweight(to_tsvector('simple', coalesce(cm.community_ar,'')), 'D')
    FROM communities cm
    JOIN cities c ON cm.cities_id = c.id
    JOIN states s ON c.states_id = s.id
    JOIN countries co ON s.countries_id = co.id

    UNION ALL

    -- Sub-community level
    SELECT 
        sc.id,
        co.id,
        s.id,
        c.id,
        cm.id,
        sc.id,
        0::bigint AS property_map_id,
        sc.sub_community,
        sc.sub_community || ', ' || cm.community || ', ' || c.city || ', ' || s.state,
        cm.community || ', ' || c.city || ', ' || s.state,
        sc.sub_community_ar,
        sc.sub_community_ar || ', ' || cm.community_ar || ', ' || c.city_ar || ', ' || s.state_ar,
        cm.community_ar || ', ' || c.city_ar || ', ' || s.state_ar,
        5,
        setweight(to_tsvector('simple', coalesce(co.country,'')), 'A') ||
        setweight(to_tsvector('simple', coalesce(s.state,'')), 'B') ||
        setweight(to_tsvector('simple', coalesce(c.city,'')), 'C') ||
        setweight(to_tsvector('simple', coalesce(cm.community,'')), 'D') ||
        setweight(to_tsvector('simple', coalesce(sc.sub_community,'')), 'D'),
        setweight(to_tsvector('simple', coalesce(co.country_ar,'')), 'A') ||
        setweight(to_tsvector('simple', coalesce(s.state_ar,'')), 'B') ||
        setweight(to_tsvector('simple', coalesce(c.city_ar,'')), 'C') ||
        setweight(to_tsvector('simple', coalesce(cm.community_ar,'')), 'D') ||
        setweight(to_tsvector('simple', coalesce(sc.sub_community_ar,'')), 'D')
    FROM sub_communities sc
    JOIN communities cm ON sc.communities_id = cm.id
    JOIN cities c ON cm.cities_id = c.id
    JOIN states s ON c.states_id = s.id
    JOIN countries co ON s.countries_id = co.id

    UNION ALL

    -- properties-map-location level
    SELECT 
        pm.id,
        co.id,
        s.id,
        c.id,
        cm.id,
        sc.id,
        pm.id,
        pm.property,
        pm.property || ', ' || sc.sub_community || ', ' || cm.community || ', ' || c.city || ', ' || s.state,
        sc.sub_community || ', ' || cm.community || ', ' || c.city || ', ' || s.state,
        pm.property_ar,
        pm.property_ar || ', ' || sc.sub_community_ar || ', ' || cm.community_ar || ', ' || c.city_ar || ', ' || s.state_ar,
        sc.sub_community_ar || ', ' || cm.community_ar || ', ' || c.city_ar || ', ' || s.state_ar,
        6,
        setweight(to_tsvector('simple', coalesce(co.country,'')), 'A') ||
        setweight(to_tsvector('simple', coalesce(s.state,'')), 'B') ||
        setweight(to_tsvector('simple', coalesce(c.city,'')), 'C') ||
        setweight(to_tsvector('simple', coalesce(cm.community,'')), 'D') ||
        setweight(to_tsvector('simple', coalesce(sc.sub_community,'')), 'D') ||
        setweight(to_tsvector('simple', coalesce(pm.property,'')), 'D'),
        setweight(to_tsvector('simple', coalesce(co.country_ar,'')), 'A') ||
        setweight(to_tsvector('simple', coalesce(s.state_ar,'')), 'B') ||
        setweight(to_tsvector('simple', coalesce(c.city_ar,'')), 'C') ||
        setweight(to_tsvector('simple', coalesce(cm.community_ar,'')), 'D') ||
        setweight(to_tsvector('simple', coalesce(sc.sub_community_ar,'')), 'D') ||
        setweight(to_tsvector('simple', coalesce(pm.property_ar,'')), 'D')
    FROM properties_map_location pm
    JOIN sub_communities sc ON pm.sub_communities_id = sc.id
    JOIN communities cm ON sc.communities_id = cm.id
    JOIN cities c ON cm.cities_id = c.id
    JOIN states s ON c.states_id = s.id
    JOIN countries co ON s.countries_id = co.id
)
SELECT 
ROW_NUMBER() OVER (ORDER BY level, country_id, state_id, city_id, community_id, sub_community_id, property_map_id) AS id,
    location_id,
    country_id,
    state_id,
    city_id,
    community_id,
    sub_community_id,
    property_map_id,
    last_attribute,
    location_string,
    location_without,
    last_attribute_ar,
    location_string_ar,
    location_without_ar,
    level,
    search_vector,
    search_vector_ar
FROM location_hierarchy;

-- Create indexes
CREATE UNIQUE INDEX ON hierarchical_location_view (id);
CREATE INDEX hierarchical_location_view_location_id_idx ON hierarchical_location_view (location_id);
CREATE INDEX hierarchical_location_view_country_idx ON hierarchical_location_view (country_id);
CREATE INDEX hierarchical_location_view_state_idx ON hierarchical_location_view (state_id);
CREATE INDEX hierarchical_location_view_city_idx ON hierarchical_location_view (city_id);
CREATE INDEX hierarchical_location_view_community_idx ON hierarchical_location_view (community_id);
CREATE INDEX hierarchical_location_view_sub_community_idx ON hierarchical_location_view (sub_community_id);
CREATE INDEX hierarchical_location_view_property_map_idx ON hierarchical_location_view (property_map_id);
CREATE INDEX hierarchical_location_view_location_string_idx ON hierarchical_location_view USING gin (location_string gin_trgm_ops);
CREATE INDEX hierarchical_location_view_level_idx ON hierarchical_location_view (level);
CREATE INDEX hierarchical_location_view_search_idx ON hierarchical_location_view USING gin(search_vector);
-- new index for new fields
CREATE INDEX hierarchical_location_view_last_attribute_idx ON hierarchical_location_view USING gin (last_attribute gin_trgm_ops);
CREATE INDEX hierarchical_location_view_location_without_idx ON hierarchical_location_view USING gin (location_without gin_trgm_ops);

CREATE INDEX hierarchical_location_view_search_ar_idx ON hierarchical_location_view USING gin(search_vector_ar);


ALTER TABLE publish_listing ADD CONSTRAINT fk_entity_type FOREIGN KEY (entity_type_id)
REFERENCES entity_type(id);

CREATE TABLE "profile_languages" (
    "id" bigserial   NOT NULL,
    "profiles_id" bigint   NOT NULL,
    "all_languages_id" bigint   NOT NULL,
    CONSTRAINT "pk_profile_languages" PRIMARY KEY (
        "id"
     )
);

CREATE TABLE "profile_nationalities" (
    "id" bigserial   NOT NULL,
    "profiles_id" bigint   NOT NULL,
    "country_id" bigint   NOT NULL,
    CONSTRAINT "pk_profile_nationalities" PRIMARY KEY (
        "id"
     )
);


ALTER TABLE "profile_languages" ADD CONSTRAINT "fk_profile_languages_profiles_id" FOREIGN KEY("profiles_id")
REFERENCES "profiles" ("id");

ALTER TABLE "profile_languages" ADD CONSTRAINT "fk_profile_languages_all_languages_id" FOREIGN KEY("all_languages_id")
REFERENCES "all_languages" ("id");

ALTER TABLE "profile_nationalities" ADD CONSTRAINT "fk_profile_nationalities_profiles_id" FOREIGN KEY("profiles_id")
REFERENCES "profiles" ("id");

ALTER TABLE "profile_nationalities" ADD CONSTRAINT "fk_profile_nationalities_country_id" FOREIGN KEY("country_id")
REFERENCES "countries" ("id");

CREATE TABLE "company_verification" (
    "id" bigserial   NOT NULL,
    "entity_type_id" bigint   NOT NULL,
    "entity_id" bigint   NOT NULL,
    "verification_type" bigint   NOT NULL,
    -- registration_date timestamptz
    -- 1-Approve 2-Reject
    "verification" int   NOT NULL,
    "response_date" timestamptz   NOT NULL,
    "updated_by" bigint   NOT NULL,
    "notes" varchar   NOT NULL,
    "created_at" timestamptz DEFAULT now() NOT NULL,
    -- "draft_contract" varchar NULL,
    CONSTRAINT "pk_company_verification" PRIMARY KEY (
        "id"
     )
);

ALTER TABLE "company_verification" ADD CONSTRAINT "fk_company_verification_entity_type_id" FOREIGN KEY("entity_type_id")
REFERENCES "entity_type" ("id");

ALTER TABLE "company_verification" ADD CONSTRAINT "fk_company_verification_updated_by" FOREIGN KEY("updated_by")
REFERENCES "users" ("id");

ALTER TABLE "company_verification" ADD CONSTRAINT "fk_company_verification_uploaded_by" FOREIGN KEY("uploaded_by")
REFERENCES "users" ("id");

CREATE TABLE "bank_listing" (
    "id" bigserial   NOT NULL,
    "name" varchar   NOT NULL,
    -- address_id bigint FK >- addresses.id
    "bank_logo_url" varchar   NOT NULL,
    "bank_url" varchar   NOT NULL,
    -- branch_name varchar
    "fixed_interest_rate" float   NOT NULL,
    "bank_process_fee" float   NOT NULL,
    "mail" varchar   NOT NULL,
    "created_by" bigint   NOT NULL,
    "created_at" timestamptz   NOT NULL,
    "updated_at" timestamptz   NOT NULL,
    "status" bigint DEFAULT 1 NOT NULL,
    "country_id" bigint NOT NULL,
    CONSTRAINT "pk_bank_listing" PRIMARY KEY (
        "id"
     )
);
 
CREATE TABLE "bank_branches" (
    "id" bigserial   NOT NULL,
    "bank_id" bigint   NOT NULL,
    "branch_name" varchar   NOT NULL,
    "phone" varchar   NOT NULL,
    "is_main_branch" bool   NOT NULL,
    "address_id" bigint   NOT NULL,
    "status" bigint DEFAULT 1 NOT NULL,
    CONSTRAINT "pk_bank_branches" PRIMARY KEY (
        "id"
     )
);
 
 
CREATE TABLE "mortagage" (
    "id" bigserial   NOT NULL,
    "entity_type_id" bigint   NOT NULL,
    "entity_id" bigint   NOT NULL,
    "type" bigint   NOT NULL,
    -- fixed
    -- variable
    "employement_type" bigint   NOT NULL,
    -- salaried uae national
    -- self employed uae national
    -- salaried uae resident
    -- self employed uae resident
    -- non resident
    "age" bigint   NOT NULL,
    "monthly_income" float   NOT NULL,
    "interest_rate" float   NOT NULL,
    "loan_duration" float   NOT NULL,
    "down_payment" float   NOT NULL,
    "created_by" bigint   NULL,
    "created_at" timestamptz   NOT NULL,
    "updated_at" timestamptz   NOT NULL,
    CONSTRAINT "pk_mortagage" PRIMARY KEY (
        "id"
     )
);
 
 
ALTER TABLE "bank_listing" ADD CONSTRAINT "fk_bank_listing_created_by" FOREIGN KEY("created_by")
REFERENCES "users" ("id");
 
 
ALTER TABLE "bank_branches" ADD CONSTRAINT "fk_bank_branches_bank_id" FOREIGN KEY("bank_id")
REFERENCES "bank_listing" ("id");
 
ALTER TABLE "bank_branches" ADD CONSTRAINT "fk_bank_branches_address_id" FOREIGN KEY("address_id")
REFERENCES "addresses" ("id");
 
 
ALTER TABLE "mortagage" ADD CONSTRAINT "fk_mortagage_entity_type_id" FOREIGN KEY("entity_type_id")
REFERENCES "entity_type" ("id");

CREATE TABLE sharing (
    id BIGSERIAL PRIMARY KEY,
    sharing_type INT NOT NULL,
    entity_type_id BIGINT REFERENCES entity_type(id),
    entity_id BIGINT NOT NULL,
    shared_to BIGINT NOT NULL,
    is_enabled BOOLEAN DEFAULT TRUE, 
    country_id bigint NULL,
    created_at TIMESTAMPTZ DEFAULT NOW(),
    created_by BIGINT REFERENCES users(id),
    CONSTRAINT valid_sharing_type CHECK (sharing_type IN (1, 2))  -- 1: internal, 2: external
);

-- Documents table
CREATE TABLE shared_documents (
    id BIGSERIAL PRIMARY KEY,
    sharing_id BIGINT REFERENCES sharing(id),
    category_id BIGINT REFERENCES documents_category(id),
    subcategory_id BIGINT REFERENCES documents_subcategory(id),
    file_url VARCHAR NOT NULL,
    status INT DEFAULT 1,
    is_allowed BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW(),
    UNIQUE(sharing_id, file_url)
);

-- Share requests table
CREATE TABLE share_requests (
    id BIGSERIAL PRIMARY KEY,
    document_id BIGINT REFERENCES shared_documents(id),
    request_status INT NOT NULL DEFAULT 1,
    requester_id BIGINT REFERENCES users(id),
    owner_id BIGINT REFERENCES users(id),
    created_by BIGINT REFERENCES users(id),
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW()
);


CREATE INDEX idx_sharing_entity ON sharing(entity_type_id, entity_id);
CREATE INDEX idx_sharing_shared_to ON sharing(shared_to);
CREATE INDEX idx_shared_documents_sharing ON shared_documents(sharing_id);
CREATE INDEX idx_shared_documents_category ON shared_documents(category_id, subcategory_id);
CREATE INDEX idx_shared_documents_status ON shared_documents(status);
CREATE INDEX idx_share_requests_document ON share_requests(document_id);
CREATE INDEX idx_share_requests_status ON share_requests(request_status);
CREATE INDEX idx_share_requests_requester ON share_requests(requester_id);


CREATE TYPE sharing_type AS ENUM ('internal', 'external');

CREATE TABLE IF NOT EXISTS "entity_review" (
    "id" bigserial NOT NULL,
    "entity_type_id" bigint NOT NULL,
    "entity_id" bigint NOT NULL,
    "description" varchar NOT NULL,
    "title" varchar NOT NULL,
    "reviewer" bigint NOT NULL,
    "review_date" timestamptz DEFAULT now() NOT NULL,
    "image_url" VARCHAR[] NULL,
    "overall_avg" float NOT NULL DEFAULT 0.0, 
    CONSTRAINT "pk_entity_review" PRIMARY KEY ("id")
);

--Create review_terms table if it doesn't exist
CREATE TABLE IF NOT EXISTS "review_terms" (
    "id" bigserial NOT NULL,
    "entity_type_id" bigint NOT NULL,
    "review_term" varchar NOT NULL,
    "review_term_ar" varchar NULL,
    "status" bigint NOT NULL DEFAULT 2,
    "created_at" timestamptz NOT NULL DEFAULT now(),
    "updated_at" timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT "pk_review_terms" PRIMARY KEY ("id")
);

-- Create reviews_table if it doesn't exist
CREATE TABLE IF NOT EXISTS "reviews_table" (
    "id" bigserial NOT NULL,
    "entity_review_id" bigint NOT NULL,
    "review_term_id" bigint NOT NULL,
    "review_value" int NOT NULL,
    CONSTRAINT "pk_reviews_table" PRIMARY KEY ("id")
);
 

CREATE INDEX IF NOT EXISTS idx_entity_review_entity ON entity_review(entity_type_id, entity_id);
CREATE INDEX IF NOT EXISTS idx_entity_review_reviewer ON entity_review(reviewer);
CREATE INDEX IF NOT EXISTS idx_review_terms_entity_type ON review_terms(entity_type_id);
CREATE INDEX IF NOT EXISTS idx_reviews_table_entity_review ON reviews_table(entity_review_id);
CREATE INDEX IF NOT EXISTS idx_reviews_table_review_term ON reviews_table(review_term_id);

 
COMMENT ON TABLE entity_review IS 'Stores entity reviews with their basic information';
COMMENT ON TABLE review_terms IS 'Stores available review terms for different entity types';
COMMENT ON TABLE reviews_table IS 'Stores the actual review values for each review term';

CREATE TABLE "swap_requirement" (
    "id" bigserial   NOT NULL,
    -- addresses_id bigint FK >- addresses.id
    -- property_id bigint FK >- property.id
    "entity_type" bigint   NOT NULL,
    "entity_id" bigint   NOT NULL,
    "category" bigint   NOT NULL,
    -- if the category isn't unit this field required
    "property_type" bigint   NULL,
    -- if the category is unit this field required
    "unit_types" bigint   NULL,
    "no_of_bathrooms" bigint   NULL,
    "no_of_bedrooms" bigint   NULL,
    "min_plot_area" float   NULL,
    "max_plot_area" float   NULL,
    "completion_status" int   NULL,
    "min_no_of_units" bigint   NULL,
    "max_no_of_units" bigint   NULL,
    "min_no_of_floors" bigint   NULL,
    "max_no_of_floors" bigint   NULL,
    "views" bigint[]   NULL,
    "min_no_of_parkings" bigint   NULL,
    "max_no_of_parkings" bigint   NULL,
    "min_built_up_area" bigint   NULL,
    "max_built_up_area" bigint   NULL,
    "min_price" bigint   NULL,
    "max_price" bigint   NULL,
    "ownership" bigint   NOT NULL,
    "furnished" bigint   NULL,
    "mortgage" bool   NOT NULL,
    "notes" varchar   NULL,
    "notes_arabic" varchar   NULL,
    "is_notes_public" bool   NOT NULL,
    CONSTRAINT "pk_swap_requirement" PRIMARY KEY (
        "id"
     )
);
 
CREATE TABLE "swap_requirment_address" (
    "id" bigserial   NOT NULL,
    "swap_requirment_id" bigint   NOT NULL,
    "addresses_id" bigint   NOT NULL,
    CONSTRAINT "pk_swap_requirment_address" PRIMARY KEY (
        "id"
     )
);
 
 
ALTER TABLE "swap_requirement" ADD CONSTRAINT "fk_swap_requirement_entity_type" FOREIGN KEY("entity_type")
REFERENCES "entity_type" ("id");
 
ALTER TABLE "swap_requirment_address" ADD CONSTRAINT "fk_swap_requirment_address_swap_requirment_id" FOREIGN KEY("swap_requirment_id")
REFERENCES "swap_requirement" ("id");

CREATE TABLE "platform_contacts" (
    "id" bigserial   NOT NULL,
    "name" varchar(255) NOT NULL,
    "email" varchar(255) NOT NULL,
    "message" varchar(255) NOT NULL,
    "platform" bigserial  NOT NULL,
    "created_at" timestamptz  DEFAULT now() NOT NULL,
    "preferred_email" bool NOT NULL DEFAULT false,
    "preferred_phone" bool NOT NULL DEFAULT false,
    "purpose" varchar NOT NULL,
    "phone_number" varchar NULL,
    "country_code" varchar NULL,
     CONSTRAINT "pk_platform_contacts" PRIMARY KEY (
        "id"
     )
);

CREATE TABLE "listing_request" (
    "id" bigserial   NOT NULL,
    "entity_type" bigint   NOT NULL,
    "category" bigint   NOT NULL,
    -- 1- Sale
    -- 2- Rent
    -- 3- Swap
    "property_type" bigint   NULL,
    "unit_type" bigint   NULL,
    "name" varchar  NULL,
    "addresses_id" bigint   NOT NULL,
    "phone_number" varchar   NOT NULL,
    "title" varchar   NOT NULL,
    "description" varchar  NULL,
    "images" varchar[]  NULL,
    "facts" jsonb NOT NULL,
    "platform" bigint   NOT NULL,
    "usage"  bigint   NOT NULL,
    CONSTRAINT "pk_listing_request" PRIMARY KEY (
        "id"
     )
);

ALTER TABLE "listing_request" ADD CONSTRAINT "fk_listing_request_entity_type" FOREIGN KEY("entity_type")
REFERENCES "entity_type" ("id");

ALTER TABLE "listing_request" ADD CONSTRAINT "fk_listing_request_addresses_id" FOREIGN KEY("addresses_id")
REFERENCES "addresses" ("id");


CREATE TABLE "properties_map_location" (
    "id" bigserial   NOT NULL,
    "property" varchar   NOT NULL,
    "sub_communities_id" bigint   NOT NULL,
    "lat" float   NOT NULL,
    "lng" float   NOT NULL,
    "created_at" timestamptz  DEFAULT now() NOT NULL,
    "updated_at" timestamptz   NULL,
    "status" bigint NOT NULL,
    "deleted_at" timestamptz NULL,
    "updated_by" bigint NOT NULL,
    "property_ar" varchar NULL,
    CONSTRAINT "pk_properties_map_location" PRIMARY KEY (
        "id"
     )
);

ALTER TABLE "properties_map_location" ADD CONSTRAINT "fk_properties_map_location_sub_communities_id" FOREIGN KEY("sub_communities_id")
REFERENCES "sub_communities" ("id");


CREATE TABLE "toggles_check" (
    "id" bigserial   NOT NULL,
    "entity_type" bigint   NOT NULL,
    "entity_id" bigint   NOT NULL,
    "status_type" int   NOT NULL,
    -- 1- Verify
    -- 2- Exclusive
    -- 3- Leased
    "start_date" timestamptz   NOT NULL,
    "end_date" timestamptz   NULL,
    "company_id" bigint   NULL,
    "doc" VARCHAR[]   NOT NULL,
    "created_at" timestamptz  DEFAULT now() NOT NULL,
    "updated_at" timestamptz  DEFAULT now() NOT NULL,
    CONSTRAINT "pk_toggles_check" PRIMARY KEY (
        "id"
     )
);

ALTER TABLE "toggles_check" ADD CONSTRAINT "fk_toggles_check_entity_type" FOREIGN KEY("entity_type")
REFERENCES "entity_type" ("id");

COMMENT ON COLUMN license.metadata IS 'to store the filename,extension etc.';

-- it has to be unique so they will not conflict with each other
ALTER SEQUENCE section_permission_id_seq RESTART WITH 1;
ALTER SEQUENCE permissions_id_seq RESTART WITH 300;
ALTER SEQUENCE sub_section_id_seq RESTART WITH 1300;

-- materialized view for property quality score
DROP MATERIALIZED VIEW IF EXISTS property_quality_score;
CREATE MATERIALIZED VIEW property_quality_score AS
SELECT p.id AS property_id, pv.id AS property_version_id,
    LEAST(length(pv.title::text)::numeric / 60.0 * 100::numeric, 100::numeric) AS title_quality,
    LEAST(length(pv.description::text)::numeric / 2000.0 * 100::numeric, 100::numeric) AS description_quality,
    LEAST(COALESCE(count(gm.id), 0::bigint)::numeric / 30.0 * 100::numeric, 100::numeric) AS media_quality,
    LEAST((
        CASE
            WHEN a.countries_id IS NOT NULL THEN 1
            ELSE 0
        END +
        CASE
            WHEN a.cities_id IS NOT NULL THEN 1
            ELSE 0
        END +
        CASE
            WHEN a.communities_id IS NOT NULL THEN 1
            ELSE 0
        END +
        CASE
            WHEN a.sub_communities_id IS NOT NULL THEN 1
            ELSE 0
        END)::numeric / 4.0 * 100::numeric, 100::numeric) AS address_quality,
    (LEAST(length(pv.title::text)::numeric / 60.0 * 100::numeric, 100::numeric) + LEAST(length(pv.description::text)::numeric / 2000.0 * 100::numeric, 100::numeric) + LEAST(COALESCE(count(gm.id), 0::bigint)::numeric / 30.0 * 100::numeric, 100::numeric) + LEAST((
        CASE
            WHEN a.countries_id IS NOT NULL THEN 1
            ELSE 0
        END +
        CASE
            WHEN a.cities_id IS NOT NULL THEN 1
            ELSE 0
        END +
        CASE
            WHEN a.communities_id IS NOT NULL THEN 1
            ELSE 0
        END +
        CASE
            WHEN a.sub_communities_id IS NOT NULL THEN 1
            ELSE 0
        END)::numeric / 4.0 * 100::numeric, 100::numeric)) / 4::numeric AS quality_score,
        
        length(pv.title::text)::numeric AS title_count,
        length(pv.description::text)::numeric AS description_count,
        COALESCE(count(gm.id), 0::bigint)::numeric AS media_count,
        (
        CASE
            WHEN a.countries_id IS NOT NULL THEN 1
            ELSE 0
        END +
        CASE
            WHEN a.cities_id IS NOT NULL THEN 1
            ELSE 0
        END +
        CASE
            WHEN a.communities_id IS NOT NULL THEN 1
            ELSE 0
        END +
        CASE
            WHEN a.sub_communities_id IS NOT NULL THEN 1
            ELSE 0
        END)::numeric as location_count

   FROM property p
   LEFT JOIN property_versions pv ON pv.property_id = p.id
     LEFT JOIN addresses a ON p.addresses_id = a.id
     LEFT JOIN global_media gm ON (
     CASE WHEN pv.has_gallery = true THEN gm.entity_type_id = 15 AND gm.entity_id = pv.id 
     ELSE gm.entity_type_id = 3 AND gm.entity_id = p.id END
     )
  GROUP BY p.id,pv.id, pv.title, pv.description, a.countries_id, a.cities_id, a.communities_id, a.sub_communities_id;

-- Function to refresh the materialized view
CREATE OR REPLACE FUNCTION refresh_property_quality_score()
RETURNS void AS $$
BEGIN
    REFRESH MATERIALIZED VIEW property_quality_score;
END;
$$ LANGUAGE plpgsql;


-- materialized view for unit quality score
DROP MATERIALIZED VIEW IF EXISTS unit_quality_score;
CREATE MATERIALIZED VIEW unit_quality_score AS
SELECT u.id AS unit_id, uv.id AS unit_version_id,
    LEAST(length(uv.title::text)::numeric / 60.0 * 100::numeric, 100::numeric) AS title_quality,
    LEAST(length(uv.description::text)::numeric / 2000.0 * 100::numeric, 100::numeric) AS description_quality,
    LEAST(COALESCE(count(gm.id), 0::bigint)::numeric / 30.0 * 100::numeric, 100::numeric) AS media_quality,
    LEAST((
        CASE
            WHEN a.countries_id IS NOT NULL THEN 1
            ELSE 0
        END +
        CASE
            WHEN a.cities_id IS NOT NULL THEN 1
            ELSE 0
        END +
        CASE
            WHEN a.communities_id IS NOT NULL THEN 1
            ELSE 0
        END +
        CASE
            WHEN a.sub_communities_id IS NOT NULL THEN 1
            ELSE 0
        END)::numeric / 4.0 * 100::numeric, 100::numeric) AS address_quality,
    (LEAST(length(uv.title::text)::numeric / 60.0 * 100::numeric, 100::numeric) + 
     LEAST(length(uv.description::text)::numeric / 2000.0 * 100::numeric, 100::numeric) + 
     LEAST(COALESCE(count(gm.id), 0::bigint)::numeric / 30.0 * 100::numeric, 100::numeric) + 
     LEAST((
        CASE
            WHEN a.countries_id IS NOT NULL THEN 1
            ELSE 0
        END +
        CASE
            WHEN a.cities_id IS NOT NULL THEN 1
            ELSE 0
        END +
        CASE
            WHEN a.communities_id IS NOT NULL THEN 1
            ELSE 0
        END +
        CASE
            WHEN a.sub_communities_id IS NOT NULL THEN 1
            ELSE 0
        END)::numeric / 4.0 * 100::numeric, 100::numeric)) / 4::numeric AS quality_score,
        
        length(uv.title::text)::numeric AS title_count,
        length(uv.description::text)::numeric AS description_count,
        COALESCE(count(gm.id), 0::bigint)::numeric AS media_count,
        (
        CASE
            WHEN a.countries_id IS NOT NULL THEN 1
            ELSE 0
        END +
        CASE
            WHEN a.cities_id IS NOT NULL THEN 1
            ELSE 0
        END +
        CASE
            WHEN a.communities_id IS NOT NULL THEN 1
            ELSE 0
        END +
        CASE
            WHEN a.sub_communities_id IS NOT NULL THEN 1
            ELSE 0
        END)::numeric AS location_count
   FROM units u
   LEFT JOIN unit_versions uv ON uv.unit_id = u.id
   LEFT JOIN addresses a ON u.addresses_id = a.id
   LEFT JOIN global_media gm ON (
   CASE WHEN uv.has_gallery = true THEN gm.entity_type_id = 14 AND gm.entity_id = uv.id 
   ELSE gm.entity_type_id = 5 AND gm.entity_id = u.id END
   )
  GROUP BY u.id, uv.id, uv.title, uv.description, a.countries_id, a.cities_id, a.communities_id, a.sub_communities_id;

-- Function to refresh the materialized view
CREATE OR REPLACE FUNCTION refresh_unit_quality_score()
RETURNS void AS $$
BEGIN
    REFRESH MATERIALIZED VIEW unit_quality_score;
END;
$$ LANGUAGE plpgsql;


CREATE OR REPLACE FUNCTION update_full_address() 
RETURNS TRIGGER AS $$
DECLARE
    -- Country values
    v_country TEXT := COALESCE((SELECT country FROM countries WHERE id = NEW.countries_id), '');
    v_country_ar TEXT := COALESCE((SELECT country_ar FROM countries WHERE id = NEW.countries_id), '');

    -- English values
    v_state TEXT := COALESCE((SELECT state FROM states WHERE id = NEW.states_id), '');
    v_city TEXT := COALESCE((SELECT city FROM cities WHERE id = NEW.cities_id), '');
    v_community TEXT := COALESCE((SELECT community FROM communities WHERE id = NEW.communities_id), '');
    v_sub_community TEXT := COALESCE((SELECT sub_community FROM sub_communities WHERE id = NEW.sub_communities_id), '');
    v_property TEXT := COALESCE((SELECT property FROM properties_map_location WHERE id = NEW.property_map_location_id), '');

    -- Arabic values with fallback to English
    v_state_ar TEXT := COALESCE(NULLIF((SELECT state_ar FROM states WHERE id = NEW.states_id), ''), v_state);
    v_city_ar TEXT := COALESCE(NULLIF((SELECT city_ar FROM cities WHERE id = NEW.cities_id), ''), v_city);
    v_community_ar TEXT := COALESCE(NULLIF((SELECT community_ar FROM communities WHERE id = NEW.communities_id), ''), v_community);
    v_sub_community_ar TEXT := COALESCE(NULLIF((SELECT sub_community_ar FROM sub_communities WHERE id = NEW.sub_communities_id), ''), v_sub_community);
    v_property_ar TEXT := COALESCE(NULLIF((SELECT property_ar FROM properties_map_location WHERE id = NEW.property_map_location_id), ''), v_property);
BEGIN
    -- Check if all location IDs are NULL (except country)
    IF NEW.states_id IS NULL AND
       NEW.cities_id IS NULL AND
       NEW.communities_id IS NULL AND
       NEW.sub_communities_id IS NULL AND
       NEW.property_map_location_id IS NULL THEN

        -- Use only the country name
        NEW.full_address := v_country;
        NEW.full_address_ar := COALESCE(NULLIF(v_country_ar, ''), v_country);

    ELSE
        -- Build full English address
        NEW.full_address := '';
        IF v_state <> '' THEN
            NEW.full_address := NEW.full_address || v_state;
        END IF;
        IF v_city <> '' THEN
            NEW.full_address := NEW.full_address || ', ' || v_city;
        END IF;
        IF v_community <> '' THEN
            NEW.full_address := NEW.full_address || ', ' || v_community;
        END IF;
        IF v_sub_community <> '' THEN
            NEW.full_address := NEW.full_address || ', ' || v_sub_community;
        END IF;
        IF v_property <> '' THEN
            NEW.full_address := NEW.full_address || ', ' || v_property;
        END IF;
        NEW.full_address := trim(both ', ' FROM NEW.full_address);

        -- Build full Arabic address with fallback
        NEW.full_address_ar := '';
        IF v_state_ar <> '' THEN
            NEW.full_address_ar := NEW.full_address_ar || v_state_ar;
        END IF;
        IF v_city_ar <> '' THEN
            NEW.full_address_ar := NEW.full_address_ar || ', ' || v_city_ar;
        END IF;
        IF v_community_ar <> '' THEN
            NEW.full_address_ar := NEW.full_address_ar || ', ' || v_community_ar;
        END IF;
        IF v_sub_community_ar <> '' THEN
            NEW.full_address_ar := NEW.full_address_ar || ', ' || v_sub_community_ar;
        END IF;
        IF v_property_ar <> '' THEN
            NEW.full_address_ar := NEW.full_address_ar || ', ' || v_property_ar;
        END IF;
        NEW.full_address_ar := trim(both ', ' FROM NEW.full_address_ar);
    END IF;

    RETURN NEW;
END;
$$ LANGUAGE plpgsql;


DROP TRIGGER IF EXISTS trigger_update_full_address ON addresses CASCADE;

CREATE TRIGGER trigger_update_full_address
BEFORE INSERT OR UPDATE ON addresses
FOR EACH ROW
EXECUTE FUNCTION update_full_address();


CREATE TABLE "service_promotions" (
    "id" bigserial   NOT NULL,
    "service" bigint   NOT NULL,
    "status" bigint DEFAULT 1 NOT NULL,
    "promotion_name" varchar   NOT NULL,
    "promotion_details" varchar   NOT NULL,
    "price" float   NOT NULL,
    "tags_id" bigint   NOT NULL,
    "start_date" timestamptz   NOT NULL,
    "end_date" timestamptz   NOT NULL,
    "created_by" bigint   NOT NULL,
    "created_at" timestamptz  DEFAULT now() NOT NULL,
    "updated_at" timestamptz  DEFAULT now() NOT NULL,
    "promotion_name_ar" varchar NULL,
    "promotion_details_ar" varchar NULL,
    CONSTRAINT "pk_service_promotions" PRIMARY KEY (
        "id"
     )
);


ALTER TABLE "service_promotions" ADD CONSTRAINT "fk_service_promotions_service" FOREIGN KEY("service")
REFERENCES "services" ("id");

ALTER TABLE "service_promotions" ADD CONSTRAINT "fk_service_promotions_tags_id" FOREIGN KEY("tags_id")
REFERENCES "tags" ("id");

ALTER TABLE "service_promotions" ADD CONSTRAINT "fk_service_promotions_created_by" FOREIGN KEY("created_by")
REFERENCES "users" ("id");


CREATE TABLE "property_type_unit_type" (
    "id" bigserial   NOT NULL,
    "unit_type_id" bigint   NOT NULL,
    "property_type_id" bigint   NOT NULL,
    CONSTRAINT "pk_property_type_unit_type" PRIMARY KEY (
        "id"
     ),
     CONSTRAINT "uc_property_type_unit_type_unit_type_id_property_type_id" UNIQUE(
        "unit_type_id","property_type_id"
     )
);

ALTER TABLE "property_type_unit_type" ADD CONSTRAINT "fk_property_type_unit_type_unit_type_id" FOREIGN KEY("unit_type_id")
REFERENCES "unit_type" ("id");

ALTER TABLE "property_type_unit_type" ADD CONSTRAINT "fk_property_type_unit_type_property_type_id" FOREIGN KEY("property_type_id")
REFERENCES "global_property_type" ("id");



CREATE TABLE "aqary_guide" (
    "id" bigserial   NOT NULL,
    "guide_type" varchar   NOT NULL,
    "guide_content" varchar   NOT NULL,
    "guide_content_ar" varchar   NULL,
    "created_by" bigint   NOT NULL,
    "created_at" timestamptz   NOT NULL,
    "updated_at" timestamptz   NOT NULL,
    "status" bigint NOT NULL,
    "slug" varchar NOT NULL,
    CONSTRAINT "pk_aqary_guide" PRIMARY KEY (
        "id"
     )
);

ALTER TABLE "aqary_guide" ADD CONSTRAINT "fk_aqary_guide_created_by" FOREIGN KEY("created_by")
REFERENCES "users" ("id");


CREATE TABLE "sharing_entities" (
    "id" bigserial   NOT NULL,
    "sharing_id" bigint   NOT NULL,
    "entity_type" bigint   NOT NULL,
    -- version id of unit & property
    "entity_id" bigint   NOT NULL,
    -- if unit is a property unit
    "property_id" bigint   NULL,
    "phase_id" bigint NULL,
    "status" bigint DEFAULT 1 NOT NULL,
    "created_at" timestamptz  DEFAULT now() NOT NULL,
    "updated_at" timestamptz   NULL,
    -- fk - users.id
    "updated_by" bigint   NULL,
    "exclusive_start_date" DATE NULL,
    "exclusive_expire_date" DATE NULL,
    "is_exclusive" BOOLEAN DEFAULT false NOT NULL,
    CONSTRAINT "pk_sharing_entities" PRIMARY KEY (
        "id"
     )
);


ALTER TABLE "sharing_entities" ADD CONSTRAINT "fk_sharing_entities_sharing_id" FOREIGN KEY("sharing_id")
REFERENCES "sharing" ("id");

ALTER TABLE "sharing_entities" ADD CONSTRAINT "fk_sharing_entities_entity_type" FOREIGN KEY("entity_type")
REFERENCES "entity_type" ("id");



CREATE TABLE "luxury_brands" (
    "id" bigserial   NOT NULL,
    "brand_name" varchar   NOT NULL,
    "description" varchar  NULL,
    "logo_url" varchar   NOT NULL,
    "status" bigint NOT NULL,
    "created_at" timestamptz  DEFAULT now() NOT NULL,
    "updated_at" timestamptz  DEFAULT now() NOT NULL,
    CONSTRAINT "pk_luxury_brands" PRIMARY KEY (
        "id"
    ),
    CONSTRAINT "uq_brand_name" UNIQUE ("brand_name") 
);

---------------------------------------- REQUEST VERIFICATION EXPERIMENTAL ----------------------------------------


CREATE TABLE "requests_type" (
    "id" bigserial   NOT NULL,
    "type" varchar   NOT NULL,
    "status" boolean   NOT NULL,
    "created_at" timestamptz  DEFAULT now() NOT NULL,
    "updated_at" timestamptz   NULL,
    CONSTRAINT "pk_requests_type" PRIMARY KEY (
        "id"
     )
);

CREATE TABLE "requests_verification" (
    "id" bigserial   NOT NULL,
    "request_type" bigint   NOT NULL,
    "entity_type" bigint   NOT NULL,
    "entity_id" bigint   NOT NULL,
    "requested_by" bigint   NOT NULL,
    "status" bigint   NOT NULL,
    "created_at" timestamptz  DEFAULT now() NOT NULL,
    "updated_at" timestamptz   NULL,
    "ref_no" VARCHAR NOT NULL,
    CONSTRAINT "pk_requests_verification" PRIMARY KEY (
        "id"
     )
);

CREATE TABLE "request_data" (
    "id" bigserial   NOT NULL,
    "request_id" bigint   NOT NULL,
    "field_name" varchar   NOT NULL,
    "field_value" varchar   NOT NULL,
    "field_type" VARCHAR DEFAULT NULL,
    "created_at" timestamptz  DEFAULT now() NOT NULL,
    CONSTRAINT "pk_request_data" PRIMARY KEY (
        "id"
     )
);

CREATE TABLE "workflows" (
    "id" bigserial   NOT NULL,
    "request_type" bigint   NOT NULL,
    "step" bigint   NOT NULL,
    "department" bigint   NOT NULL,
    "created_at" timestamptz  DEFAULT now() NOT NULL,
    "user_ids" bigint[] NOT NULL,
    CONSTRAINT "pk_workflows" PRIMARY KEY (
        "id"
     )
);

CREATE TABLE "approvals" (
    "id" bigserial   NOT NULL,
    "request_id" bigint   NOT NULL,
    "workflow_step" bigint   NOT NULL,
    "department" bigint   NOT NULL,
    "approved_by" bigint  NULL,
    "status" bigint   NOT NULL,
    "remarks" varchar   NOT NULL,
    "files" jsonb NULL,
    "required_fields" bigint[] DEFAULT NULL,
    "updated_at" timestamptz   NULL,
    "user_ids" bigint[] NOT NULL,
    CONSTRAINT "pk_approvals" PRIMARY KEY (
        "id"
     )
);

ALTER TABLE "requests_verification" ADD CONSTRAINT "fk_requests_verification_request_type" FOREIGN KEY("request_type")
REFERENCES "requests_type" ("id");

ALTER TABLE "requests_verification" ADD CONSTRAINT "fk_requests_verification_entity_type" FOREIGN KEY("entity_type")
REFERENCES "entity_type" ("id");

ALTER TABLE "requests_verification" ADD CONSTRAINT "fk_requests_verification_requested_by" FOREIGN KEY("requested_by")
REFERENCES "users" ("id");

ALTER TABLE "request_data" ADD CONSTRAINT "fk_request_data_request_id" FOREIGN KEY("request_id")
REFERENCES "requests_verification" ("id");

ALTER TABLE "workflows" ADD CONSTRAINT "fk_workflows_request_type" FOREIGN KEY("request_type")
REFERENCES "requests_type" ("id");

ALTER TABLE "workflows" ADD CONSTRAINT "fk_workflows_department" FOREIGN KEY("department")
REFERENCES "department" ("id");

ALTER TABLE "approvals" ADD CONSTRAINT "fk_approvals_request_id" FOREIGN KEY("request_id")
REFERENCES "requests_verification" ("id");

ALTER TABLE "approvals" ADD CONSTRAINT "fk_approvals_workflow_step" FOREIGN KEY("workflow_step")
REFERENCES "workflows" ("id");

ALTER TABLE "approvals" ADD CONSTRAINT "fk_approvals_department" FOREIGN KEY("department")
REFERENCES "department" ("id");

ALTER TABLE "approvals" ADD CONSTRAINT "fk_approvals_approved_by" FOREIGN KEY("approved_by")
REFERENCES "users" ("id");

ALTER TABLE "bank_listing"
ADD CONSTRAINT "fk_bank_listing_country_id" FOREIGN KEY("country_id")
REFERENCES "countries" ("id");

--------------- Func Generate Unique Refno START---------------------------
CREATE OR REPLACE FUNCTION generate_unique_ref_no()
RETURNS TRIGGER AS $$
DECLARE
    new_ref_no VARCHAR(12);  -- To store the generated reference number with the prefix
BEGIN
    -- Prefix for the reference number
    -- You can change 'REF-' to any other string if needed
    LOOP
        -- Generate a random 6-digit number
        new_ref_no := 'REQ-' || LPAD(FLOOR(RANDOM() * 1000000)::TEXT, 6, '0');

        -- Check if the generated ref_no already exists
        IF NOT EXISTS (SELECT 1 FROM requests_verification WHERE ref_no = new_ref_no) THEN
            -- If unique, assign it to the new row
            NEW.ref_no := new_ref_no;
            RETURN NEW;
        END IF;
    END LOOP;
END;
$$ LANGUAGE plpgsql;


CREATE TRIGGER before_request_insert_trigger
BEFORE INSERT ON requests_verification
FOR EACH ROW
EXECUTE FUNCTION generate_unique_ref_no();
--------------- Func Generate Unique Refno END ---------------------------

--------------- Indexing for Project listing -----------------------
CREATE INDEX idx_phases_projects_id ON phases (projects_id);
CREATE INDEX idx_property_entity ON property (entity_id, entity_type_id);
CREATE INDEX idx_property_property_type_id ON property (property_type_id);
CREATE INDEX idx_property_versions_property_id ON property_versions (property_id);
--------------- Indexing for Project listing -----------------------


CREATE OR REPLACE FUNCTION refresh_autocomplete_view()
RETURNS void AS $$
BEGIN
    REFRESH MATERIALIZED VIEW autocomplete_view;
END;
$$ LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION refresh_hierarchical_location_view()
RETURNS void AS $$
BEGIN
    REFRESH MATERIALIZED VIEW hierarchical_location_view;
END;
$$ LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION refresh_permissions_mv()
RETURNS void AS $$
BEGIN
    REFRESH MATERIALIZED VIEW permissions_mv;
END;
$$ LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION refresh_section_permission_mv()
RETURNS void AS $$
BEGIN
    REFRESH MATERIALIZED VIEW section_permission_mv;
END;
$$ LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION refresh_sub_section_mv()
RETURNS void AS $$
BEGIN
    REFRESH MATERIALIZED VIEW sub_section_mv;
END;
$$ LANGUAGE plpgsql;

ALTER TABLE facilities_amenities_entity
ADD CONSTRAINT unique_facility_amenity_per_entity UNIQUE (entity_type_id, entity_id, facility_amenity_id);


CREATE OR REPLACE FUNCTION generate_property_slug()
RETURNS TRIGGER AS
$$
BEGIN
    -- Generating the slug based on the logic provided
    NEW.slug := LOWER(
        REPLACE(
            CONCAT(
                REPLACE(COALESCE((SELECT pt."type" FROM property p
                                 JOIN global_property_type pt ON pt.id = p.property_type_id
                                 WHERE p.id = NEW.property_id), ''), ' ', '-'), 
                CASE WHEN (SELECT pt."type" FROM property p
                           JOIN global_property_type pt ON pt.id = p.property_type_id
                           WHERE p.id = NEW.property_id) IS NOT NULL 
                     AND NEW.category IS NOT NULL THEN '-for-' ELSE '' END,
                CASE 
                    WHEN NEW.category = 1 THEN 'sale' 
                    ELSE 'rent' 
                END,
                CASE WHEN (SELECT st."state" FROM addresses ad
                           JOIN states st ON st.id = ad.states_id
                           WHERE ad.id = (SELECT addresses_id FROM property WHERE id = NEW.property_id)) IS NOT NULL THEN '-' ELSE '' END,
                CASE WHEN (SELECT st."state" FROM addresses ad
                           JOIN states st ON st.id = ad.states_id
                           WHERE ad.id = (SELECT addresses_id FROM property WHERE id = NEW.property_id)) IS NOT NULL
                     THEN REPLACE(COALESCE((SELECT st."state" FROM addresses ad
                                            JOIN states st ON st.id = ad.states_id
                                            WHERE ad.id = (SELECT addresses_id FROM property WHERE id = NEW.property_id)), ''), ' ', '-') ELSE '' END,
                CASE WHEN (SELECT co.community FROM addresses ad
                           JOIN communities co ON co.id = ad.communities_id
                           WHERE ad.id = (SELECT addresses_id FROM property WHERE id = NEW.property_id)) IS NOT NULL THEN '-' ELSE '' END,
                CASE WHEN (SELECT co.community FROM addresses ad
                           JOIN communities co ON co.id = ad.communities_id
                           WHERE ad.id = (SELECT addresses_id FROM property WHERE id = NEW.property_id)) IS NOT NULL
                     THEN REPLACE(COALESCE((SELECT co.community FROM addresses ad
                                            JOIN communities co ON co.id = ad.communities_id
                                            WHERE ad.id = (SELECT addresses_id FROM property WHERE id = NEW.property_id)), ''), ' ', '-') ELSE '' END,
                CASE WHEN (SELECT sb.sub_community FROM addresses ad
                           JOIN sub_communities sb ON sb.id = ad.sub_communities_id
                           WHERE ad.id = (SELECT addresses_id FROM property WHERE id = NEW.property_id)) IS NOT NULL THEN '-' ELSE '' END,
                CASE WHEN (SELECT sb.sub_community FROM addresses ad
                           JOIN sub_communities sb ON sb.id = ad.sub_communities_id
                           WHERE ad.id = (SELECT addresses_id FROM property WHERE id = NEW.property_id)) IS NOT NULL
                     THEN REPLACE(COALESCE((SELECT sb.sub_community FROM addresses ad
                                            JOIN sub_communities sb ON sb.id = ad.sub_communities_id
                                            WHERE ad.id = (SELECT addresses_id FROM property WHERE id = NEW.property_id)), ''), ' ', '-') ELSE '' END,
                CASE WHEN (SELECT pml.property FROM addresses ad
                           JOIN properties_map_location pml ON pml.id = ad.property_map_location_id
                           WHERE ad.id = (SELECT addresses_id FROM property WHERE id = NEW.property_id)) IS NOT NULL THEN '-' ELSE '' END,
                CASE WHEN (SELECT pml.property FROM addresses ad
                           JOIN properties_map_location pml ON pml.id = ad.property_map_location_id
                           WHERE ad.id = (SELECT addresses_id FROM property WHERE id = NEW.property_id)) IS NOT NULL
                     THEN REPLACE(COALESCE((SELECT pml.property FROM addresses ad
                                            JOIN properties_map_location pml ON pml.id = ad.property_map_location_id
                                            WHERE ad.id = (SELECT addresses_id FROM property WHERE id = NEW.property_id)), ''), ' ', '-') ELSE '' END,
                CASE WHEN NEW.id IS NOT NULL THEN '-' ELSE '' END,
                CASE WHEN NEW.id IS NOT NULL THEN NEW.id END 
            ), 
            ' ', '-'
        )
    );
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER property_slug_trigger
BEFORE INSERT OR UPDATE ON property_versions
FOR EACH ROW
EXECUTE FUNCTION generate_property_slug();


CREATE OR REPLACE FUNCTION generate_company_profile_project_slug()
RETURNS TRIGGER AS
$$
BEGIN
    -- Generating the slug based on the same logic provided in the query
    NEW.slug := LOWER(
        REPLACE(
            CONCAT(
                REPLACE(COALESCE((SELECT trim(p.project_name) FROM company_profiles_projects p
                                 WHERE p.id = NEW.id), ''), ' ', '-'),
                CASE WHEN NEW.id IS NOT NULL THEN '-' ELSE '' END,
                CASE WHEN NEW.id IS NOT NULL THEN NEW.id END 
            ), 
            ' ', '-'
        )
    );
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;



CREATE TRIGGER company_profile_project_slug_trigger
BEFORE INSERT OR UPDATE ON company_profiles_projects
FOR EACH ROW
EXECUTE FUNCTION generate_company_profile_project_slug();

 

CREATE OR REPLACE FUNCTION generate_project_slug()
RETURNS TRIGGER AS
$$
BEGIN
    -- Generating the slug based on the same logic provided in the query
    NEW.slug := LOWER(
        REPLACE(
            CONCAT(
                REPLACE(COALESCE((SELECT p.project_name FROM projects p
                                 WHERE p.id = NEW.id), ''), ' ', '-'),
                CASE WHEN NEW.id IS NOT NULL THEN '-' ELSE '' END,
                CASE WHEN NEW.id IS NOT NULL THEN NEW.id END 
            ), 
            ' ', '-'
        )
    );
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER project_slug_trigger
BEFORE INSERT OR UPDATE ON projects
FOR EACH ROW
EXECUTE FUNCTION generate_project_slug();

CREATE OR REPLACE FUNCTION generate_unit_version_slug()
RETURNS TRIGGER AS
$$
BEGIN
    -- Generating the slug based on the same logic provided in the query
    NEW.slug := LOWER(
        REPLACE(
            CONCAT(
                REPLACE(COALESCE((SELECT pt."type" FROM units p
                                 JOIN unit_type pt ON pt.id = p.unit_type_id
                                 WHERE p.id = NEW.unit_id), ''), ' ', '-'), 
                CASE WHEN (SELECT pt."type" FROM units p
                           JOIN unit_type pt ON pt.id = p.unit_type_id
                           WHERE p.id = NEW.unit_id) IS NOT NULL 
                     AND NEW."type" IS NOT NULL THEN '-for-' ELSE '' END,
                CASE 
                    WHEN NEW."type" = 1 THEN 'sale' 
                    WHEN NEW."type" = 2 THEN 'rent' 
                    WHEN NEW."type" = 3 THEN 'swap'
                END,
                CASE WHEN (SELECT st."state" FROM addresses ad
                           JOIN states st ON st.id = ad.states_id
                           WHERE ad.id = (SELECT addresses_id FROM units WHERE id = NEW.unit_id)) IS NOT NULL THEN '-' ELSE '' END,
                CASE WHEN (SELECT st."state" FROM addresses ad
                           JOIN states st ON st.id = ad.states_id
                           WHERE ad.id = (SELECT addresses_id FROM units WHERE id = NEW.unit_id)) IS NOT NULL
                     THEN REPLACE(COALESCE((SELECT st."state" FROM addresses ad
                                            JOIN states st ON st.id = ad.states_id
                                            WHERE ad.id = (SELECT addresses_id FROM units WHERE id = NEW.unit_id)), ''), ' ', '-') ELSE '' END,
                CASE WHEN (SELECT co.community FROM addresses ad
                           JOIN communities co ON co.id = ad.communities_id
                           WHERE ad.id = (SELECT addresses_id FROM units WHERE id = NEW.unit_id)) IS NOT NULL THEN '-' ELSE '' END,
                CASE WHEN (SELECT co.community FROM addresses ad
                           JOIN communities co ON co.id = ad.communities_id
                           WHERE ad.id = (SELECT addresses_id FROM units WHERE id = NEW.unit_id)) IS NOT NULL
                     THEN REPLACE(COALESCE((SELECT co.community FROM addresses ad
                                            JOIN communities co ON co.id = ad.communities_id
                                            WHERE ad.id = (SELECT addresses_id FROM units WHERE id = NEW.unit_id)), ''), ' ', '-') ELSE '' END,
                CASE WHEN (SELECT sb.sub_community FROM addresses ad
                           JOIN sub_communities sb ON sb.id = ad.sub_communities_id
                           WHERE ad.id = (SELECT addresses_id FROM units WHERE id = NEW.unit_id)) IS NOT NULL THEN '-' ELSE '' END,
                CASE WHEN (SELECT sb.sub_community FROM addresses ad
                           JOIN sub_communities sb ON sb.id = ad.sub_communities_id
                           WHERE ad.id = (SELECT addresses_id FROM units WHERE id = NEW.unit_id)) IS NOT NULL
                     THEN REPLACE(COALESCE((SELECT sb.sub_community FROM addresses ad
                                            JOIN sub_communities sb ON sb.id = ad.sub_communities_id
                                            WHERE ad.id = (SELECT addresses_id FROM units WHERE id = NEW.unit_id)), ''), ' ', '-') ELSE '' END,
                CASE WHEN (SELECT pml.property FROM addresses ad
                           JOIN properties_map_location pml ON pml.id = ad.property_map_location_id
                           WHERE ad.id = (SELECT addresses_id FROM units WHERE id = NEW.unit_id)) IS NOT NULL THEN '-' ELSE '' END,
                CASE WHEN (SELECT pml.property FROM addresses ad
                           JOIN properties_map_location pml ON pml.id = ad.property_map_location_id
                           WHERE ad.id = (SELECT addresses_id FROM units WHERE id = NEW.unit_id)) IS NOT NULL
                     THEN REPLACE(COALESCE((SELECT pml.property FROM addresses ad
                                            JOIN properties_map_location pml ON pml.id = ad.property_map_location_id
                                            WHERE ad.id = (SELECT addresses_id FROM units WHERE id = NEW.unit_id)), ''), ' ', '-') ELSE '' END,
                CASE WHEN NEW.id IS NOT NULL THEN '-' ELSE '' END,
                CASE WHEN NEW.id IS NOT NULL THEN NEW.id END 
            ), 
            ' ', '-'
        )
    );
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER unit_versions_slug_trigger
BEFORE INSERT OR UPDATE ON unit_versions
FOR EACH ROW
EXECUTE FUNCTION generate_unit_version_slug();


CREATE OR REPLACE FUNCTION generate_service_slug()
RETURNS TRIGGER AS
$$
BEGIN
    -- Generating the slug based on the same logic provided in the query
    NEW.slug := LOWER(
        REPLACE(
            CONCAT(
                REPLACE(COALESCE((SELECT p.service_name FROM services p
                                 WHERE p.id = NEW.id), ''), ' ', '-'),
                CASE WHEN NEW.id IS NOT NULL THEN '-' ELSE '' END,
                CASE WHEN NEW.id IS NOT NULL THEN NEW.id END 
            ), 
            ' ', '-'
        )
    );
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER services_slug_trigger
BEFORE INSERT OR UPDATE ON services
FOR EACH ROW
EXECUTE FUNCTION generate_service_slug();

ALTER TABLE "xml_url" ADD CONSTRAINT "fk_xml_url_company_id" FOREIGN KEY("company_id")
REFERENCES "companies" ("id");

CREATE TABLE "platform_users" (  
    "id" bigserial   NOT NULL,
    "company_id" bigint NULL,
    "username" varchar NOT NULL,
    "password" varchar NOT NULL,
    "country_code" varchar NULL,
    "phone_number" bigint NULL,
    "date_of_birth" date NULL,
    "first_name" varchar NULL,
    "last_name" varchar  NULL,		
    "email" varchar NOT NULL,
    "gender"  bigint  NULL,
    "profile_image_url" varchar NULL,
    "cover_image_url" varchar NULL,
    "about" varchar NULL,
    "addresses_id" bigint NOT NULL,

    "is_phone_verified" bool NOT NULL DEFAULT false,
   "is_email_verified" bool NOT NULL DEFAULT false,
    "status" bigint NOT NULL,
    "created_at" timestamptz  DEFAULT now() NOT NULL,
    "updated_at" timestamptz  DEFAULT now() NOT NULL,
    "nationality" bigint NULL,
    "social_login" VARCHAR NULL,
    CONSTRAINT "pk_platform_users" PRIMARY KEY (
        "id"
     )
);
 

ALTER TABLE "platform_users" ADD CONSTRAINT "fk_platform_company_id" FOREIGN KEY("company_id")
REFERENCES "companies" ("id");

ALTER TABLE "countries" ADD CONSTRAINT "fk_countries_updated_by" FOREIGN KEY("updated_by")
REFERENCES "users" ("id");

ALTER TABLE "states" ADD CONSTRAINT "fk_states_updated_by" FOREIGN KEY("updated_by")
REFERENCES "users" ("id");

ALTER TABLE "cities" ADD CONSTRAINT "fk_cities_updated_by" FOREIGN KEY("updated_by")
REFERENCES "users" ("id");

ALTER TABLE "communities" ADD CONSTRAINT "fk_communities_updated_by" FOREIGN KEY("updated_by")
REFERENCES "users" ("id");

ALTER TABLE "sub_communities" ADD CONSTRAINT "fk_sub_communities_updated_by" FOREIGN KEY("updated_by")
REFERENCES "users" ("id");

ALTER TABLE "properties_map_location" ADD CONSTRAINT "fk_properties_map_location_updated_by" FOREIGN KEY("updated_by")
REFERENCES "users" ("id");

ALTER TABLE "currency" ADD CONSTRAINT "fk_currency_updated_by" FOREIGN KEY("updated_by")
REFERENCES "users" ("id");

COMMENT ON COLUMN countries.status IS '1=>draft (disable), 2=>available (enable), 6=>deleted';
COMMENT ON COLUMN states.status IS '1=>draft (disable), 2=>available (enable), 6=>deleted';
COMMENT ON COLUMN cities.status IS '1=>draft (disable), 2=>available (enable), 6=>deleted';
COMMENT ON COLUMN communities.status IS '1=>draft (disable), 2=>available (enable), 6=>deleted';
COMMENT ON COLUMN sub_communities.status IS '1=>draft (disable), 2=>available (enable), 6=>deleted';
COMMENT ON COLUMN properties_map_location.status IS '1=>draft (disable), 2=>available (enable), 6=>deleted';
COMMENT ON COLUMN currency.status IS '1=>draft (disable), 2=>available (enable), 6=>deleted';

CREATE TABLE "newsletter_subscribers"(
    "id" bigserial NOT NULL,
    "email" varchar NOT NULL,
    "is_subscribed" boolean NOT NULL,
    "company_id" bigint NULL, -- null in-case aqary international
    CONSTRAINT "pk_newsletter_subscribers" PRIMARY KEY (
        "id"
    ),
    CONSTRAINT "uc_email_company_id" UNIQUE (
        "email","company_id"
    )
);

ALTER TABLE "newsletter_subscribers" ADD CONSTRAINT "fk_newsletter_subscribers_company_id" FOREIGN KEY("company_id")
REFERENCES "companies" ("id");


CREATE TABLE "waiting_list" (
    "id" bigserial   NOT NULL,
    "name" varchar  NOT NULL,
    "email" varchar  NOT NULL,
    "phone_number" varchar NOT NULL,
    "country_code" varchar NOT NULL, 
    "company_id" bigint NOT NULL, 
    "section" varchar NOT NULL, 
    CONSTRAINT "pk_waiting_list" PRIMARY KEY (
        "id"
     ), 
      CONSTRAINT "uc_email_company_id_section" UNIQUE (
        "email","company_id","section"
    ), 
    CONSTRAINT "uc_phone_company_id_section" UNIQUE (
        "phone_number","country_code","company_id","section"
    )
);

ALTER TABLE "waiting_list" ADD CONSTRAINT "fk_waiting_list_company_id" FOREIGN KEY("company_id")
REFERENCES "companies" ("id");

CREATE TABLE "faqs" (
    "id" bigserial   NOT NULL,
    "company_id" bigint NULL,
    "section_id" bigint NULL,
    "platform_id" bigint DEFAULT 1 NOT NULL,
    "tags" varchar[] NULL, 
    "questions" varchar NOT NULL,
    "answers" varchar NOT NULL,
    "questions_ar" varchar NULL,
    "answers_ar" varchar NULL,
    "media_urls" varchar[]   NULL,
    "created_at" timestamptz  DEFAULT now() NOT NULL,
    "updated_at" timestamptz  DEFAULT now() NOT NULL,
    "status" bigint NOT NULL,
    "created_by" bigint NOT NULL,
    CONSTRAINT "pk_faqs" PRIMARY KEY (
        "id"
     ),
    "likes" bigint NULL,
    "dislikes" bigint NULL
);

ALTER TABLE "faqs" ADD CONSTRAINT "fk_faqs_company_id" FOREIGN KEY("company_id")
REFERENCES "companies" ("id");

ALTER TABLE "faqs" ADD CONSTRAINT "fk_faqs_created_by" FOREIGN KEY("created_by")
REFERENCES "users" ("id");

CREATE TABLE "wishlist"(
    "id" bigserial NOT NULL,
    "entity_type_id" bigint NOT NULL,
    "entity_id" bigint NOT NULL,
    "platform_user_id" bigint NOT NULL,
    "company_id" bigint ,
    "created_at" TIMESTAMPTZ NOT NULL,
    CONSTRAINT "pk_wishlist" PRIMARY KEY ("id"),
    CONSTRAINT "uc_wishlist_entity_type_id_entity_id_platform_user_id" UNIQUE("entity_type_id", "entity_id","platform_user_id")
);
 
 
ALTER TABLE "wishlist" ADD CONSTRAINT "fk_platform_user_id" FOREIGN KEY("platform_user_id")
REFERENCES "platform_users" ("id");
 
ALTER TABLE "wishlist" ADD CONSTRAINT "fk_entity_type_id" FOREIGN KEY("entity_type_id")
REFERENCES "entity_type" ("id");
 
ALTER TABLE "wishlist" ADD CONSTRAINT "fk_company_id" FOREIGN KEY("company_id")
REFERENCES "companies" ("id");

------------- ???? COMPANY PROFILES ???? ---------------
CREATE TABLE "company_profiles" (
    "id" bigserial   NOT NULL,
    "ref_no" varchar   NOT NULL,
    "company_type" bigint  NOT NULL,
	"company_name" varchar  NOT NULL,
    "company_name_ar" TEXT,
    "company_category_id" bigint NOT NULL,
    "company_activities_id" bigint[]   NOT NULL,
    "website_url" varchar   NULL,
    "company_email" varchar   NOT NULL,
    "phone_number" varchar   NOT NULL,
    "logo_url" varchar   NOT NULL,
	"cover_image_url" varchar   NOT NULL,
    "internal_cover_image" varchar   NOT NULL,
    "description" varchar   NOT NULL,
    "description_ar" varchar   NULL,
    "status" bigint   NOT NULL,
    "addresses_id" bigint   NOT NULL,
    "created_by" bigint   NOT NULL,
    "sort_order" bigint NULL,
    "created_at" timestamptz  DEFAULT now() NOT NULL,
    "updated_at" timestamptz  DEFAULT now() NOT NULL,   
    "updated_by" bigint   NULL,
    "company_map_url" VARCHAR NULL,
    "old_company_id" BIGINT NOT NULL DEFAULT 0,
    CONSTRAINT "pk_company_profiles" PRIMARY KEY (
        "id"
     ),
    CONSTRAINT "uc_company_profiles_ref_no" UNIQUE (
        "ref_no"
    )
);

ALTER TABLE "company_profiles" ADD CONSTRAINT "fk_company_profiles_company_type" FOREIGN KEY("company_type")
REFERENCES "company_types"("id");

ALTER TABLE "company_profiles" ADD CONSTRAINT "fk_company_profiles_addresses_id" FOREIGN KEY("addresses_id")
REFERENCES "addresses"("id");

ALTER TABLE "company_profiles" ADD CONSTRAINT "fk_company_profiles_created_by" FOREIGN KEY("created_by")
REFERENCES "users"("id");

ALTER TABLE "company_profiles" ADD CONSTRAINT "fk_company_profiles_updated_by" FOREIGN KEY("updated_by")
REFERENCES "users"("id");

ALTER TABLE "company_profiles" ADD CONSTRAINT "fk_company_profiles_company_category_id" FOREIGN KEY("company_category_id")
REFERENCES "company_category"("id");


CREATE TABLE "company_profiles_projects" (
    "id" bigserial   NOT NULL,
	"ref_number" varchar  NOT NULL,
	"project_no" varchar   NOT NULL,
    "project_name" varchar   NOT NULL,
    "company_profiles_id" bigint   NOT NULL,
    "is_verified" boolean NOT NULL,
	"is_multiphase" boolean   NOT NULL,
    "license_no" varchar NOT NULL,
    "addresses_id" bigint   NOT NULL,
	"bank_name" VARCHAR NULL,    
    "escrow_number" VARCHAR NULL,
	"registration_date" DATE NULL,
	"status" bigint  DEFAULT 1 NOT NULL,
	"description" varchar   NOT NULL,
    "description_arabic" varchar   NULL,
    "properties_ref_nos" varchar[]  NULL,
    "facts" jsonb NOT NULL,
    "promotions" jsonb NULL,
    "created_at" timestamptz  DEFAULT now() NOT NULL,
    "updated_at" timestamptz  DEFAULT now() NOT NULL,
    "slug" varchar(255) DEFAULT 'slug' NOT NULL, 
    "project_name_ar" VARCHAR NULL,
    "unit_types" bigint[] DEFAULT NULL,
    CONSTRAINT "pk_company_profiles_projects" PRIMARY KEY (
        "id"
     ),
    CONSTRAINT "uc_company_profiles_projects_ref_number" UNIQUE (
        "ref_number"
    )
);

ALTER TABLE "company_profiles_projects" ADD CONSTRAINT "fk_company_profiles_projects_company_profiles_id" FOREIGN KEY("company_profiles_id")
REFERENCES "company_profiles"("id");

ALTER TABLE "company_profiles_projects" ADD CONSTRAINT "fk_company_profiles_projects_addresses_id" FOREIGN KEY("addresses_id")
REFERENCES "addresses"("id");

CREATE TABLE "company_profiles_phases" (
    "id" bigserial   NOT NULL,
	"ref_number" varchar  NOT NULL,
	"company_profiles_projects_id" bigint NOT NULL,
    "description" varchar   NOT NULL,
    "description_arabic" varchar   NULL,
	"phase_name" varchar NOT NULL,
    "registration_date" DATE NULL,
    "bank_name" varchar NULL,
    "escrow_number" varchar NULL,
    "facts" jsonb NOT NULL,
	"properties_ref_nos" varchar[]  NULL,
    "promotions" jsonb NULL,
	"status" bigint  DEFAULT 1 NOT NULL,
    "addresses_id" bigint NOT NULL,
    "phase_name_ar" VARCHAR NULL,
    CONSTRAINT "pk_company_profiles_phases" PRIMARY KEY (
        "id"
     ),
    CONSTRAINT "uc_company_profiles_phases_ref_number" UNIQUE (
        "ref_number"
    )
);

ALTER TABLE "company_profiles_phases" ADD CONSTRAINT "fk_company_profiles_phases_company_profiles_projects_id" FOREIGN KEY("company_profiles_projects_id")
REFERENCES "company_profiles_projects"("id");

CREATE TABLE "community_guidelines" (
    "id" bigserial   NOT NULL,
    -- "title" varchar   NOT NULL,
    "country_id" bigint  NOT NULL,
    "state_id" bigint   NOT NULL,
    "city_id" bigint   NOT NULL,
    "community_id" bigint   NOT NULL,
    "description" varchar   NOT NULL,
    "description_ar" varchar,
    "cover_image" varchar   NOT NULL,
    "insights" bigint[]  NULL,
    "sub_insights" bigint[] NULL,
    "status" bigint   NOT NULL,
    "about" varchar  NULL,
    "about_ar" varchar  NULL,
    "created_at" timestamptz   NOT NULL,
    "update_at" timestamptz   NOT NULL,
    "deleted_at" timestamptz  NULL,
    "profile_image" VARCHAR NOT NULL, 
    "horizontal_cover_image" VARCHAR NOT NULL ,

    CONSTRAINT "pk_community_guidelines" PRIMARY KEY (
        "id"
     ),
     CONSTRAINT "uc_community_guidelines" UNIQUE (
        "community_id"
     )
     
);

CREATE TABLE "community_guidelines_insight" (
    "id" bigserial   NOT NULL,
    "insight_name" varchar   NOT NULL,
    "insight_name_ar" varchar   NOT NULL,
    "icon" varchar   NOT NULL,
    "description_text" varchar NULL,
    "status" bigint   NOT NULL,
    "created_at" timestamptz   NOT NULL,
    "update_at" timestamptz   NOT NULL,
    "deleted_at" timestamptz  NULL,

    CONSTRAINT "pk_community_guidelines_insight" PRIMARY KEY (
        "id"
     ),
     CONSTRAINT "uc_community_guidelines_insight" UNIQUE (
        "insight_name"
     )
);

CREATE TABLE "community_guidelines_subinsight" (
    "id" bigserial   NOT NULL,
    "insight_id" bigint   NOT NULL,
    "subinsight_name" varchar   NOT NULL,
    "subinsight_name_ar" varchar   NOT NULL,
    "icon" varchar   NOT NULL,
    "description_text" varchar NULL,
    "status" bigint   NOT NULL,
    "created_at" timestamptz   NOT NULL,
    "update_at" timestamptz   NOT NULL,
    "deleted_at" timestamptz  NULL,
    CONSTRAINT "pk_community_guidelines_subinsight" PRIMARY KEY (
        "id"
     ),
     CONSTRAINT "uc_community_guidelines_subinsight" UNIQUE (
        "insight_id",
        "subinsight_name"
     )
);

ALTER TABLE "community_guidelines_subinsight" ADD CONSTRAINT "fk_community_guidelines_subinsight_insight_id" FOREIGN KEY("insight_id")
REFERENCES "community_guidelines_insight" ("id");



CREATE TABLE "banner_plan_package"(
    "id" bigserial NOT NULL,
    "package_name" BIGINT NOT NULL,
    "plan_type" BIGINT NOT NULL,
    "plan_package_name" VARCHAR NOT NULL,
    "quantity" BIGINT NOT NULL,-- number of banners
    "counts_per_banner" BIGINT NOT NULL,
    "icon" VARCHAR NOT NULL,
    "description" VARCHAR NULL,
    "status" BIGINT NOT NULL,
    "created_at" timestamptz NOT NULL,
    "updated_at" timestamptz NOT NULL,
    CONSTRAINT "pk_banner_plan_package" PRIMARY KEY ("id"),
    CONSTRAINT "banner_plan_package_unique_constraint" UNIQUE("plan_package_name")
);



CREATE TABLE "banner_plan_cost"(
 "id" bigserial NOT NULL,
 "country_id" BIGINT NOT NULL, 
 "company_type" BIGINT NOT NULL,
 "plan_package_id" BIGINT NOT NULL, 
 "platform" BIGINT NOT NULL, 
 "price" FLOAT NOT NULL, 
 "status" BIGINT NOT NULL,
 "created_at" timestamptz NOT NULL,
    "updated_at" timestamptz NOT NULL,
 CONSTRAINT "pk_banner_plan_cost" PRIMARY KEY ("id"), 
 CONSTRAINT "banner_plan_cost_unique_constraint" UNIQUE("country_id","company_type","plan_package_id","platform")
);



ALTER TABLE "banner_plan_cost" ADD CONSTRAINT "fk_country_id" FOREIGN KEY("country_id")
REFERENCES "countries" ("id");

ALTER TABLE "banner_plan_cost" ADD CONSTRAINT "fk_plan_package_id" FOREIGN KEY("plan_package_id") 
REFERENCES "banner_plan_package" ("id");



CREATE TABLE "banner_order"(
	"id" bigserial NOT NULL,
	"ref_no" VARCHAR NOT NULL, 
	"company_id" BIGINT NOT NULL,
	"plan_packages" jsonb NOT NULL, 
	"total_price" FLOAT NOT NULL, 
	"start_date" timestamptz NOT NULL, 
	"end_date" timestamptz NOT NULL,
	"created_by" BIGINT NOT NULL,
	"updated_by" BIGINT NULL,
	"created_at" timestamptz NOT NULL, 
	"updated_at" timestamptz NOT NULL, 
    "status" BIGINT NOT NULL,
    "company_type" BIGINT NOT NULL, 
    "country_id" BIGINT NOT NULL,
    "note" VARCHAR ,
	CONSTRAINT "pk_banner_order" PRIMARY KEY ("id")
);
 
	
ALTER TABLE "banner_order" ADD CONSTRAINT "fk_company_id" FOREIGN KEY("company_id")
REFERENCES "companies" ("id");
 
ALTER TABLE "banner_order" ADD CONSTRAINT "fk_created_by" FOREIGN KEY("created_by")
REFERENCES "users" ("id");
 
ALTER TABLE "banner_order" ADD CONSTRAINT "fk_updated_by" FOREIGN KEY("updated_by")
REFERENCES "users" ("id");


CREATE TABLE "company_activities_detail" (
    "id" BIGSERIAL NOT NULL,
    "company_id" BIGINT NOT NULL,
    "activity_id" BIGINT NOT NULL,
    "title" VARCHAR(255) NOT NULL,
    "description" TEXT, 
    "status" bigint NOT NULL DEFAULT 1,
    "created_by" BIGINT NOT NULL,
    "created_at" timestamptz  DEFAULT now() NOT NULL,
    "updated_at" timestamptz  DEFAULT now() NOT NULL,
    "title_ar" VARCHAR NULL,
    "description_ar" VARCHAR NULL,
    CONSTRAINT "fk_company_id" FOREIGN KEY ("company_id") REFERENCES companies("id"),
    CONSTRAINT "fk_activity_id" FOREIGN KEY ("activity_id") REFERENCES company_activities("id"),
    CONSTRAINT "fk_created_by" FOREIGN KEY ("created_by") REFERENCES users("id")
);

-- Create an index for faster queries on company_id and activity_id
CREATE INDEX "idx_company_activities_detail_company_id" ON "company_activities_detail" ("company_id");
CREATE INDEX "idx_company_activities_detail_activity_id" ON "company_activities_detail" ("activity_id");
CREATE INDEX "idx_company_activities_detail_status" ON "company_activities_detail" ("status");


CREATE TABLE "banners" (
    "id" bigserial NOT NULL,
    "company_id" bigint NOT NULL,
    "banner_order_id" bigint NOT NULL,
    "banner_name" varchar NOT NULL,
    "status" bigint NOT NULL,
    "target_url" varchar NOT NULL,
    "plan_package_id" bigint NOT NULL,
    "duration" bigint NOT NULL,
    "banner_direction" bigint NOT NULL,
    "banner_position" bigint NOT NULL,
    "media_type" bigint NOT NULL,
    "file_url" varchar NOT NULL,
    "description" varchar NULL,
    "created_by" bigint NOT NULL,
    "updated_by" bigint NULL,
    "created_at" timestamptz NOT NULL, 
    "updated_at" timestamptz NOT NULL, 
    "banner_cost_id" bigint NOT NULL,
    "no_of_impressions" bigint,
    CONSTRAINT "pk_banners" PRIMARY KEY ("id")
);

-- Add foreign key constraints
ALTER TABLE "banners" ADD CONSTRAINT "fk_company_id" FOREIGN KEY("company_id") REFERENCES "companies" ("id");
ALTER TABLE "banners" ADD CONSTRAINT "fk_plan_package_id" FOREIGN KEY("plan_package_id") REFERENCES "banner_plan_package" ("id");
ALTER TABLE "banners" ADD CONSTRAINT "fk_created_by" FOREIGN KEY("created_by") REFERENCES "users" ("id");
ALTER TABLE "banners" ADD CONSTRAINT "fk_banner_order_id" FOREIGN KEY ("banner_order_id") REFERENCES "banner_order" ("id");

 
CREATE TABLE "banner_criteria" (

    "id" bigserial   NOT NULL,
"banner_type_id" bigint NOT NULL,
    "banner_name_id" bigint NOT NULL,
    "banners_id" bigint not null,
    CONSTRAINT "pk_banner_criteria" PRIMARY KEY (
        "id"
     )
     
    );
    
ALTER TABLE "banner_criteria" ADD CONSTRAINT "fk_banners_id" FOREIGN KEY("banners_id") REFERENCES "banners" ("id");


CREATE TABLE refresh_schedules (
    "id" BIGSERIAL PRIMARY KEY,
    "entity_id" BIGINT NOT NULL,
    "entity_type_id" INT NOT NULL,

    "schedule_type" TEXT NOT NULL CHECK (schedule_type IN ('daily', 'weekly')),

    "next_run_at" TIMESTAMPTZ NOT NULL,
    "last_run_at" TIMESTAMPTZ,

    "preferred_hour" INT NOT NULL DEFAULT 3 CHECK ("preferred_hour" >= 0 AND "preferred_hour" < 24),
    "preferred_minute" INT NOT NULL DEFAULT 0 CHECK ("preferred_minute" >= 0 AND "preferred_minute" < 60),

    "week_days" SMALLINT[] CHECK (
        "week_days" IS NULL 
        OR array_length("week_days", 1) <= 6
    ),

    "status" BIGINT NOT NULL,
    "created_by" BIGINT NOT NULL,
    "created_at" TIMESTAMPTZ DEFAULT NOW(),
    "updated_at" TIMESTAMPTZ DEFAULT NOW()
);
 

 CREATE TABLE reservation_requests (
    "id" SERIAL PRIMARY KEY,
    "ref_no" VARCHAR NOT NULL,
    "name" VARCHAR NOT NULL,
    "email" VARCHAR NOT NULL UNIQUE,
    "phone" VARCHAR NOT NULL,
    "nic_document" VARCHAR NOT NULL,     
    "payment_proof" VARCHAR NOT NULL,   
    "entity_type" BIGINT NOT NULL,        
    "entity_id" BIGINT NOT NULL,          
    "status" BIGINT NOT NULL DEFAULT 1,  
    "created_by" BIGINT NOT NULL,                      
    "created_at" TIMESTAMP WITH TIME ZONE DEFAULT now(),
    "updated_at" TIMESTAMP WITH TIME ZONE DEFAULT now()
);

 CREATE TABLE "country_guide" (
    "id" BIGSERIAL PRIMARY KEY,
    "country_id" BIGINT NOT NULL ,
    "cover_image" VARCHAR NOT NULL,
    "description" VARCHAR,
    "description_ar" VARCHAR,
    "status" BIGINT NOT NULL,
    "created_at" TIMESTAMPTZ DEFAULT NOW() NOT NULL,
    "updated_at" TIMESTAMPTZ DEFAULT NOW() NOT NULL,
    "deleted_at" TIMESTAMPTZ, 
    "profile_image" VARCHAR NOT NULL, 
    "horizontal_cover_image" VARCHAR NOT NULL 
);
 
-- State Guide Table
CREATE TABLE "state_guide" (
    "id" BIGSERIAL PRIMARY KEY,
    "state_id" BIGINT NOT NULL ,
    "cover_image" VARCHAR NOT NULL,
    "description" VARCHAR,
    "description_ar" VARCHAR,
    "status" BIGINT NOT NULL,
    "created_at" TIMESTAMPTZ DEFAULT NOW() NOT NULL,
    "updated_at" TIMESTAMPTZ DEFAULT NOW() NOT NULL,
    "deleted_at" TIMESTAMPTZ, 
    "profile_image" VARCHAR NOT NULL, 
    "horizontal_cover_image" VARCHAR NOT NULL ,
    "web_animated_video_url" VARCHAR NULL,
    "mobile_animated_video_url" VARCHAR NULL

);
 
-- City Guide Table
CREATE TABLE "city_guide" (
    "id" BIGSERIAL PRIMARY KEY,
    "city_id" BIGINT NOT NULL ,
    "cover_image" VARCHAR NOT NULL,
    "description" VARCHAR,
    "description_ar" VARCHAR,
    "status" BIGINT NOT NULL,
    "created_at" TIMESTAMPTZ DEFAULT NOW() NOT NULL,
    "updated_at" TIMESTAMPTZ DEFAULT NOW() NOT NULL,
    "deleted_at" TIMESTAMPTZ, 
    "profile_image" VARCHAR NOT NULL, 
    "horizontal_cover_image" VARCHAR NOT NULL 
);

ALTER TABLE "country_guide" ADD CONSTRAINT "fk_country_id" FOREIGN KEY("country_id") REFERENCES "countries" ("id");
ALTER TABLE "city_guide" ADD CONSTRAINT "fk_city_id" FOREIGN KEY("city_id") REFERENCES "cities" ("id");
ALTER TABLE "state_guide" ADD CONSTRAINT "fk_state_id" FOREIGN KEY("state_id") REFERENCES "states" ("id");


CREATE TABLE entity_service_locations (
  "id" BIGSERIAL PRIMARY KEY,         
  "entity_id" BIGINT NOT NULL,    
  "entity_type_id" BIGINT NOT NULL,
  "country_id" BIGINT NOT NULL,
  "state_id" BIGINT NOT NULL,        
  "city_id" BIGINT NOT NULL,
  "community_id" BIGINT,
  "sub_community_id" BIGINT,
  "created_at" timestamptz  DEFAULT now() NOT NULL,
  "updated_at" timestamptz  DEFAULT now() NOT NULL
);


-- Table: expertise
CREATE TABLE "expertise" (
    "id" BIGSERIAL PRIMARY KEY,
    "title" VARCHAR(255) NOT NULL,
    "title_ar" VARCHAR(255),
    "description" VARCHAR(5000),
    "status" BIGINT NOT NULL,
    "created_at" TIMESTAMPTZ DEFAULT NOW(),
    "updated_at" TIMESTAMPTZ DEFAULT NOW(),
    "deleted_at" TIMESTAMPTZ,
 
    CONSTRAINT "unique_expertise_title" UNIQUE (title)
);
 
-- Table: company_user_expertise
CREATE TABLE "company_user_expertise" (
    "id" BIGSERIAL PRIMARY KEY,
    "expertise_id" BIGINT NOT NULL ,
    "company_user_id" BIGINT NOT NULL ,
    "created_at" TIMESTAMPTZ DEFAULT NOW(),
 
    CONSTRAINT "unique_company_user_expertise" UNIQUE ("expertise_id", "company_user_id"),
    CONSTRAINT "fk_expertise" FOREIGN KEY ("expertise_id") REFERENCES "expertise"("id") ON DELETE CASCADE
);

CREATE TABLE "faq_user_reactions" (
    "id" SERIAL PRIMARY KEY,
    "user_id" INT NOT NULL,
    "faq_id" INT NOT NULL,
    "reaction" VARCHAR(10) NOT NULL CHECK (reaction IN ('like', 'dislike', 'none')),
    "created_at" TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY ("user_id") REFERENCES "platform_users"("id") ON DELETE CASCADE,
    FOREIGN KEY ("faq_id") REFERENCES "faqs"("id") ON DELETE CASCADE,
    CONSTRAINT "unique_user_faq" UNIQUE ("user_id", "faq_id")
);
ALTER TABLE "company_user_expertise" ADD CONSTRAINT "fk_company_user" FOREIGN KEY("company_user_id")
REFERENCES "company_users" ("id");


-- Create or replace a generic trigger function for score calculation
CREATE OR REPLACE FUNCTION calculate_entity_score()
RETURNS TRIGGER AS $$
BEGIN
    -- Calculate the score based on the formula (same for both properties and units)
    NEW.score := LEAST(100,
        CASE WHEN NEW.exclusive THEN 35 ELSE 0 END +
        CASE WHEN NEW.is_hotdeal THEN 20 ELSE 0 END +
        CASE WHEN (NEW.facts->>'life_style')::int = 3 THEN 20 ELSE 0 END +
        CASE WHEN NEW.is_verified THEN 25 ELSE 0 END
    );
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;
 
-- Drop the triggers if they already exist
DROP TRIGGER IF EXISTS update_property_score ON property_versions;
DROP TRIGGER IF EXISTS update_unit_score ON unit_versions;
 
-- Create the triggers for both tables
CREATE TRIGGER update_property_score
BEFORE INSERT OR UPDATE OF exclusive, is_hotdeal, facts, is_verified ON property_versions
FOR EACH ROW
EXECUTE FUNCTION calculate_entity_score();
 
CREATE TRIGGER update_unit_score
BEFORE INSERT OR UPDATE OF exclusive, is_hotdeal, facts, is_verified ON unit_versions
FOR EACH ROW
EXECUTE FUNCTION calculate_entity_score();

CREATE TABLE "reports" (
    "id" bigserial   NOT NULL,
    "entity_id" bigint   NOT NULL,
    "entity_type_id" bigint   NOT NULL,
    "category" bigint NOT NULL, -- e.g., 'Spam', 'Copyright', 'Scam', 'Inappropriate', 'Others'
    "message" varchar NULL,
    "status" bigint NOT NULL,
    "created_by" bigint NOT NULL,
    "created_at" timestamptz  DEFAULT now() NOT NULL,
    "updated_at" timestamptz   NOT NULL
);

CREATE TABLE listing_sections (
    "id" SERIAL PRIMARY KEY,
    "section_key" BIGINT NOT NULL UNIQUE,
    "title" VARCHAR(255) NOT NULL,
    "subtitle" VARCHAR(255) NOT NULL,
    "title_ar" VARCHAR(255) NULL,
    "sub_title_ar" VARCHAR(255) NULL,
    "sort" BIGINT NOT NULL DEFAULT 1,
    "properties" BIGINT NOT NULL DEFAULT 0,
    "is_external" BOOLEAN NOT NULL DEFAULT FALSE,
    "is_coming_soon" BOOLEAN NOT NULL DEFAULT FALSE,
    "show_on" VARCHAR[] NOT NULL, 
    "platforms" BIGINT[], 
    "color" VARCHAR(20) NOT NULL,
    "icon_path" VARCHAR(255) NOT NULL,
    "image_url" VARCHAR(255) NOT NULL,
    "view_all_image" VARCHAR(255) NOT NULL,
    "created_at" TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE "sub_community_guidelines" (
    "id" bigserial   NOT NULL,
    -- "title" varchar   NOT NULL,
    "country_id" bigint  NOT NULL,
    "state_id" bigint   NOT NULL,
    "city_id" bigint   NOT NULL,
    "community_id" bigint   NOT NULL,
    "sub_community_id" bigint   NOT NULL,
    "description" varchar   NOT NULL,
    "description_ar" varchar,
    "cover_image" varchar   NOT NULL,
    "insights" bigint[]  NULL,
    "sub_insights" bigint[]   NOT NULL,
    "status" bigint   NOT NULL,
    "about" varchar  NULL,
    "about_ar" varchar  NULL,
    "created_at" timestamptz   NOT NULL,
    "update_at" timestamptz   NOT NULL,
    "deleted_at" timestamptz  NULL,
    "profile_image" VARCHAR NOT NULL, 
    "horizontal_cover_image" VARCHAR NOT NULL, 

    CONSTRAINT "pk_sub_community_guidelines" PRIMARY KEY (
        "id"
     ),
     CONSTRAINT "uc_sub_community_guidelines" UNIQUE (
        "sub_community_id"
     )
     
);


CREATE TABLE "faq_sections" (
    "id" bigserial   NOT NULL,
    "name" varchar   NOT NULL,
    "name_ar" varchar   NULL,
    "created_at" timestamptz   NOT NULL,
    "updated_at" timestamptz   NOT NULL,
    CONSTRAINT "pk_faq_sections" PRIMARY KEY (
        "id"
     )
);

ALTER TABLE "faqs" ADD CONSTRAINT "fk_faqs_section_id" FOREIGN KEY("section_id")
REFERENCES "faq_sections" ("id");

DROP MATERIALIZED VIEW IF EXISTS published_property_unit_count;

CREATE MATERIALIZED VIEW published_property_unit_count AS

SELECT
    pv.id AS property_version_id, count(uv.id) as published_units
FROM unit_versions uv
JOIN units u ON u.id = uv.unit_id
JOIN unit_type ut ON ut.id = u.unit_type_id
JOIN addresses a ON u.addresses_id = a.id
LEFT JOIN LATERAL (
    SELECT array_agg(DISTINCT media_type ORDER BY media_type) AS media
    FROM global_media
    WHERE (entity_type_id = 5::bigint AND entity_id = u.id AND (uv.has_gallery IS NULL OR uv.has_gallery = FALSE))
       OR (entity_type_id = 14::bigint AND entity_id = uv.id AND (uv.has_gallery IS TRUE))
) unit_media_agg ON true
JOIN property p ON p.id = u.entity_id AND u.entity_type_id = 3::bigint
JOIN property_versions pv ON p.id = pv.property_id
JOIN company_users cu ON cu.users_id = uv.listed_by
JOIN users ON users.id = cu.users_id
WHERE
    unit_media_agg.media is not NULL
    AND
     uv.status  not in (1,6,5)
group by pv.id;

CREATE UNIQUE INDEX idx_published_property_unit_count_property_version_id 
ON published_property_unit_count (property_version_id);

CREATE OR REPLACE FUNCTION refresh_published_property_unit_count()
RETURNS void AS $$
BEGIN
    REFRESH MATERIALIZED VIEW published_property_unit_count;
END;
$$ LANGUAGE plpgsql;

CREATE TABLE entity_permits (
    "id" BIGSERIAL PRIMARY KEY,
    "entity_type" BIGINT NOT NULL,      -- e.g., 'property', 'unit', etc.
    "entity_id" BIGINT NOT NULL,             -- ID of the entity in its own table
    "permit_type" VARCHAR NOT NULL,     -- e.g., 'building_permit', 'external_reference'
    "permit_number" VARCHAR NOT NULL,
    "expiry_date" DATE NOT NULL,
    "created_at" TIMESTAMPTZ DEFAULT NOW(),
    "updated_at" TIMESTAMPTZ DEFAULT NOW(),
    CONSTRAINT "uc_entity_permits_permit_type_entity_type_entity_id" UNIQUE("permit_type","entity_type","entity_id"),
    CONSTRAINT "uc_entity_permits_permit_number" UNIQUE("permit_number")
);

CREATE INDEX idx_entity_permits_entity ON entity_permits (entity_type, entity_id);
CREATE INDEX idx_entity_permits_permit_number ON entity_permits (permit_number);
CREATE INDEX idx_entity_permits_expiry_date ON entity_permits (expiry_date);


ALTER TABLE entity_permits ALTER COLUMN expiry_date SET NOT NULL;
ALTER TABLE entity_permits ADD CONSTRAINT uc_entity_permits_permit_number UNIQUE(permit_number);
ALTER TABLE entity_permits ADD CONSTRAINT uc_entity_permits_permit_type_entity_type_entity_id UNIQUE(permit_type,entity_type,entity_id);


CREATE OR REPLACE FUNCTION update_updated_at_column()
RETURNS TRIGGER AS $$
BEGIN
   NEW.updated_at = NOW();
   RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trg_update_updated_at
BEFORE UPDATE ON entity_permits
FOR EACH ROW
EXECUTE FUNCTION update_updated_at_column();

-- 1. Create environment enum type
CREATE TYPE env_type AS ENUM ('development', 'staging', 'production');

-- 2. Create oauth_configs table with nullable client_id, client_secret, redirect_uri
CREATE TABLE oauth_configs (
    id SERIAL PRIMARY KEY,
    tenant_id INTEGER NOT NULL,
    provider VARCHAR(50) NOT NULL,
    platform VARCHAR(50) NOT NULL,
    environment env_type,
    client_id TEXT NULL,         -- Now nullable
    client_secret TEXT NULL,     -- Now nullable
    team_id TEXT, 
    private_key TEXT,
    redirect_uri TEXT NULL,      -- Now nullable
    state_string VARCHAR(255) DEFAULT NULL,
    status INT NOT NULL DEFAULT 2,  -- e.g., 2=active
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (tenant_id) REFERENCES companies(id) ON DELETE CASCADE
);



ALTER TABLE oauth_configs
ADD CONSTRAINT oauth_configs_tenant_id_provider_platform UNIQUE (tenant_id, provider, platform);


-- 3. Indexes for performance
CREATE INDEX idx_oauth_configs_tenant_id ON oauth_configs(tenant_id);
CREATE INDEX idx_oauth_configs_provider ON oauth_configs(provider);
CREATE INDEX idx_oauth_configs_platform ON oauth_configs(platform);
CREATE INDEX idx_oauth_configs_environment ON oauth_configs(environment);
CREATE INDEX idx_oauth_configs_status ON oauth_configs(status);

-- 4. Trigger function to auto-update updated_at
CREATE OR REPLACE FUNCTION update_updated_at_column()
RETURNS TRIGGER AS $$
BEGIN
   NEW.updated_at = CURRENT_TIMESTAMP;
   RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trigger_update_oauth_configs_updated_at
BEFORE UPDATE ON oauth_configs
FOR EACH ROW
EXECUTE FUNCTION update_updated_at_column();

CREATE TABLE "field_permissions" (
    "id" bigserial   NOT NULL,
    "role_id" bigint   NOT NULL,
    "section_permission_id" bigint   NOT NULL,
    "field_name" varchar[]   NOT NULL,
    "can_read" boolean   NOT NULL DEFAULT false,
    "can_write" boolean   NOT NULL DEFAULT false,
    "created_by" bigint   NOT NULL,
    "created_at" timestamptz  DEFAULT now() NOT NULL,
    CONSTRAINT "pk_field_permissions" PRIMARY KEY (
        "id"
    )
);

ALTER TABLE "field_permissions" ADD CONSTRAINT "fk_field_permissions_role_id" FOREIGN KEY("role_id")
REFERENCES "roles" ("id");

ALTER TABLE "field_permissions" ADD CONSTRAINT "fk_field_permissions_section_permission_id" FOREIGN KEY("section_permission_id")
REFERENCES "section_permission" ("id");

ALTER TABLE "field_permissions" ADD CONSTRAINT "fk_field_permissions_created_by" FOREIGN KEY("created_by")
REFERENCES "users" ("id");

ALTER TABLE "field_permissions" ADD CONSTRAINT "uc_field_permissions_role_section_read_write" UNIQUE ("role_id", "section_permission_id", "can_read","can_write");

CREATE TABLE "section_fields" (
    "id" bigserial   NOT NULL,
    "section_permission_id" bigint   NOT NULL,
    "default_fields" varchar[]   NOT NULL,
    CONSTRAINT "pk_section_fields" PRIMARY KEY (
        "id"
     )
);

ALTER TABLE "section_fields" ADD CONSTRAINT "fk_section_fields_section_permission_id" FOREIGN KEY("section_permission_id")
REFERENCES "section_permission" ("id");


ALTER TABLE "section_fields" ADD CONSTRAINT "uc_section_fields_section_id" UNIQUE ("section_permission_id");

CREATE TYPE file_import_status AS ENUM ('Pending', 'Processing', 'Success', 'Failed');

CREATE TABLE "file_import" (
    "id" bigserial   NOT NULL,
    "file_url" varchar not null,
    "file_type" varchar NOT NULL,
    "report_url" varchar null,
    "company_id" bigint not null,
    "status" file_import_status not null,
    "section" bigint not null,
    "created_by" bigint   NOT NULL,
    "created_at" timestamptz  DEFAULT now() NOT NULL,
    CONSTRAINT "pk_file_import" PRIMARY KEY (
        "id"
     )
);

-- Interactions table to track user engagement
CREATE TABLE interactions (
    "id" BIGSERIAL PRIMARY KEY,

    "entity_type" BIGINT NOT NULL,     -- 'property', 'project', 'phase'
    "entity_id" BIGINT NOT NULL,

    "interaction_type" VARCHAR(50) NOT NULL, -- 'view', 'impression', 'leads', etc.

    "user_id" BIGINT,                        -- Nullable (for anonymous)
    "session_id" VARCHAR(255),               -- For tracking unique users anonymously
    "ip_address" INET,                       -- Can be used for geo lookup

    "device_type" VARCHAR(50),               -- 'mobile', 'desktop', 'tablet'
    "os" VARCHAR(100),                       -- 'iOS', 'Android', 'Windows', etc.
    "browser" VARCHAR(100),                  -- 'Chrome', 'Safari', etc.
    "location_country" VARCHAR(100),         -- Nullable
    "location_city" VARCHAR(100),            -- Nullable
    "location_region" VARCHAR(100),          -- Nullable

    "referrer_url" TEXT,                     -- Nullable
    "source" VARCHAR(100),                   -- 'homepage', 'search', 'email', etc.
    "metadata" JSONB,                        -- Optional for custom info like screen size
    "created_at" TIMESTAMPTZ DEFAULT NOW(),
    CONSTRAINT "pk_interactions" PRIMARY KEY (
        "id"
    )
);

-- Entity stats table for aggregated metrics
CREATE TABLE entity_stats (
    "id" BIGSERIAL PRIMARY KEY,
    "entity_type" BIGINT NOT NULL,     -- 'property', 'project', etc.
    "entity_id" BIGINT NOT NULL,
    "views_count" BIGINT DEFAULT 0,
    "impressions_count" BIGINT DEFAULT 0,
    "leads_count" BIGINT DEFAULT 0,
    "updated_at" TIMESTAMPTZ DEFAULT NOW(),
    "created_at" TIMESTAMPTZ DEFAULT NOW(),
    CONSTRAINT "pk_entity_stats" PRIMARY KEY (
        "id"
    )
);



ALTER TABLE "entity_stats" ADD CONSTRAINT "uc_entity_stats_entity_type_entity_id" UNIQUE("entity_type","entity_id");

CREATE INDEX idx_interactions_entity ON interactions (entity_type, entity_id);
CREATE INDEX idx_interactions_user_id ON interactions (user_id);
CREATE INDEX idx_entity_stats_entity ON entity_stats (entity_type, entity_id);
CREATE INDEX idx_interactions_created_at ON interactions (created_at);
CREATE INDEX idx_interactions_interaction_type ON interactions (interaction_type);



-- Leads Table
CREATE TABLE "leads" (
    "id" bigserial NOT NULL,
    "ref_no" varchar NOT NULL,
    "salutation" varchar,
    "lead_name" varchar,
    "email" varchar,
    "phone_number" varchar,
    "handler" bigint,
    "ex_handler" bigint,
    "campaign_name" varchar,
    "nationality" bigint,
    "preferred_contact_time" timestamptz,
    "currency" bigint,
    "min_budget" float,
    "max_budget" float,
    "annual_income" float,
    "address" varchar,
    "unit_ids" bigint[],
    "property_ids" bigint[],
    "quality_notes" varchar,
    "lead_status" lead_status NOT NULL,
    "preferred_communication_channel" lead_communication_channel,
    "angry_bird" lead_angry_bird,
    "priority" lead_priority,
    "behavior" lead_behavior,
    "source" lead_source,
    "sub_source" lead_sub_source,
    "type" lead_type,
    "tags" bigint[],
    "status" bigint NOT NULL,
    "is_created_by_lead" boolean NOT NULL DEFAULT false,
    "created_by" bigint NOT NULL,   
    "updated_by" bigint, 
    "deleted_at" timestamptz,
    "created_at" timestamptz DEFAULT now() NOT NULL,
    "updated_at" timestamptz DEFAULT now() NOT NULL,
    "companies_id" bigint NOT NULL,   
    "qa_details" varchar null,
    "status_confirmed" boolean NOT NULL DEFAULT false,
    CONSTRAINT "uq_ref_no" UNIQUE (
        "ref_no"
    ),
    CONSTRAINT "pk_leads" PRIMARY KEY ("id")
);

CREATE UNIQUE INDEX uq_leads_email
ON leads (email)
WHERE email IS NOT NULL;

CREATE UNIQUE INDEX uq_leads_phone_number
ON leads (phone_number)
WHERE phone_number IS NOT NULL;

ALTER TABLE "leads" ADD CONSTRAINT "fk_leads_created_by" 
FOREIGN KEY("created_by") REFERENCES "users" ("id");

ALTER TABLE "leads" ADD CONSTRAINT "fk_leads_updated_by" 
FOREIGN KEY("updated_by") REFERENCES "users" ("id");

ALTER TABLE "leads" ADD CONSTRAINT "fk_leads_handler" 
FOREIGN KEY("handler") REFERENCES "users" ("id");

ALTER TABLE "leads" ADD CONSTRAINT "fk_leads_ex_handler" 
FOREIGN KEY("ex_handler") REFERENCES "users" ("id");

ALTER TABLE "leads" ADD CONSTRAINT "fk_leads_nationality" 
FOREIGN KEY("nationality") REFERENCES "countries" ("id");

ALTER TABLE "leads" ADD CONSTRAINT "fk_leads_currency" 
FOREIGN KEY("currency") REFERENCES "currency" ("id");

ALTER TABLE "leads" ADD CONSTRAINT "fk_leads_companies_id"
FOREIGN KEY("companies_id") REFERENCES "companies" (id);



-- Attachments Table
CREATE TABLE "attachments" (
    "id" bigserial NOT NULL,
    "entity_type_id" bigint NOT NULL, ---> fk entities (lead or contact)
    "entity_id" bigint NOT NULL,
    "document_description" varchar not null,   --->>> proof / documents like EID and so on
    "file_urls" varchar[] not null,
    "created_by" bigint NOT NULL,
    "updated_by" bigint,
    "created_at" timestamptz DEFAULT now() NOT NULL,
    "updated_at" timestamptz DEFAULT now() NOT NULL,
    CONSTRAINT "pk_attachments" PRIMARY KEY ("id"),
    CONSTRAINT "uq_attachments" UNIQUE (
        "entity_type_id",
        "entity_id",
        "document_description"
    )
);


ALTER TABLE "attachments" ADD CONSTRAINT "fk_attachments_entity_type_id" FOREIGN KEY("entity_type_id")
REFERENCES "entity_type" ("id");

ALTER TABLE "attachments" ADD CONSTRAINT "fk_attachments_created_by" 
FOREIGN KEY("created_by") REFERENCES "users" ("id");

ALTER TABLE "attachments" ADD CONSTRAINT "fk_attachments_updated_by" 
FOREIGN KEY("updated_by") REFERENCES "users" ("id");

-- Notes Table
CREATE TABLE "notes" (
    "id" bigserial NOT NULL,
    "entity_type_id" bigint NOT NULL, ---> fk entities (lead or contact)
    "entity_id" bigint NOT NULL,

    "note_title" varchar not null,
    "file_urls" varchar[],
    "note_description" varchar not null,
    "created_by" bigint NOT NULL,
    "updated_by" bigint,
    "created_at" timestamptz DEFAULT now() NOT NULL,
    "updated_at" timestamptz DEFAULT now() NOT NULL,
    CONSTRAINT "pk_notes" PRIMARY KEY ("id")
);


ALTER TABLE "notes" ADD CONSTRAINT "fk_attachments_entity_type_id" FOREIGN KEY("entity_type_id")
REFERENCES "entity_type" ("id");

ALTER TABLE "notes" ADD CONSTRAINT "fk_notes_created_by" 
FOREIGN KEY("created_by") REFERENCES "users" ("id");


ALTER TABLE "notes" ADD CONSTRAINT "fk_notes_updated_by" 
FOREIGN KEY("updated_by") REFERENCES "users" ("id");

-- Reminders Table
CREATE TABLE "reminders" (
    "id" bigserial NOT NULL,
    "entity_type_id" bigint NOT NULL, ---> fk entities (lead or contact)
    "entity_id" bigint NOT NULL,

    "reminder_subject" varchar NOT NULL,
    "reminder_description" varchar,
    "date" timestamptz NOT NULL,
    "communication_channel" varchar[] NOT NULL,
    "handler_id" bigint[] NOT NULL,
    "created_by" bigint NOT NULL,
    "updated_by" bigint,
    "created_at" timestamptz DEFAULT now() NOT NULL,
    "updated_at" timestamptz DEFAULT now() NOT NULL,
    CONSTRAINT "pk_reminders" PRIMARY KEY ("id")
);


ALTER TABLE "reminders" ADD CONSTRAINT "fk_attachments_entity_type_id" FOREIGN KEY("entity_type_id")
REFERENCES "entity_type" ("id");

ALTER TABLE "reminders" ADD CONSTRAINT "fk_reminders_created_by" 
FOREIGN KEY("created_by") REFERENCES "users" ("id");

ALTER TABLE "reminders" ADD CONSTRAINT "fk_reminders_updated_by" 
FOREIGN KEY("updated_by") REFERENCES "users" ("id");


CREATE TYPE lead_status AS ENUM (
  'Fresh Lead',
  'Contact in Future',
  'Case Opened',
  'Contacted',
  'Junk Lead',
  'Lost Lead',
  'Pre-Qualified',
  'Interested',
  'Not Interested',
  'Wrong Number',
  'Line Busy',
  'Call Back',
  'Number not Available',
  'Language Barrier',
  'Duplicate',
  'WhatsApp Contacted',
  'No Answer',
  'Waiting',
  'High Ticket',
  'Reassigned',
  'Viewing'
);

CREATE TYPE lead_communication_channel AS ENUM (
  'WhatsApp',
  'Call',
  'Email',
  'SMS'
);

CREATE TYPE lead_angry_bird AS ENUM (
  'Don’t Call Me',
  'Don’t Text Me',
  'Both'
);

CREATE TYPE lead_priority AS ENUM (
  'High',
  'Regular',
  'Low'
);

CREATE TYPE lead_behavior AS ENUM (
  'Positive',
  'Negative',
  'Neutral'
);

CREATE TYPE lead_source AS ENUM (
  'Advertisement',
  'Cold Call',
  'Dubizzle',
  'Bayut',
  'PropertyFinder',
  'AID Website',
  'FineHome Website',
  'WhatsApp View',
  'WhatsApp Message',
  'Campaign',
  'Partner',
  'Public Relations',
  'Employee Referral',
  'Trade Show',
  'Chat',
  'External Referral',
  'Online Store',
  'X (Twitter)',
  'Sales Email Alias',
  'Seminar Partner',
  'Internal Seminar',
  'Web Download',
  'Web Research'
);

CREATE TYPE lead_sub_source AS ENUM (
  'Call',
  'SMS',
  'Email',
  'Phone View',
  'WhatsApp View',
  'WhatsApp',
  'Social Media'
);


CREATE TYPE lead_type AS ENUM (
  'Buyer',
  'Seller',
  'Tenant',
  'Investor',
  'Agent',
  'Partner',
  'Other'
);
 
 
-- Create enum type for contact types
CREATE TYPE contact_type AS ENUM (
  'Agent',
  'Owner Agent',
  'Owner',
  'Buyer',
  'Partner',
  'Tenant',
  'Investor',
  'Staff',
  'Company'
);

-- Create the company contact details table
CREATE TABLE "contacts_company" (
    "id" SERIAL PRIMARY KEY,
    "company_name" VARCHAR(255),
    "website" VARCHAR(255),
    "phone" VARCHAR(20),
    "email" VARCHAR(255),
    "country" BIGINT,
    "created_by" bigint NOT NULL,
    "created_at" timestamptz  DEFAULT now() NOT NULL,
    "updated_at" timestamptz NULL
);

-- Create the main contacts table
CREATE TABLE "contacts" (
    "id" SERIAL PRIMARY KEY,
    "status" bigint NOT NULL,
    "updated_by" bigint null,
    "ref_no" varchar NOT NULL,

    "lead_id" BIGINT NULL,
    
    "salutation" VARCHAR(20),
    "contact_name" VARCHAR(100) NOT NULL,
    "tags" bigint[],
    "contacts_company_id" INTEGER NULL REFERENCES contacts_company(id), 

    "contact_handler_id" INTEGER REFERENCES users(id), -- Assuming 'users' table
    "primary_number" VARCHAR(20) ,
    "secondary_number" VARCHAR(20),
    "whatsapp_number" VARCHAR(20),
    "email" VARCHAR(255),

    -- "description" VARCHAR,
    "date_of_birth" DATE,
    "gender" BIGINT,
    "profession" VARCHAR(100),

    "nationality" BIGINT, -- Drop down
    "language" BIGINT[],          -- Multi-select (stored as array)

    "address" VARCHAR(100),
    "postal_zip_code" VARCHAR(20),
    "social_media_link" VARCHAR,

    -- Contact metadata
    "contact_type" contact_type,
    "source" lead_source, -- Read-only after lead conversion
    "preferred_communication_channel" lead_communication_channel,
    "preferred_time_to_contact" timestamptz,

    "priority" lead_priority,
    "currency" bigint,       -- Static dropdown
    "min_budget" float,
    "max_budget" float,

    "contact_status" lead_status NOT NULL, -- Static dropdown
    "angry_bird" lead_angry_bird, -- Static dropdown
    "unit_ids" bigint[],
    "property_ids" bigint[],
    "eid_number" VARCHAR,
    "insurance_id_number" VARCHAR,
    "bank_id" bigint, -- Dropdown
    "lead_notes" TEXT,
    "created_by" bigint NOT NULL,
    "created_at" timestamptz  DEFAULT now() NOT NULL,
    "updated_at" timestamptz NULL,
    "companies_id" bigint NOT NULL 
);

CREATE UNIQUE INDEX uq_contacts_email
ON contacts (email)
WHERE email IS NOT NULL;

CREATE UNIQUE INDEX uq_contacts_primary_number
ON contacts (primary_number)
WHERE primary_number IS NOT NULL;

ALTER TABLE "contacts" ADD CONSTRAINT "fk_contacts_companies_id"
FOREIGN KEY("companies_id") REFERENCES "companies" (id);

ALTER TABLE "contacts" ADD CONSTRAINT "fk_contacts_created_by" 
FOREIGN KEY("created_by") REFERENCES "users" ("id");

ALTER TABLE "contacts" ADD CONSTRAINT "fk_leads_nationality" 
FOREIGN KEY("nationality") REFERENCES "countries" ("id");

ALTER TABLE "contacts" ADD CONSTRAINT "fk_leads_currency" 
FOREIGN KEY("currency") REFERENCES "currency" ("id");

DROP MATERIALIZED VIEW IF EXISTS property_similarity_matrix;

CREATE MATERIALIZED VIEW IF NOT EXISTS property_similarity_matrix AS
WITH similarity_matrix AS (
  SELECT
    pv1.id AS property_version_id,
    pv2.id AS similar_version_id,
    (
      (
        (CASE WHEN p1.property_type_id = p2.property_type_id THEN 1 ELSE 0 END) * 22 +
        (
        1 - ABS(
                (pv1.facts ->> 'built_up_area')::FLOAT
                - (pv2.facts ->> 'built_up_area')::FLOAT
            ) / NULLIF(
                GREATEST(
                    (pv1.facts ->> 'built_up_area')::FLOAT,
                    (pv2.facts ->> 'built_up_area')::FLOAT
                ), 0)
        ) * 20+
        (CASE WHEN pv1.category = pv2.category THEN 1 ELSE 0 END) * 15 + 
        (CASE WHEN a1.communities_id = a2.communities_id THEN 1 ELSE 0 END) * 12 +
        (CASE WHEN (pv1.facts ->> 'completion_status') = (pv2.facts ->> 'completion_status') THEN 1 ELSE 0 END) * 6 +
        (CASE WHEN (pv1.facts ->> 'furnished') = (pv2.facts ->> 'furnished') THEN 1 ELSE 0 END) * 4 +
        (CASE WHEN (pv1.facts ->> 'bedroom') = (pv2.facts ->> 'bedroom') THEN 1 ELSE 0 END) * 18 +
         (
        1 - ABS(
                (pv1.facts ->> 'price')::FLOAT
                - (pv2.facts ->> 'price')::FLOAT
            ) / NULLIF(
                GREATEST(
                    (pv1.facts ->> 'price')::FLOAT,
                    (pv2.facts ->> 'price')::FLOAT
                ), 0)
        ) * 3
        
      ) / 100.0
    ) AS similarity_score
  FROM property_versions pv1
  JOIN property p1 ON pv1.property_id = p1.id
  JOIN addresses a1 ON p1.addresses_id = a1.id

  JOIN property_versions pv2 ON pv1.id != pv2.id
  JOIN property p2 ON pv2.property_id = p2.id
  JOIN addresses a2 ON p2.addresses_id = a2.id
)
SELECT *
FROM similarity_matrix
WHERE similarity_score >= 0.3;


CREATE INDEX idx_property_versions_property_id ON property_versions(property_id);
CREATE INDEX idx_property_versions_category ON property_versions(category);
CREATE INDEX idx_pv_facts_built_up_area ON property_versions(((facts ->> 'built_up_area')));
CREATE INDEX idx_pv_facts_completion_status ON property_versions(((facts ->> 'completion_status')));
CREATE INDEX idx_pv_facts_furnished ON property_versions(((facts ->> 'furnished')));
CREATE INDEX idx_pv_facts_bedroom ON property_versions(((facts ->> 'bedroom')));
CREATE INDEX idx_pv_facts_price ON property_versions(((facts ->> 'price')));
CREATE INDEX idx_similarity_matrix_property_version_id ON property_similarity_matrix(property_version_id);
CREATE INDEX idx_property_property_type_id ON property(property_type_id);
CREATE INDEX idx_property_addresses_id ON property(addresses_id);
CREATE INDEX idx_addresses_communities_id ON addresses(communities_id);


CREATE OR REPLACE FUNCTION refresh_property_similarity_matrix()
RETURNS void AS $$
BEGIN
  REFRESH MATERIALIZED VIEW property_similarity_matrix;
END;
$$ LANGUAGE plpgsql;


CREATE MATERIALIZED VIEW phase_details_for_auto_complete AS
SELECT 
    company_profiles_phases.id AS company_profiles_phases_id,
    company_profiles_phases.company_profiles_projects_id,
    company_profiles_phases.phase_name,
    array_agg(DISTINCT property.property_name)::VARCHAR[] AS property_names,
    to_tsvector(
        'simple',
        COALESCE(company_profiles_phases.phase_name, '') || ' ' || 
        COALESCE(string_agg(DISTINCT property.property_name, ' '), '')
    ) AS search_vector
FROM company_profiles_phases
LEFT JOIN property_versions 
    ON property_versions.ref_no::text = ANY (company_profiles_phases.properties_ref_nos::text[])
LEFT JOIN property 
    ON property.id = property_versions.property_id
GROUP BY 
    company_profiles_phases.id, 
    company_profiles_phases.company_profiles_projects_id, 
    company_profiles_phases.phase_name;


REFRESH MATERIALIZED VIEW phase_details_for_auto_complete;
 
CREATE INDEX idx_phase_details_search_vector
ON phase_details_for_auto_complete
USING GIN(search_vector);

CREATE OR REPLACE FUNCTION refresh_phase_details_for_auto_complete()
RETURNS void AS $$
BEGIN
  REFRESH MATERIALIZED VIEW phase_details_for_auto_complete;
END;
$$ LANGUAGE plpgsql;


DROP MATERIALIZED VIEW IF EXISTS units_similarity_matrix;

CREATE MATERIALIZED VIEW IF NOT EXISTS units_similarity_matrix AS
WITH parsed_uv AS (
  SELECT
    uv.id,
    uv.unit_id,
    uv.type,
    (uv.facts ->> 'built_up_area')::FLOAT AS built_up_area,
    (uv.facts ->> 'completion_status') AS completion_status,
    (uv.facts ->> 'furnished') AS furnished,
    (uv.facts ->> 'bedroom') AS bedroom,
    (uv.facts ->> 'price')::FLOAT AS price
  FROM unit_versions uv
),
base AS (
  SELECT
    pu.*,
    u.unit_type_id,
    a.communities_id
  FROM parsed_uv pu
  JOIN units u ON pu.unit_id = u.id
  JOIN addresses a ON u.addresses_id = a.id
),
similarity_matrix AS (
  SELECT
    uv1.id AS unit_versions_id,
    uv2.id AS similar_version_id,
    (
      (
        (CASE WHEN uv1.unit_type_id = uv2.unit_type_id THEN 1 ELSE 0 END) * 22 +

      (1 - ABS(
                uv1.built_up_area
                - uv2.built_up_area
            ) / NULLIF(
                GREATEST(
                    uv1.built_up_area,
                    uv2.built_up_area
                ), 0)
         )* 20+

        (CASE WHEN uv1.type = uv2.type THEN 1 ELSE 0 END) * 15 +

        (CASE WHEN uv1.communities_id = uv2.communities_id THEN 1 ELSE 0 END) * 12 +

        (CASE WHEN uv1.completion_status = uv2.completion_status THEN 1 ELSE 0 END) * 6 +
        (CASE WHEN uv1.furnished = uv2.furnished THEN 1 ELSE 0 END) * 4 +
        (CASE WHEN uv1.bedroom = uv2.bedroom THEN 1 ELSE 0 END) * 18 +

        (
        1 - ABS(
                uv1.price
                - uv2.price
            ) / NULLIF(
                GREATEST(
                    uv1.price,
                    uv2.price
                ), 0)
        ) * 3
      ) / 100.0
    ) AS similarity_score
  FROM base uv1
  JOIN base uv2
    ON uv1.id != uv2.id
AND (
  uv1.communities_id = uv2.communities_id OR
  uv1.communities_id IS NULL OR
  uv2.communities_id IS NULL
)
)
SELECT *
FROM similarity_matrix
WHERE similarity_score >= 0.3;



CREATE INDEX idx_unit_versions_type ON unit_versions("type");
CREATE INDEX idx_uv_facts_built_up_area ON unit_versions(((facts ->> 'built_up_area')));
CREATE INDEX idx_uv_facts_completion_status ON unit_versions(((facts ->> 'completion_status')));
CREATE INDEX idx_uv_facts_furnished ON unit_versions(((facts ->> 'furnished')));
CREATE INDEX idx_uv_facts_bedroom ON unit_versions(((facts ->> 'bedroom')));
CREATE INDEX idx_uv_facts_price ON unit_versions(((facts ->> 'price')));
CREATE INDEX idx_similarity_matrix_unit_version_id ON units_similarity_matrix(unit_versions_id);
CREATE INDEX idx_unit_unit_type_id ON units(unit_type_id);
CREATE INDEX idx_units_addresses_id ON units(addresses_id); 


CREATE OR REPLACE FUNCTION refresh_units_similarity_matrix()
RETURNS void AS $$
BEGIN
  REFRESH MATERIALIZED VIEW units_similarity_matrix;
END;
$$ LANGUAGE plpgsql;



CREATE TABLE unit_type_variations_v2 (
    id BIGSERIAL PRIMARY KEY,
    type_name VARCHAR NOT NULL,
    property_id BIGINT REFERENCES property(id),
    property_location_id BIGINT REFERENCES properties_map_location(id),
    unit_type_id BIGINT NOT NULL REFERENCES unit_type(id),
    plan_type plan_types ,
    has_url BOOLEAN NOT NULL DEFAULT FALSE,
    file_urls VARCHAR[] NOT NULL,
    bedrooms INT, 
    bathrooms INT,
    min_price BIGINT, 
    max_price BIGINT,
    min_floor INT,
    max_floor INT,
    min_area FLOAT,
    max_area FLOAT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    created_by BIGINT NOT NULL REFERENCES users(id),
    updated_by BIGINT REFERENCES users(id)
);


CREATE TYPE plan_types AS ENUM (
  '2D',
  '3D'
);

CREATE TYPE case_type_enum AS ENUM ('Questions', 'Viewing', 'Inquiry');
CREATE TYPE priority_enum AS ENUM ('High', 'Medium', 'Low');
CREATE TYPE status_enum AS ENUM ('Opened', 'Deleted');

CREATE TABLE "case" (
    id BIGSERIAL PRIMARY KEY,
    
    reference_number VARCHAR NOT NULL, 
    
    case_type case_type_enum NOT NULL,
    case_handler BIGINT REFERENCES users(id) NOT NULL, -- foreign key
    
    entity_type INT NOT NULL,
    entity_ref_no VARCHAR NOT NULL,
    
    related_to_type INT NOT NULL,
    related_to_ref_no VARCHAR NOT NULL,

    case_title VARCHAR NOT NULL,
    assigned_to BIGINT REFERENCES users(id) NOT NULL, -- foreign key
    
    priority priority_enum DEFAULT 'Medium',
    status status_enum DEFAULT 'Opened' NOT NULL,
    
    created_at TIMESTAMP NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMP NOT NULL DEFAULT NOW(),
    
    created_by BIGINT REFERENCES users(id) NOT NULL ,
    documents_urls TEXT[],  -- array of strings

    tags BIGINT[]
);




CREATE TABLE audit_log_queue (
    id BIGSERIAL PRIMARY KEY,
    table_name TEXT NOT NULL,
    record_id BIGINT NOT NULL,
    operation TEXT NOT NULL, -- 'INSERT', 'UPDATE', 'DELETE'
    data JSONB NOT NULL,
    user_id bigint NOT NULL DEFAULT 0,
    time TIMESTAMPTZ DEFAULT now() NOT NULL,
    processed BOOLEAN DEFAULT FALSE NOT NULL,
    entity_type BIGINT NOT NULL DEFAULT 0,
    transaction_id BIGINT NOT NULL,
    record_ref_no VARCHAR NULL
);

CREATE INDEX idx_audit_log_processed ON audit_log_queue (processed);
CREATE INDEX idx_audit_log_table_record ON audit_log_queue (table_name, record_id);

CREATE OR REPLACE FUNCTION leads_audit_log_trigger() RETURNS TRIGGER 
LANGUAGE plpgsql
SECURITY DEFINER
AS $$
DECLARE
    changes JSONB := '{}'::jsonb;
    key BIGINT;
    col TEXT;
    val_old TEXT;
    val_new TEXT;
    user_id_val BIGINT;
    record_ref_no TEXT;
BEGIN
PERFORM set_config('search_path', 'public', true);  -- avoid search_path issues
    -- Get the ID from NEW or OLD
    IF TG_OP = 'INSERT' THEN
        key := NEW.id;
        user_id_val := NEW.created_by;
        record_ref_no := NEW.ref_no;
        changes := changes || jsonb_build_object('id',jsonb_build_object('old', to_jsonb(val_old),'new', to_jsonb(key)));
        changes := changes || jsonb_build_object('ref_no',jsonb_build_object('old', to_jsonb(val_old),'new', to_jsonb(NEW.ref_no)));

    ELSIF TG_OP = 'DELETE' THEN
        key := OLD.id;
        user_id_val := current_setting('app.current_user_id', true)::bigint;
        record_ref_no := OLD.ref_no;
        FOR col IN SELECT column_name FROM information_schema.columns WHERE table_name = TG_TABLE_NAME LOOP
            EXECUTE format('SELECT ($1).%I::text', col) INTO val_old USING OLD;
            EXECUTE format('SELECT ($1).%I::text', col) INTO val_new USING NEW;
            IF val_old IS DISTINCT FROM val_new THEN
                changes := changes || jsonb_build_object(
                    col,
                    jsonb_build_object(
                        'old', to_jsonb(val_old),
                        'new', to_jsonb(val_new)
                    )
                );
            END IF;
        END LOOP;
    ELSIF TG_OP = 'UPDATE' THEN
        key := NEW.id;
        user_id_val := NEW.updated_by;
        record_ref_no := OLD.ref_no;
        FOR col IN SELECT column_name FROM information_schema.columns WHERE table_name = TG_TABLE_NAME LOOP
            IF col IN ('id', 'created_at', 'updated_at') THEN CONTINUE; END IF;

            EXECUTE format('SELECT ($1).%I::text', col) INTO val_old USING OLD;
            EXECUTE format('SELECT ($1).%I::text', col) INTO val_new USING NEW;

            IF val_old IS DISTINCT FROM val_new THEN
            
                IF col IN ('handler', 'ex_handler') THEN
                    IF val_old IS NOT NULL THEN
                        SELECT CONCAT(first_name,' ',last_name)  INTO val_old FROM profiles WHERE users_id = val_old::bigint;
                    END IF;

                    IF val_new IS NOT NULL THEN
                        SELECT CONCAT(first_name,' ',last_name) INTO val_new FROM profiles WHERE users_id = val_new::bigint;
                    END IF;
                ELSEIF col = 'nationality' THEN
                    IF val_old IS NOT NULL THEN
                        SELECT country  INTO val_old FROM countries WHERE id = val_old::bigint;
                    END IF;

                    IF val_new IS NOT NULL THEN
                        SELECT country INTO val_new FROM countries WHERE id = val_new::bigint;
                    END IF;
                ELSEIF col = 'currency' THEN
                    IF val_old IS NOT NULL THEN
                        SELECT currency  INTO val_old FROM currency WHERE id = val_old::bigint;
                    END IF;

                    IF val_new IS NOT NULL THEN
                        SELECT currency INTO val_new FROM currency WHERE id = val_new::bigint;
                    END IF;
                ELSEIF col = 'companies_id' THEN
                    IF val_old IS NOT NULL THEN
                        SELECT company_name  INTO val_old FROM companies WHERE id = val_old::bigint;
                    END IF;

                    IF val_new IS NOT NULL THEN
                        SELECT company_name INTO val_new FROM companies WHERE id = val_new::bigint;
                    END IF;
                ELSEIF col = 'unit_ids' THEN
                    IF val_old IS NOT NULL AND val_old <> '{}' THEN
                        SELECT string_agg(ref_no, ', ')
                        INTO val_old
                        FROM unit_versions
                        WHERE id = ANY (NULLIF(val_old, '{}')::bigint[]);
                    END IF;

                    IF val_new IS NOT NULL AND val_new <> '{}' THEN
                        SELECT string_agg(ref_no, ', ')
                        INTO val_new
                        FROM unit_versions
                        WHERE id = ANY (NULLIF(val_new, '{}')::bigint[]);
                    END IF;
                ELSEIF col = 'property_ids' THEN
                    IF val_old IS NOT NULL AND val_old <> '{}' THEN
                        SELECT string_agg(ref_no, ', ')
                        INTO val_old
                        FROM property_versions
                        WHERE id = ANY (NULLIF(val_old, '{}')::bigint[]);
                    END IF;

                    IF val_new IS NOT NULL AND val_new <> '{}' THEN
                        SELECT string_agg(ref_no, ', ')
                        INTO val_new
                        FROM property_versions
                        WHERE id = ANY (NULLIF(val_new, '{}')::bigint[]);
                    END IF;
                ELSEIF col = 'tags' THEN
                    IF val_old IS NOT NULL AND val_old <> '{}' THEN
                        SELECT string_agg(tag_name, ', ')
                        INTO val_old
                        FROM global_tagging
                        WHERE id = ANY (NULLIF(val_old, '{}')::bigint[]);
                    END IF;

                    IF val_new IS NOT NULL AND val_new <> '{}' THEN
                        SELECT string_agg(tag_name, ', ')
                        INTO val_new
                        FROM global_tagging
                        WHERE id = ANY (NULLIF(val_new, '{}')::bigint[]);
                    END IF;
                END IF;

                changes := changes || jsonb_build_object(
                    col,
                    jsonb_build_object(
                        'old', to_jsonb(val_old),
                        'new', to_jsonb(val_new)
                    )
                );
            END IF;
        END LOOP;
    END IF;

    IF array_length(ARRAY(SELECT jsonb_object_keys(changes)), 1) > 0 THEN
        INSERT INTO audit_log_queue (table_name, entity_type, record_id, operation, data, user_id,record_ref_no)
        VALUES (
            TG_TABLE_NAME,
            25, -- lead entity type
            key,
            TG_OP,
            changes,
            user_id_val,
            record_ref_no
        );
    END IF;

    -- Return proper row
    IF TG_OP = 'INSERT' THEN
        RETURN NEW;
    ELSIF TG_OP = 'UPDATE' THEN
        RETURN NEW;
    ELSIF TG_OP = 'DELETE' THEN
        RETURN OLD;
    END IF;
END;
$$;


CREATE TRIGGER trg_leads_audit
AFTER INSERT OR UPDATE OR DELETE ON leads
FOR EACH ROW EXECUTE FUNCTION leads_audit_log_trigger();


CREATE OR REPLACE FUNCTION check_created_by_updated_by_not_null_general()
RETURNS trigger
LANGUAGE plpgsql
AS $$
DECLARE
    has_updated_by BOOLEAN;
    has_created_by BOOLEAN;
BEGIN
    IF TG_OP = 'UPDATE' THEN
        -- Check if 'updated_by' column exists in the table
        SELECT EXISTS (
            SELECT 1 FROM information_schema.columns
            WHERE table_name = TG_TABLE_NAME
              AND column_name = 'updated_by'
        ) INTO has_updated_by;

        IF has_updated_by THEN
            EXECUTE format('SELECT ($1).%I IS NULL', 'updated_by') INTO has_updated_by USING NEW;
            IF has_updated_by THEN
                RAISE EXCEPTION 'Update rejected: updated_by cannot be NULL on table %', TG_TABLE_NAME;
            END IF;
        END IF;

    ELSIF TG_OP = 'INSERT' THEN
        -- Check if 'created_by' column exists in the table
        SELECT EXISTS (
            SELECT 1 FROM information_schema.columns
            WHERE table_name = TG_TABLE_NAME
              AND column_name = 'created_by'
        ) INTO has_created_by;

        IF has_created_by THEN
            EXECUTE format('SELECT ($1).%I IS NULL', 'created_by') INTO has_created_by USING NEW;
            IF has_created_by THEN
                RAISE EXCEPTION 'Insert rejected: created_by cannot be NULL on table %', TG_TABLE_NAME;
            END IF;
        END IF;
    END IF;

    RETURN NEW;
END;
$$;

CREATE TRIGGER trg_check_created_by_updated_by
BEFORE INSERT OR UPDATE ON leads
FOR EACH ROW
EXECUTE FUNCTION check_created_by_updated_by_not_null_general();


CREATE TRIGGER trg_check_created_by_updated_by
BEFORE INSERT OR UPDATE ON contacts
FOR EACH ROW
EXECUTE FUNCTION check_created_by_updated_by_not_null_general();

CREATE OR REPLACE FUNCTION set_user_context_from_username(user_name text, entity_type bigint)
RETURNS VOID AS $$
DECLARE
    uid bigint;
BEGIN
    SELECT id INTO uid FROM users WHERE users.username = user_name;
    PERFORM set_config('app.current_user_id', uid::text, true);
    PERFORM set_config('app.entity_type',entity_type::text, true);
END;
$$ LANGUAGE plpgsql;



ALTER TABLE global_tagging
ADD CONSTRAINT fk_global_tagging_company
FOREIGN KEY (company_id) REFERENCES companies(id);

CREATE TYPE call_type_enum AS ENUM ('Outbound', 'Inbound', 'Missed');
CREATE TYPE call_status_enum AS ENUM ('Scheduled', 'Completed', 'Overdue', 'Cancelled', 'Missed');
CREATE TYPE purpose_enum AS ENUM ('Prospecting', 'Administrative', 'Negotiation', 'Demo', 'Project', 'Desk');
CREATE TYPE listening_status_enum AS ENUM ('Listened', 'Not Listened');
CREATE TYPE outcome_result_enum AS ENUM (
    'Interested',
    'Not Interested',
    'No Response Busy',
    'Requested More Info',
    'Requested Callback',
    'Invalid Number'
);
CREATE TYPE sentiment_enum AS ENUM ('Positive', 'Negative', 'Neutral', 'None');

CREATE TYPE reminder_enum AS ENUM (
    'None',
    '5 minutes before',
    '10 minutes before',
    '15 minutes before',
    '30 minutes before'
);

CREATE TABLE "calls" (
    "id" BIGSERIAL PRIMARY KEY,
    "ref_no" VARCHAR NOT NULL,
    "reminder" reminder_enum DEFAULT 'None',
    "tags" BIGINT[],
    "status" BIGINT NOT NULL,
    "from_number" VARCHAR(50),
    "to_number" VARCHAR(50),
    "call_type" call_type_enum NOT NULL,
    "call_status" call_status_enum NULL,
    "call_start_time" timestamptz NULL,
    "call_duration" VARCHAR,
    "call_handler_id" BIGINT NOT NULL,
    "subject" TEXT,   -- for call-type: miss call
    "purpose" purpose_enum,
    "agenda" TEXT,
    "listening_status" listening_status_enum,
    "out_flag" BOOLEAN DEFAULT FALSE,
    "in_flag" BOOLEAN DEFAULT FALSE,
    "outcome_result" outcome_result_enum,
    "outcome_description" TEXT,
    "outcome_summary" TEXT,
    "sentiment_in" sentiment_enum,
    "sentiment_out" sentiment_enum,
    "voice_recording_url" VARCHAR,
    "telephony_external_id" VARCHAR(255),
    "created_by" BIGINT NOT NULL,
    "updated_by" BIGINT,
    "is_scheduled" BOOLEAN DEFAULT FALSE,
    "companies_id" BIGINT NOT NULL,
    "created_at" timestamptz DEFAULT now() NOT NULL,
    "updated_at" timestamptz DEFAULT now() NOT NULL
);

ALTER TABLE "calls" ADD CONSTRAINT "fk_calls_call_handler_id" 
FOREIGN KEY("call_handler_id") REFERENCES "users" ("id");

ALTER TABLE "calls" ADD CONSTRAINT "fk_calls_created_by" 
FOREIGN KEY("created_by") REFERENCES "users" ("id");

ALTER TABLE "calls" ADD CONSTRAINT "fk_calls_updated_by" 
FOREIGN KEY("updated_by") REFERENCES "users" ("id");




-- =============================================================================
-- FULL GENERIC AUDIT TRIGGER FOR PROJECTS (VALUES ONLY)
-- =============================================================================

-- STEP 1: Create metadata table for FK lookups
CREATE TABLE IF NOT EXISTS audit_column_lookup_config (
    id BIGSERIAL PRIMARY KEY,
    source_table_name TEXT NOT NULL,         
    source_column_name TEXT NOT NULL,        
    lookup_table_name TEXT NOT NULL,         
    lookup_id_column TEXT NOT NULL,          
    lookup_value_column TEXT NOT NULL,       
    is_array BOOLEAN DEFAULT FALSE NOT NULL, 
    UNIQUE (source_table_name, source_column_name)
);

-- STEP 2: Populate configuration for PROJECTS
INSERT INTO audit_column_lookup_config
    (source_table_name, source_column_name, lookup_table_name, lookup_id_column, lookup_value_column, is_array)
VALUES
    ('projects', 'addresses_id', 'addresses', 'id', 'countries_id', FALSE),
    ('projects', 'developer_companies_id', 'companies', 'id', 'company_name', FALSE),
    ('projects', 'countries_id', 'countries', 'id', 'country', FALSE),
    ('projects', 'users_id', 'profiles', 'users_id', E'CONCAT(first_name, '' '', last_name)', FALSE)
ON CONFLICT (source_table_name, source_column_name) DO NOTHING;

-- =============================================================================
-- FULL GENERIC AUDIT TRIGGER (VALUES ONLY, user_id)
-- =============================================================================

CREATE OR REPLACE FUNCTION generic_audit_log_trigger()
 RETURNS trigger
 LANGUAGE plpgsql
 SECURITY DEFINER
AS $function$
DECLARE
    entity_type_val BIGINT;
    changes JSONB := '{}'::jsonb;
    key BIGINT;
    col TEXT;
    val_old TEXT;
    val_new TEXT;
    user_id_val BIGINT;
    record_ref_no TEXT;
    lookup_config RECORD;
BEGIN
    -- Set search path
    PERFORM set_config('search_path', 'public', true);

    -- Determine PK, user_id, and ref number
    IF TG_OP = 'INSERT' THEN
        key := NEW.id;
        entity_type_val := COALESCE(current_setting('app.entity_type', true)::bigint, 1);
        -- Try 'created_by' column or fallback to session variable or default
        BEGIN
            EXECUTE format('SELECT ($1).%I', 'created_by') INTO user_id_val USING NEW;
        EXCEPTION WHEN undefined_column THEN
            user_id_val := COALESCE(current_setting('app.current_user_id', true)::bigint, 1);
        END;
        -- Try ref_number
        BEGIN
            EXECUTE format('SELECT ($1).%I', 'ref_number') INTO record_ref_no USING NEW;
        EXCEPTION WHEN undefined_column THEN
            record_ref_no := NULL;
        END;

    ELSIF TG_OP = 'UPDATE' THEN
        key := NEW.id;
        user_id_val := COALESCE(current_setting('app.current_user_id', true)::bigint, 1);
        entity_type_val := COALESCE(current_setting('app.entity_type', true)::bigint, 1);
        BEGIN
            EXECUTE format('SELECT ($1).%I', 'ref_number') INTO record_ref_no USING OLD;
        EXCEPTION WHEN undefined_column THEN
            record_ref_no := NULL;
        END;

    ELSIF TG_OP = 'DELETE' THEN
        key := OLD.id;
        user_id_val := COALESCE(current_setting('app.current_user_id', true)::bigint, 1);
        entity_type_val := COALESCE(current_setting('app.entity_type', true)::bigint, 1);
        BEGIN
            EXECUTE format('SELECT ($1).%I', 'ref_number') INTO record_ref_no USING OLD;
        EXCEPTION WHEN undefined_column THEN
            record_ref_no := NULL;
        END;
    END IF;

    -- Loop through all columns of the table
    FOR col IN
        SELECT column_name
        FROM information_schema.columns
        WHERE table_name = TG_TABLE_NAME AND table_schema = TG_TABLE_SCHEMA
    LOOP
        -- Skip uninteresting columns
        IF col IN ('id','created_at','updated_at','created_by','updated_by','refreshed_at','deleted_at','slug') THEN
            CONTINUE;
        END IF;

        val_old := NULL;
        val_new := NULL;

        IF TG_OP = 'UPDATE' THEN
            EXECUTE format('SELECT ($1).%I::text', col) INTO val_old USING OLD;
            EXECUTE format('SELECT ($1).%I::text', col) INTO val_new USING NEW;
        ELSIF TG_OP = 'DELETE' THEN
            EXECUTE format('SELECT ($1).%I::text', col) INTO val_old USING OLD;
        ELSIF TG_OP = 'INSERT' THEN
            EXECUTE format('SELECT ($1).%I::text', col) INTO val_new USING NEW;
        END IF;

        -- Only process if changed
        IF val_old IS DISTINCT FROM val_new THEN
            -- Lookup config for FK columns
            SELECT * INTO lookup_config
            FROM audit_column_lookup_config
            WHERE source_table_name = TG_TABLE_NAME AND source_column_name = col;

            IF FOUND THEN
                -- Array FK
                IF lookup_config.is_array THEN
                    IF val_old IS NOT NULL AND val_old <> '{}' THEN
                        EXECUTE format(
                            'SELECT string_agg(%I, '', '') FROM %I WHERE %I = ANY (%L::bigint[])',
                            lookup_config.lookup_value_column, lookup_config.lookup_table_name,
                            lookup_config.lookup_id_column, val_old
                        ) INTO val_old;
                    END IF;
                    IF val_new IS NOT NULL AND val_new <> '{}' THEN
                        EXECUTE format(
                            'SELECT string_agg(%I, '', '') FROM %I WHERE %I = ANY (%L::bigint[])',
                            lookup_config.lookup_value_column, lookup_config.lookup_table_name,
                            lookup_config.lookup_id_column, val_new
                        ) INTO val_new;
                    END IF;

                -- Single FK
                ELSE
                    IF val_old IS NOT NULL THEN
                        EXECUTE format(
                            'SELECT %s::text FROM %I WHERE %I = %L::bigint',
                            lookup_config.lookup_value_column, lookup_config.lookup_table_name,
                            lookup_config.lookup_id_column, val_old
                        ) INTO val_old;
                    END IF;
                    IF val_new IS NOT NULL THEN
                        EXECUTE format(
                            'SELECT %s::text FROM %I WHERE %I = %L::bigint',
                            lookup_config.lookup_value_column, lookup_config.lookup_table_name,
                            lookup_config.lookup_id_column, val_new
                        ) INTO val_new;
                    END IF;
                END IF;
            END IF;

            -- Add to changes JSONB
            changes := changes || jsonb_build_object(
                col,
                jsonb_build_object('old', to_jsonb(val_old), 'new', to_jsonb(val_new))::jsonb
            )::jsonb;
        END IF;
    END LOOP;

    -- Insert into audit log queue if any changes exist
    IF changes::text <> '{}' THEN
        INSERT INTO audit_log_queue (
            table_name, entity_type, record_id, operation, data, user_id, record_ref_no, transaction_id
        )
        VALUES (
            TG_TABLE_NAME,
            entity_type_val,
            key,
            TG_OP,
            changes,
            user_id_val,
            record_ref_no,
            txid_current()   -- <-- Transaction ID her
        );
    END IF;

    -- Return appropriate row
    IF TG_OP = 'DELETE' THEN
        RETURN OLD;
    ELSE
        RETURN NEW;
    END IF;
END;
$function$;


-- =============================================================================
-- Attach to PROJECTS table 
-- =============================================================================
-- DROP TRIGGER IF EXISTS trg_projects_audit_generic ON projects;

CREATE TRIGGER trg_projects_audit_generic
AFTER INSERT OR UPDATE OR DELETE ON projects
FOR EACH ROW EXECUTE FUNCTION generic_audit_log_trigger();


-- DROP TRIGGER IF EXISTS trg_addresses_audit_generic ON addresses;

CREATE TRIGGER trg_addresses_audit_generic
AFTER INSERT OR UPDATE OR DELETE ON addresses
FOR EACH ROW EXECUTE FUNCTION generic_audit_log_trigger();

-- mappings for contacts FKs
INSERT INTO audit_column_lookup_config (
    source_table_name, source_column_name,
    lookup_table_name, lookup_id_column, lookup_value_column, is_array
) VALUES
('contacts', 'contact_handler_id', 'profiles', 'users_id', 'first_name', false),
('contacts', 'contacts_company_id', 'contacts_company', 'id', 'company_name', false),
('contacts', 'nationality', 'countries', 'id', 'country', false),
('contacts', 'currency', 'currency', 'id', 'currency', false),
('contacts', 'companies_id', 'companies', 'id', 'company_name', false),
('contacts', 'bank_id', 'bank_listing', 'id', 'name', false),
('contacts', 'unit_ids', 'unit_versions', 'id', 'ref_no', true),
('contacts', 'property_ids', 'property_versions', 'id', 'ref_no', true),
('contacts', 'tags', 'global_tagging', 'id', 'tag_name', true);

-- DROP TRIGGER IF EXISTS trg_contacts_audit_generic ON contacts;

CREATE TRIGGER trg_contacts_audit_generic
AFTER INSERT OR UPDATE OR DELETE ON contacts
FOR EACH ROW EXECUTE FUNCTION generic_audit_log_trigger();

-- mappings for contacts FKs
INSERT INTO audit_column_lookup_config (
    source_table_name, source_column_name,
    lookup_table_name, lookup_id_column, lookup_value_column, is_array
) VALUES
('calls', 'call_handler_id', 'profiles', 'users_id', 'first_name', false),
('calls', 'tags', 'global_tagging', 'id', 'tag_name', true);


-- -- calls
DROP TRIGGER IF EXISTS trg_calls_audit ON calls;
DROP FUNCTION IF EXISTS calls_audit_log_trigger();

-- DROP TRIGGER IF EXISTS trg_calls_audit_generic ON calls;

CREATE TRIGGER trg_calls_audit_generic
AFTER INSERT OR UPDATE OR DELETE ON calls
FOR EACH ROW EXECUTE FUNCTION generic_audit_log_trigger();

-- =========================================================
-- ENUMS
-- =========================================================
CREATE TYPE deal_stage AS ENUM (
    'Qualification',
    'Value Proposition',
    'Proposal Price Quote',
    'Negotiation Review',
    'Closed Won',
    'Closed Lost'
);

CREATE TYPE reason_for_lost AS ENUM (
    'Expectation Mismatch',
    'Price',
    'Unqualified Customer',
    'Lack of Response',
    'Missing Follow Ups',
    'Wrong Target',
    'Competition',
    'Future Interest',
    'Other'
);

-- =========================================================
-- DEALS TABLE
-- =========================================================
CREATE TABLE deals (
    id BIGSERIAL PRIMARY KEY,
    deal_ref_no TEXT NOT NULL,
    related_to TEXT NOT NULL,
    companies_id BIGINT NOT NULL,
    status BIGINT NOT NULL,
    tags BIGINT[],
    deal_handler_id BIGINT REFERENCES users(id), -- assuming users table
    deal_name TEXT NOT NULL,
    amount NUMERIC(15,2),
    closing_date timestamptz,

    -- Stage & Reason for Lost
    stage deal_stage NOT NULL,
    reason_for_lost reason_for_lost,

    -- Probability (readonly in app, derived from stage)
    probability INTEGER CHECK (probability >= 0 AND probability <= 100),

    expected_revenue NUMERIC(15,2),
    description TEXT,

    reference_number TEXT NOT NULL,
    bedrooms TEXT,
    price NUMERIC(15,2),
    category INT,
    completion_status INT,
    deleted_by BIGINT NULL,
    updated_by BIGINT NULL,
    deleted_at TIMESTAMP NULL,
    created_at TIMESTAMP DEFAULT now(),
    updated_at TIMESTAMP DEFAULT now()
);

-- =========================================================
-- TRIGGER: Auto set probability based on stage
-- =========================================================
CREATE OR REPLACE FUNCTION set_probability_by_stage()
RETURNS TRIGGER AS $$
BEGIN
    CASE NEW.stage
        WHEN 'Qualification' THEN NEW.probability := 10;
        WHEN 'Value Proposition' THEN NEW.probability := 40;
        WHEN 'Proposal Price Quote' THEN NEW.probability := 75;
        WHEN 'Negotiation Review' THEN NEW.probability := 90;
        WHEN 'Closed Won' THEN NEW.probability := 100;
        WHEN 'Closed Lost' THEN NEW.probability := 0;
    END CASE;

    -- Require reason_for_lost if stage is Closed_Lost
    IF NEW.stage = 'Closed Lost' AND NEW.reason_for_lost IS NULL THEN
        RAISE EXCEPTION 'reason_for_lost is required when stage is Closed Lost';
    END IF;

    RETURN NEW;
END;
$$ LANGUAGE plpgsql;


CREATE TRIGGER trg_set_probability
BEFORE INSERT OR UPDATE ON deals
FOR EACH ROW
EXECUTE FUNCTION set_probability_by_stage();

-- NETWORK SECTION 
CREATE TYPE connection_request_status AS ENUM (
    'Pending',      -- 1
    'Accepted',     -- 2
    'Declined',     -- 3
    'Cancelled'     -- 4
);

CREATE TABLE "connection_requests" (
    "id" bigserial NOT NULL,
    "requester_company_id" bigint NOT NULL,
    "requested_company_id" bigint NOT NULL,
    "status" connection_request_status NOT NULL DEFAULT 'Pending',
    "message" VARCHAR NULL, 
    
    "created_by" bigint NOT NULL, -- User who initiated the request
    "responded_by" bigint NULL, -- User who responded to the request
    
    "requested_at" timestamptz DEFAULT now() NOT NULL,
    "accepted_at" timestamptz NULL,
    "updated_at" timestamptz DEFAULT now() NOT NULL,
    
    CONSTRAINT "pk_connection_requests" PRIMARY KEY ("id"),
    CONSTRAINT "fk_connection_requests_requester" FOREIGN KEY ("requester_company_id") 
        REFERENCES "companies" ("id") ON DELETE CASCADE,
    CONSTRAINT "fk_connection_requests_requested" FOREIGN KEY ("requested_company_id") 
        REFERENCES "companies" ("id") ON DELETE CASCADE,
    CONSTRAINT "uc_connection_requests_unique" UNIQUE ("requester_company_id", "requested_company_id"),
    CONSTRAINT "fk_created_by" FOREIGN KEY ("created_by") REFERENCES users("id"),
    CONSTRAINT "fk_responded_by" FOREIGN KEY ("responded_by") REFERENCES users("id")
);


CREATE TRIGGER trg_connection_requests_audit_generic
AFTER INSERT OR UPDATE OR DELETE ON connection_requests
FOR EACH ROW EXECUTE FUNCTION generic_audit_log_trigger();
 
INSERT INTO audit_column_lookup_config (
source_table_name, source_column_name,
lookup_table_name, lookup_id_column, lookup_value_column, is_array
) VALUES
('connection_requests', 'requester_company_id','companies', 'id','company_name', false),
('connection_requests', 'requested_company_id','companies', 'id','company_name', false),
('connection_requests', 'created_by','profiles', 'users_id','first_name', false),
('connection_requests', 'responded_by','profiles', 'users_id','first_name', false);

CREATE TABLE "sections" (
    "id" bigserial NOT NULL,
    "name" VARCHAR(100) NOT NULL,
    "description" TEXT,
    "is_public" BOOLEAN DEFAULT FALSE, -- TRUE = public to all users, FALSE = private/hierarchical
    "created_at" timestamptz DEFAULT now() NOT NULL,
    "updated_at" timestamptz DEFAULT now() NOT NULL,

    CONSTRAINT "pk_sections" PRIMARY KEY ("id")
);

CREATE TABLE "company_section_permissions" (
    "id" bigserial NOT NULL,
    "company_id" INT NOT NULL,
    "section_id" INT NOT NULL,
    "can_read" BOOLEAN DEFAULT FALSE,
    "can_write" BOOLEAN DEFAULT FALSE,
    "can_delete" BOOLEAN DEFAULT FALSE,
    "created_at" timestamptz DEFAULT now() NOT NULL,


    CONSTRAINT "pk_company_section_permissions" PRIMARY KEY ("id"),
    FOREIGN KEY ("company_id") REFERENCES "companies"("id") ON DELETE CASCADE,
    FOREIGN KEY ("section_id") REFERENCES "sections"("id") ON DELETE CASCADE,
    CONSTRAINT  "uc_company_api_keys_sections" UNIQUE ("company_id", "section_id")
);

CREATE TRIGGER trg_company_section_permissions_audit_generic
AFTER INSERT OR UPDATE OR DELETE ON company_section_permissions
FOR EACH ROW EXECUTE FUNCTION generic_audit_log_trigger();
 
INSERT INTO audit_column_lookup_config (
source_table_name, source_column_name,
lookup_table_name, lookup_id_column, lookup_value_column, is_array
) VALUES
('company_section_permissions', 'company_id','companies', 'id','company_name', false),
('company_section_permissions', 'section_id','sections', 'id','name', false);


CREATE TRIGGER trg_countries_audit_generic
AFTER INSERT OR UPDATE OR DELETE ON countries
FOR EACH ROW EXECUTE FUNCTION generic_audit_log_trigger();


CREATE TRIGGER trg_states_audit_generic
AFTER INSERT OR UPDATE OR DELETE ON states
FOR EACH ROW EXECUTE FUNCTION generic_audit_log_trigger();
 
INSERT INTO audit_column_lookup_config (
source_table_name, source_column_name,
lookup_table_name, lookup_id_column, lookup_value_column, is_array
) VALUES
('states', 'countries_id','countries', 'id','country', false);


CREATE TRIGGER trg_cities_audit_generic
AFTER INSERT OR UPDATE OR DELETE ON cities
FOR EACH ROW EXECUTE FUNCTION generic_audit_log_trigger();
 
INSERT INTO audit_column_lookup_config (
source_table_name, source_column_name,
lookup_table_name, lookup_id_column, lookup_value_column, is_array
) VALUES
('cities', 'states_id','states', 'id','state', false);

CREATE TRIGGER trg_communities_audit_generic
AFTER INSERT OR UPDATE OR DELETE ON communities
FOR EACH ROW EXECUTE FUNCTION generic_audit_log_trigger();
 
INSERT INTO audit_column_lookup_config (
source_table_name, source_column_name,
lookup_table_name, lookup_id_column, lookup_value_column, is_array
) VALUES
('communities', 'cities_id','cities', 'id','city', false);

CREATE TRIGGER trg_sub_communities_audit_generic
AFTER INSERT OR UPDATE OR DELETE ON sub_communities
FOR EACH ROW EXECUTE FUNCTION generic_audit_log_trigger();
 
INSERT INTO audit_column_lookup_config (
source_table_name, source_column_name,
lookup_table_name, lookup_id_column, lookup_value_column, is_array
) VALUES
('sub_communities', 'communities_id','communities', 'id','community', false);


CREATE TYPE account_type AS ENUM ('individual', 'company');
CREATE TYPE subscription_type AS ENUM ('customer', 'partner');
CREATE TYPE account_status AS ENUM ('inactive','pending cotracting', 'freeze', 'active','cancelled');
CREATE TYPE verification_status AS ENUM ('unverified','pending legal approval','pending editing','verified','expired');
CREATE TYPE contract_status AS ENUM ('archived', 'pending financial approval', 'pending editing', 'pending signature','pending legal approval', 'pending hold approval','hold','valid','draft');
CREATE TYPE contract_type AS ENUM ('normal',  'extension', 'sub_contract', 'held');
CREATE TYPE payment_method AS ENUM ('bank_transfer', 'cash', 'cheque');
CREATE TYPE payment_status AS ENUM ('unpaid', 'paid', 'overdue','pending financial approval', 'pending editing');
CREATE TYPE payment_type AS ENUM ('topup', 'subscription');
 
 
CREATE TABLE "dashboard_account"(
    "id" bigserial NOT NULL,
    "subscription_type" subscription_type NOT NULL, -- (customer / partner )
    "account_type" account_type NOT NULL, -- (user / company )
    "account_id" bigint NOT NULL, --- fk (users table / companies table )
    "account_status" account_status  NOT NULL default 'inactive',
    "verification_status" verification_status  NOT NULL default 'unverified',
    "contract_status" contract_status  NOT NULL default 'draft',
    "payment_status" payment_status  NOT NULL default 'unpaid',
    "availble_coins" bigint not null DEFAULT 0,
 
    CONSTRAINT "pk_dashboard_account" PRIMARY KEY ("id"),
    CONSTRAINT "uc_dashboard_account" UNIQUE ("account_type","account_id")
 
);
 
 
CREATE TABLE "industries" (
    "id" bigserial NOT NULL,
    "name" varchar NOT NULL,
    "is_active" boolean  NOT NULL DEFAULT TRUE,
    "created_at" timestamptz NOT NULL DEFAULT now(),
    "updated_at" timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT "pk_industries" PRIMARY KEY ("id"),
    CONSTRAINT "uc_industries_name" UNIQUE ("name")
);
 
CREATE TABLE "coins_rates" (
    "id" bigserial NOT NULL,
    "rate" bigint NOT NULL,
    "country_id" bigint NOT NULL,
    "account_type" account_type NOT NULL,
    "subscription_type" subscription_type NOT NULL,
    "industry_id" bigint NULL,
    "is_active" boolean NOT NULL DEFAULT TRUE,
    "created_at" timestamptz  NOT NULL DEFAULT now(),
    "updated_at" timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT "pk_coins_rates" PRIMARY KEY ("id"),
    CONSTRAINT "fk_coins_rates_country" FOREIGN KEY ("country_id") REFERENCES "countries" ("id"),
    CONSTRAINT "fk_coins_rates_industry" FOREIGN KEY ("industry_id") REFERENCES "industries" ("id"),
    CONSTRAINT "uc_coins_rates_variables" UNIQUE ("country_id", "account_type","industry_id","subscription_type")
 
);

CREATE TRIGGER trg_coins_rates_audit_generic
AFTER INSERT OR UPDATE OR DELETE ON coins_rates
FOR EACH ROW EXECUTE FUNCTION generic_audit_log_trigger();
 
INSERT INTO audit_column_lookup_config (
source_table_name, source_column_name,
lookup_table_name, lookup_id_column, lookup_value_column, is_array
) VALUES
('coins_rates', 'company_id','countries', 'id','country', false),
('coins_rates', 'industry_id','industries', 'id','name', false);
 
-- Branches
CREATE TABLE "branches" (
    "id" bigserial NOT NULL,
    "company_id" bigint NOT NULL,
    "branch_name" varchar NOT NULL,
    "address_id" bigint NOT NULL,
    "is_main" boolean NOT NULL DEFAULT FALSE,
    "is_active" boolean NOT NULL DEFAULT FALSE,
    "created_at" timestamptz NOT NULL DEFAULT now(),
    "updated_at" timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT "pk_branches" PRIMARY KEY ("id"),
    CONSTRAINT "fk_branches_company" FOREIGN KEY ("company_id") REFERENCES "companies" ("id") ON DELETE CASCADE,
    CONSTRAINT "fk_branches_address" FOREIGN KEY ("address_id") REFERENCES "addresses" ("id"),
    CONSTRAINT "uc_branches_company_name" UNIQUE ("company_id", "branch_name")
);
 
CREATE TABLE "vat_percentage"(
    "id" bigserial NOT NULL,
    "country_id" bigint NOT NULL,
    "vat" float NOT NULL,
    "created_at" timestamptz NOT NULL DEFAULT now(),
    "updated_at" timestamptz NOT NULL DEFAULT now(),
 
    CONSTRAINT "pk_vat_percentage" PRIMARY KEY ("id"),
    CONSTRAINT "fk_vat_percentage_country" FOREIGN KEY ("country_id") REFERENCES "countries" ("id"),
    CONSTRAINT "uc_vat_percentage" UNIQUE ("country_id")
 );
 
-- Subscriptions (core subscription record with state machine approach)
CREATE TABLE "subscriptions" (
    "id" bigserial NOT NULL,
    "account_id" bigint NOT NULL,  -- account type being a partner
    "coins_rate_id" bigint NOT NULL,
    "current_coins_rate" float NOT NULL,
    "monthly_coins" bigint NOT NULL,
    "monthly_gift_coins" bigint NOT NULL DEFAULT 0,
    "gift_coin_expiry_days" bigint NULL,
    "discount_percentage" bigint NOT NULL DEFAULT 0,
    "frequency" varchar NOT NULL,
    "total_cost_coins" bigint NOT NULL,
    "total_payment" bigint NOT NULL,
    "vat_id" bigint NOT NULL,
    "start_date" timestamptz NOT NULL,
    "end_date" timestamptz NOT NULL,
    "status" bigint NOT NULL DEFAULT 1,
    "created_at" timestamptz  NOT NULL DEFAULT now(),
    "updated_at" timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT "pk_subscriptions" PRIMARY KEY ("id"),
    CONSTRAINT "fk_subscriptions_coins_rate" FOREIGN KEY ("coins_rate_id") REFERENCES "coins_rates" ("id"),
    CONSTRAINT "fk_subscriptions_vat_id" FOREIGN KEY ("vat_id") REFERENCES "vat_percentage" ("id")
);
 
-- Contracts (wraps subscription with business logic)
CREATE TABLE "contracts" (
    "id" bigserial NOT NULL,
    "ref_no" varchar NOT NULL,
    "account_id" bigint NOT NULL,
    "subscription_id" bigint NOT NULL,
    "parent_contract_id" bigint NULL,
    "second_party_contact_person" varchar NULL,
    "second_party_email" varchar NULL,
    "second_party_phone" varchar NULL,
 
    "contract_type" contract_type DEFAULT 'normal' NOT NULL,
    "contract_status" contract_status DEFAULT 'draft' NOT NULL,
    "contract_type_reason" text NULL,
    "contract_type_start_date" timestamptz NOT NULL,
    "contract_type_end_date" timestamptz NOT NULL,
    "archived_at" timestamptz NULL,
    "hold_period_days" bigint NULL,
 
    "contract_url" varchar NULL,
    "created_at" timestamptz  NOT NULL DEFAULT now(),
    "updated_at" timestamptz NOT NULL DEFAULT now(),
    "created_by" bigint NOT NULL,
    "updated_by" bigint NULL,
    CONSTRAINT "pk_contracts" PRIMARY KEY ("id"),
    CONSTRAINT "fk_contracts_subscription" FOREIGN KEY ("subscription_id") REFERENCES "subscriptions" ("id"),
    CONSTRAINT "fk_contracts_parent" FOREIGN KEY ("parent_contract_id") REFERENCES "contracts" ("id"),
    CONSTRAINT "uc_contracts_ref_no" UNIQUE ("ref_no"),
    CONSTRAINT "fk_contracts_account" FOREIGN KEY ("account_id") REFERENCES "dashboard_account" ("id")
);
 
-- Payments
CREATE TABLE "payments" (
    "id" bigserial NOT NULL,
    "account_id" bigint NOT NULL,
    "payment_type" payment_type NOT NULL,
    "payment_type_id" bigint NOT NULL, -- FK TO topup or subscriptions
    "coins_amount" bigint NOT NULL,
    "payment_method" payment_method NOT NULL,
    "proof_number" varchar NULL,
    "receipt_url" varchar NULL,
    "payment_status" payment_status NOT NULL,
    "rejection_reason" text NULL,
    "rejected_at" timestamptz NULL,
    "rejected_by" bigint NULL,
    "created_at" timestamptz NOT NULL DEFAULT now(),
    "updated_at" timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT "pk_payments" PRIMARY KEY ("id"),
    CONSTRAINT "fk_payments_account" FOREIGN KEY ("account_id") REFERENCES "dashboard_account" ("id"),
    CONSTRAINT "fk_payments_rejected_by" FOREIGN KEY ("rejected_by") REFERENCES "users" ("id")
 
); 
 
CREATE TABLE "topups" (
    "id" bigserial NOT NULL,
    "account_id" bigint NOT NULL,
    "coins_amount" bigint NOT NULL,
    "coins_rate_id" bigint NOT NULL,
    "total_cost" bigint NOT NULL,
    "is_active" BOOLEAN NOT NULL DEFAULT FALSE,
    "created_at" timestamptz NOT NULL DEFAULT now(),
    "updated_at" timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT "pk_topups" PRIMARY KEY ("id"),
    CONSTRAINT "fk_topups_account" FOREIGN KEY ("account_id") REFERENCES "dashboard_account" ("id"),
    CONSTRAINT "fk_topups_coins_rate" FOREIGN KEY ("coins_rate_id") REFERENCES "coins_rates" ("id")
);
 
-- ===== VERIFICATION ENUMS =====
CREATE TYPE verification_type AS ENUM ('license', 'contract', 'payment');
CREATE TYPE verification_step_type AS ENUM ('legal', 'financial', 'editing', 'signature');
CREATE TYPE verification_request_status AS ENUM ('in-progress','failed','verified');
 
CREATE TABLE "verification_request" (
    "id" bigserial NOT NULL,
    "account_id" bigint NOT NULL,  --->> company or indivisual
    "request_type" verification_type NOT NULL,
    "request_entity_id" BIGINT NOT NULL,  -->> fk ---> lic contract payment 

    "document_url" varchar not NULL,
 
    -- user that should verify this verification process
    "requested_to_type" bigint not null, --user / compnay 
    "requested_to" bigint not null, -- fk
    
    "step_type" verification_step_type NOT NULL,
    "status" verification_request_status NOT NULL,
   
    "approved_by" bigint NULL,
    "approved_at" timestamptz NULL,
   
    "rejection_reason" text NULL,
    "notes" text NULL,
   
    "created_at" timestamptz NOT NULL DEFAULT now(),
    "updated_at" timestamptz NULL,
    "created_by" bigint NOT NULL,
    "updated_by" bigint NULL,
    "completed_at" timestamptz NULL, 
    CONSTRAINT "pk_verifications" PRIMARY KEY ("id"),
    CONSTRAINT "fk_verifications_account" FOREIGN KEY ("account_id") REFERENCES "dashboard_account" ("id"),
    CONSTRAINT "fk_verification_request_created_by" FOREIGN KEY ("created_by") REFERENCES "users" ("id"),
    CONSTRAINT "fk_verification_request_updated_by" FOREIGN KEY ("updated_by") REFERENCES "users" ("id"),
    CONSTRAINT "fk_verification_request_approved_by" FOREIGN KEY ("approved_by") REFERENCES "users" ("id")
);

------------------------- just for testing purpose (remove anytime you want) start -------------------------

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

------------------- just for testing purpose  (remove anytime you want) end ---------------------------------