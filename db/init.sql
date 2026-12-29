CREATE TABLE IF NOT EXISTS customers (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    email TEXT NOT NULL UNIQUE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS suppliers (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    email TEXT NOT NULL,
    phone TEXT NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS products (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    description TEXT NOT NULL,
    price NUMERIC(12,2) NOT NULL CHECK (price >= 0),
    stock INTEGER NOT NULL DEFAULT 0 CHECK (stock >= 0),
    supplier_id INTEGER REFERENCES suppliers(id) ON DELETE SET NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS sales (
    id SERIAL PRIMARY KEY,
    customer_id INTEGER NOT NULL REFERENCES customers(id) ON DELETE RESTRICT,
    total_amount NUMERIC(12,2) NOT NULL CHECK (total_amount >= 0),
    status TEXT NOT NULL DEFAULT 'pending',
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS sale_items (
    id SERIAL PRIMARY KEY,
    sale_id INTEGER NOT NULL REFERENCES sales(id) ON DELETE CASCADE,
    product_id INTEGER NOT NULL REFERENCES products(id) ON DELETE RESTRICT,
    quantity INTEGER NOT NULL CHECK (quantity > 0),
    unit_price NUMERIC(12,2) NOT NULL CHECK (unit_price >= 0)
);

CREATE TABLE IF NOT EXISTS payments (
    id SERIAL PRIMARY KEY,
    sale_id INTEGER NOT NULL REFERENCES sales(id) ON DELETE CASCADE,
    method TEXT NOT NULL,
    amount NUMERIC(12,2) NOT NULL CHECK (amount >= 0),
    status TEXT NOT NULL DEFAULT 'pending',
    paid_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
-- Stripe API endpoint response storage (generated from Stripe OpenAPI spec v3)
-- Source: https://raw.githubusercontent.com/stripe/openapi/master/openapi/spec3.json
-- Stripe API version context: 2026-12-16.endive (current as of Stripe docs 2026)

CREATE TABLE IF NOT EXISTS stripe_api_calls (
    id BIGSERIAL PRIMARY KEY,
    resource TEXT NOT NULL,
    endpoint_name TEXT NOT NULL,
    http_method TEXT NOT NULL,
    stripe_path TEXT NOT NULL,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB,
    stripe_object_id TEXT,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE INDEX IF NOT EXISTS idx_stripe_api_calls_resource ON stripe_api_calls(resource);
CREATE INDEX IF NOT EXISTS idx_stripe_api_calls_endpoint ON stripe_api_calls(endpoint_name);
CREATE INDEX IF NOT EXISTS idx_stripe_api_calls_stripe_object_id ON stripe_api_calls(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_account (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_account_obj ON stripe_get_account(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_account_links (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_account_links_obj ON stripe_post_account_links(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_account_sessions (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_account_sessions_obj ON stripe_post_account_sessions(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_accounts (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_accounts_obj ON stripe_get_accounts(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_accounts (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_accounts_obj ON stripe_post_accounts(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_delete_accounts_account (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_delete_accounts_account_obj ON stripe_delete_accounts_account(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_accounts_account (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_accounts_account_obj ON stripe_get_accounts_account(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_accounts_account (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_accounts_account_obj ON stripe_post_accounts_account(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_accounts_account_bank_accounts (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_accounts_account_bank_accounts_obj ON stripe_post_accounts_account_bank_accounts(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_delete_accounts_account_bank_accounts_id (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_delete_accounts_account_bank_accounts_id_obj ON stripe_delete_accounts_account_bank_accounts_id(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_accounts_account_bank_accounts_id (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_accounts_account_bank_accounts_id_obj ON stripe_get_accounts_account_bank_accounts_id(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_accounts_account_bank_accounts_id (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_accounts_account_bank_accounts_id_obj ON stripe_post_accounts_account_bank_accounts_id(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_accounts_account_capabilities (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_accounts_account_capabilities_obj ON stripe_get_accounts_account_capabilities(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_accounts_account_capabilities_capability (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_accounts_account_capabilities_capabilit_obj ON stripe_get_accounts_account_capabilities_capability(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_accounts_account_capabilities_capability (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_accounts_account_capabilities_capabili_obj ON stripe_post_accounts_account_capabilities_capability(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_accounts_account_external_accounts (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_accounts_account_external_accounts_obj ON stripe_get_accounts_account_external_accounts(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_accounts_account_external_accounts (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_accounts_account_external_accounts_obj ON stripe_post_accounts_account_external_accounts(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_delete_accounts_account_external_accounts_id (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_delete_accounts_account_external_accounts_i_obj ON stripe_delete_accounts_account_external_accounts_id(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_accounts_account_external_accounts_id (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_accounts_account_external_accounts_id_obj ON stripe_get_accounts_account_external_accounts_id(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_accounts_account_external_accounts_id (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_accounts_account_external_accounts_id_obj ON stripe_post_accounts_account_external_accounts_id(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_accounts_account_login_links (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_accounts_account_login_links_obj ON stripe_post_accounts_account_login_links(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_accounts_account_people (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_accounts_account_people_obj ON stripe_get_accounts_account_people(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_accounts_account_people (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_accounts_account_people_obj ON stripe_post_accounts_account_people(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_delete_accounts_account_people_person (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_delete_accounts_account_people_person_obj ON stripe_delete_accounts_account_people_person(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_accounts_account_people_person (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_accounts_account_people_person_obj ON stripe_get_accounts_account_people_person(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_accounts_account_people_person (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_accounts_account_people_person_obj ON stripe_post_accounts_account_people_person(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_accounts_account_persons (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_accounts_account_persons_obj ON stripe_get_accounts_account_persons(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_accounts_account_persons (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_accounts_account_persons_obj ON stripe_post_accounts_account_persons(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_delete_accounts_account_persons_person (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_delete_accounts_account_persons_person_obj ON stripe_delete_accounts_account_persons_person(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_accounts_account_persons_person (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_accounts_account_persons_person_obj ON stripe_get_accounts_account_persons_person(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_accounts_account_persons_person (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_accounts_account_persons_person_obj ON stripe_post_accounts_account_persons_person(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_accounts_account_reject (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_accounts_account_reject_obj ON stripe_post_accounts_account_reject(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_accounts_account_unreject (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_accounts_account_unreject_obj ON stripe_post_accounts_account_unreject(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_apple_pay_domains (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_apple_pay_domains_obj ON stripe_get_apple_pay_domains(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_apple_pay_domains (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_apple_pay_domains_obj ON stripe_post_apple_pay_domains(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_delete_apple_pay_domains_domain (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_delete_apple_pay_domains_domain_obj ON stripe_delete_apple_pay_domains_domain(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_apple_pay_domains_domain (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_apple_pay_domains_domain_obj ON stripe_get_apple_pay_domains_domain(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_application_fees (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_application_fees_obj ON stripe_get_application_fees(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_application_fees_fee_refunds_id (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_application_fees_fee_refunds_id_obj ON stripe_get_application_fees_fee_refunds_id(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_application_fees_fee_refunds_id (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_application_fees_fee_refunds_id_obj ON stripe_post_application_fees_fee_refunds_id(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_application_fees_id (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_application_fees_id_obj ON stripe_get_application_fees_id(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_application_fees_id_refund (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_application_fees_id_refund_obj ON stripe_post_application_fees_id_refund(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_application_fees_id_refunds (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_application_fees_id_refunds_obj ON stripe_get_application_fees_id_refunds(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_application_fees_id_refunds (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_application_fees_id_refunds_obj ON stripe_post_application_fees_id_refunds(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_apps_installs (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_apps_installs_obj ON stripe_get_apps_installs(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_apps_installs (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_apps_installs_obj ON stripe_post_apps_installs(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_apps_installs_id (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_apps_installs_id_obj ON stripe_get_apps_installs_id(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_apps_installs_id (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_apps_installs_id_obj ON stripe_post_apps_installs_id(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_apps_installs_id_uninstall (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_apps_installs_id_uninstall_obj ON stripe_post_apps_installs_id_uninstall(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_apps_secrets (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_apps_secrets_obj ON stripe_get_apps_secrets(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_apps_secrets (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_apps_secrets_obj ON stripe_post_apps_secrets(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_apps_secrets_delete (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_apps_secrets_delete_obj ON stripe_post_apps_secrets_delete(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_apps_secrets_find (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_apps_secrets_find_obj ON stripe_get_apps_secrets_find(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_balance (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_balance_obj ON stripe_get_balance(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_balance_history (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_balance_history_obj ON stripe_get_balance_history(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_balance_history_id (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_balance_history_id_obj ON stripe_get_balance_history_id(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_balance_settings (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_balance_settings_obj ON stripe_get_balance_settings(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_balance_settings (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_balance_settings_obj ON stripe_post_balance_settings(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_balance_transactions (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_balance_transactions_obj ON stripe_get_balance_transactions(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_balance_transactions_id (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_balance_transactions_id_obj ON stripe_get_balance_transactions_id(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_billing_alerts (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_billing_alerts_obj ON stripe_get_billing_alerts(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_billing_alerts (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_billing_alerts_obj ON stripe_post_billing_alerts(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_billing_alerts_id (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_billing_alerts_id_obj ON stripe_get_billing_alerts_id(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_billing_alerts_id_activate (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_billing_alerts_id_activate_obj ON stripe_post_billing_alerts_id_activate(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_billing_alerts_id_archive (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_billing_alerts_id_archive_obj ON stripe_post_billing_alerts_id_archive(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_billing_alerts_id_deactivate (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_billing_alerts_id_deactivate_obj ON stripe_post_billing_alerts_id_deactivate(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_billing_credit_balance_summary (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_billing_credit_balance_summary_obj ON stripe_get_billing_credit_balance_summary(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_billing_credit_balance_transactions (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_billing_credit_balance_transactions_obj ON stripe_get_billing_credit_balance_transactions(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_billing_credit_balance_transactions_id (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_billing_credit_balance_transactions_id_obj ON stripe_get_billing_credit_balance_transactions_id(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_billing_credit_grants (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_billing_credit_grants_obj ON stripe_get_billing_credit_grants(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_billing_credit_grants (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_billing_credit_grants_obj ON stripe_post_billing_credit_grants(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_billing_credit_grants_id (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_billing_credit_grants_id_obj ON stripe_get_billing_credit_grants_id(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_billing_credit_grants_id (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_billing_credit_grants_id_obj ON stripe_post_billing_credit_grants_id(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_billing_credit_grants_id_expire (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_billing_credit_grants_id_expire_obj ON stripe_post_billing_credit_grants_id_expire(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_billing_credit_grants_id_void (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_billing_credit_grants_id_void_obj ON stripe_post_billing_credit_grants_id_void(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_billing_feedback_options (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_billing_feedback_options_obj ON stripe_get_billing_feedback_options(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_billing_feedback_options (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_billing_feedback_options_obj ON stripe_post_billing_feedback_options(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_billing_feedback_options_id (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_billing_feedback_options_id_obj ON stripe_get_billing_feedback_options_id(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_billing_feedback_options_id (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_billing_feedback_options_id_obj ON stripe_post_billing_feedback_options_id(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_billing_feedback_options_id_deactivate (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_billing_feedback_options_id_deactivate_obj ON stripe_post_billing_feedback_options_id_deactivate(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_billing_meter_event_adjustments (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_billing_meter_event_adjustments_obj ON stripe_post_billing_meter_event_adjustments(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_billing_meter_events (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_billing_meter_events_obj ON stripe_post_billing_meter_events(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_billing_meters (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_billing_meters_obj ON stripe_get_billing_meters(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_billing_meters (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_billing_meters_obj ON stripe_post_billing_meters(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_billing_meters_id (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_billing_meters_id_obj ON stripe_get_billing_meters_id(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_billing_meters_id (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_billing_meters_id_obj ON stripe_post_billing_meters_id(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_billing_meters_id_deactivate (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_billing_meters_id_deactivate_obj ON stripe_post_billing_meters_id_deactivate(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_billing_meters_id_event_summaries (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_billing_meters_id_event_summaries_obj ON stripe_get_billing_meters_id_event_summaries(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_billing_meters_id_reactivate (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_billing_meters_id_reactivate_obj ON stripe_post_billing_meters_id_reactivate(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_billing_portal_configurations (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_billing_portal_configurations_obj ON stripe_get_billing_portal_configurations(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_billing_portal_configurations (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_billing_portal_configurations_obj ON stripe_post_billing_portal_configurations(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_billing_portal_configurations_configuration (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_billing_portal_configurations_configura_obj ON stripe_get_billing_portal_configurations_configuration(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_billing_portal_configurations_configuration (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_billing_portal_configurations_configur_obj ON stripe_post_billing_portal_configurations_configuration(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_billing_portal_sessions (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_billing_portal_sessions_obj ON stripe_post_billing_portal_sessions(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_charges (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_charges_obj ON stripe_get_charges(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_charges (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_charges_obj ON stripe_post_charges(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_charges_search (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_charges_search_obj ON stripe_get_charges_search(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_charges_charge (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_charges_charge_obj ON stripe_get_charges_charge(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_charges_charge (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_charges_charge_obj ON stripe_post_charges_charge(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_charges_charge_capture (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_charges_charge_capture_obj ON stripe_post_charges_charge_capture(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_charges_charge_dispute (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_charges_charge_dispute_obj ON stripe_get_charges_charge_dispute(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_charges_charge_dispute (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_charges_charge_dispute_obj ON stripe_post_charges_charge_dispute(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_charges_charge_dispute_close (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_charges_charge_dispute_close_obj ON stripe_post_charges_charge_dispute_close(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_charges_charge_refund (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_charges_charge_refund_obj ON stripe_post_charges_charge_refund(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_charges_charge_refunds (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_charges_charge_refunds_obj ON stripe_get_charges_charge_refunds(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_charges_charge_refunds (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_charges_charge_refunds_obj ON stripe_post_charges_charge_refunds(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_charges_charge_refunds_refund (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_charges_charge_refunds_refund_obj ON stripe_get_charges_charge_refunds_refund(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_charges_charge_refunds_refund (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_charges_charge_refunds_refund_obj ON stripe_post_charges_charge_refunds_refund(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_checkout_sessions (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_checkout_sessions_obj ON stripe_get_checkout_sessions(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_checkout_sessions (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_checkout_sessions_obj ON stripe_post_checkout_sessions(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_checkout_sessions_session (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_checkout_sessions_session_obj ON stripe_get_checkout_sessions_session(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_checkout_sessions_session (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_checkout_sessions_session_obj ON stripe_post_checkout_sessions_session(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_checkout_sessions_session_expire (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_checkout_sessions_session_expire_obj ON stripe_post_checkout_sessions_session_expire(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_checkout_sessions_session_line_items (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_checkout_sessions_session_line_items_obj ON stripe_get_checkout_sessions_session_line_items(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_climate_orders (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_climate_orders_obj ON stripe_get_climate_orders(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_climate_orders (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_climate_orders_obj ON stripe_post_climate_orders(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_climate_orders_order (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_climate_orders_order_obj ON stripe_get_climate_orders_order(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_climate_orders_order (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_climate_orders_order_obj ON stripe_post_climate_orders_order(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_climate_orders_order_cancel (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_climate_orders_order_cancel_obj ON stripe_post_climate_orders_order_cancel(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_climate_products (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_climate_products_obj ON stripe_get_climate_products(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_climate_products_product (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_climate_products_product_obj ON stripe_get_climate_products_product(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_climate_suppliers (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_climate_suppliers_obj ON stripe_get_climate_suppliers(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_climate_suppliers_supplier (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_climate_suppliers_supplier_obj ON stripe_get_climate_suppliers_supplier(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_confirmation_tokens_confirmation_token (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_confirmation_tokens_confirmation_token_obj ON stripe_get_confirmation_tokens_confirmation_token(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_country_specs (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_country_specs_obj ON stripe_get_country_specs(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_country_specs_country (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_country_specs_country_obj ON stripe_get_country_specs_country(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_coupons (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_coupons_obj ON stripe_get_coupons(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_coupons (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_coupons_obj ON stripe_post_coupons(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_delete_coupons_coupon (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_delete_coupons_coupon_obj ON stripe_delete_coupons_coupon(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_coupons_coupon (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_coupons_coupon_obj ON stripe_get_coupons_coupon(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_coupons_coupon (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_coupons_coupon_obj ON stripe_post_coupons_coupon(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_credit_notes (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_credit_notes_obj ON stripe_get_credit_notes(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_credit_notes (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_credit_notes_obj ON stripe_post_credit_notes(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_credit_notes_preview (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_credit_notes_preview_obj ON stripe_get_credit_notes_preview(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_credit_notes_preview_lines (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_credit_notes_preview_lines_obj ON stripe_get_credit_notes_preview_lines(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_credit_notes_credit_note_lines (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_credit_notes_credit_note_lines_obj ON stripe_get_credit_notes_credit_note_lines(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_credit_notes_id (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_credit_notes_id_obj ON stripe_get_credit_notes_id(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_credit_notes_id (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_credit_notes_id_obj ON stripe_post_credit_notes_id(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_credit_notes_id_void (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_credit_notes_id_void_obj ON stripe_post_credit_notes_id_void(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_customer_sessions (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_customer_sessions_obj ON stripe_post_customer_sessions(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_customers (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_customers_obj ON stripe_get_customers(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_customers (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_customers_obj ON stripe_post_customers(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_customers_search (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_customers_search_obj ON stripe_get_customers_search(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_delete_customers_customer (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_delete_customers_customer_obj ON stripe_delete_customers_customer(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_customers_customer (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_customers_customer_obj ON stripe_get_customers_customer(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_customers_customer (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_customers_customer_obj ON stripe_post_customers_customer(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_customers_customer_balance_transactions (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_customers_customer_balance_transactions_obj ON stripe_get_customers_customer_balance_transactions(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_customers_customer_balance_transactions (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_customers_customer_balance_transaction_obj ON stripe_post_customers_customer_balance_transactions(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_customers_customer_balance_transactions_transaction (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_customers_customer_balance_transactions_obj ON stripe_get_customers_customer_balance_transactions_transaction(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_customers_customer_balance_transactions_transaction (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_customers_customer_balance_transaction_obj ON stripe_post_customers_customer_balance_transactions_transaction(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_customers_customer_bank_accounts (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_customers_customer_bank_accounts_obj ON stripe_get_customers_customer_bank_accounts(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_customers_customer_bank_accounts (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_customers_customer_bank_accounts_obj ON stripe_post_customers_customer_bank_accounts(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_delete_customers_customer_bank_accounts_id (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_delete_customers_customer_bank_accounts_id_obj ON stripe_delete_customers_customer_bank_accounts_id(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_customers_customer_bank_accounts_id (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_customers_customer_bank_accounts_id_obj ON stripe_get_customers_customer_bank_accounts_id(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_customers_customer_bank_accounts_id (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_customers_customer_bank_accounts_id_obj ON stripe_post_customers_customer_bank_accounts_id(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_customers_customer_bank_accounts_id_verify (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_customers_customer_bank_accounts_id_ve_obj ON stripe_post_customers_customer_bank_accounts_id_verify(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_customers_customer_cards (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_customers_customer_cards_obj ON stripe_get_customers_customer_cards(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_customers_customer_cards (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_customers_customer_cards_obj ON stripe_post_customers_customer_cards(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_delete_customers_customer_cards_id (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_delete_customers_customer_cards_id_obj ON stripe_delete_customers_customer_cards_id(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_customers_customer_cards_id (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_customers_customer_cards_id_obj ON stripe_get_customers_customer_cards_id(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_customers_customer_cards_id (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_customers_customer_cards_id_obj ON stripe_post_customers_customer_cards_id(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_customers_customer_cash_balance (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_customers_customer_cash_balance_obj ON stripe_get_customers_customer_cash_balance(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_customers_customer_cash_balance (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_customers_customer_cash_balance_obj ON stripe_post_customers_customer_cash_balance(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_customers_customer_cash_balance_transactions (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_customers_customer_cash_balance_transac_obj ON stripe_get_customers_customer_cash_balance_transactions(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_customers_customer_cash_balance_transactions_transaction (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_customers_customer_cash_balance_transac_obj ON stripe_get_customers_customer_cash_balance_transactions_transaction(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_delete_customers_customer_discount (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_delete_customers_customer_discount_obj ON stripe_delete_customers_customer_discount(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_customers_customer_discount (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_customers_customer_discount_obj ON stripe_get_customers_customer_discount(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_customers_customer_funding_instructions (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_customers_customer_funding_instruction_obj ON stripe_post_customers_customer_funding_instructions(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_customers_customer_payment_methods (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_customers_customer_payment_methods_obj ON stripe_get_customers_customer_payment_methods(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_customers_customer_payment_methods_payment_method (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_customers_customer_payment_methods_paym_obj ON stripe_get_customers_customer_payment_methods_payment_method(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_customers_customer_sources (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_customers_customer_sources_obj ON stripe_get_customers_customer_sources(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_customers_customer_sources (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_customers_customer_sources_obj ON stripe_post_customers_customer_sources(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_delete_customers_customer_sources_id (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_delete_customers_customer_sources_id_obj ON stripe_delete_customers_customer_sources_id(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_customers_customer_sources_id (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_customers_customer_sources_id_obj ON stripe_get_customers_customer_sources_id(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_customers_customer_sources_id (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_customers_customer_sources_id_obj ON stripe_post_customers_customer_sources_id(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_customers_customer_sources_id_verify (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_customers_customer_sources_id_verify_obj ON stripe_post_customers_customer_sources_id_verify(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_customers_customer_subscriptions (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_customers_customer_subscriptions_obj ON stripe_get_customers_customer_subscriptions(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_customers_customer_subscriptions (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_customers_customer_subscriptions_obj ON stripe_post_customers_customer_subscriptions(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_delete_customers_customer_subscriptions_subscription_exposed (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_delete_customers_customer_subscriptions_sub_obj ON stripe_delete_customers_customer_subscriptions_subscription_exposed(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_customers_customer_subscriptions_subscription_exposed_id (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_customers_customer_subscriptions_subscr_obj ON stripe_get_customers_customer_subscriptions_subscription_exposed_id(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_customers_customer_subscriptions_subscription_exposed_i (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_customers_customer_subscriptions_subsc_obj ON stripe_post_customers_customer_subscriptions_subscription_exposed_i(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_delete_customers_customer_subscriptions_subscrip_2 (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_delete_customers_customer_subscriptions_sub_obj ON stripe_delete_customers_customer_subscriptions_subscrip_2(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_customers_customer_subscriptions_subscriptio_2 (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_customers_customer_subscriptions_subscr_obj ON stripe_get_customers_customer_subscriptions_subscriptio_2(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_customers_customer_tax_ids (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_customers_customer_tax_ids_obj ON stripe_get_customers_customer_tax_ids(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_customers_customer_tax_ids (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_customers_customer_tax_ids_obj ON stripe_post_customers_customer_tax_ids(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_delete_customers_customer_tax_ids_id (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_delete_customers_customer_tax_ids_id_obj ON stripe_delete_customers_customer_tax_ids_id(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_customers_customer_tax_ids_id (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_customers_customer_tax_ids_id_obj ON stripe_get_customers_customer_tax_ids_id(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_disputes (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_disputes_obj ON stripe_get_disputes(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_disputes_dispute (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_disputes_dispute_obj ON stripe_get_disputes_dispute(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_disputes_dispute (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_disputes_dispute_obj ON stripe_post_disputes_dispute(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_disputes_dispute_close (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_disputes_dispute_close_obj ON stripe_post_disputes_dispute_close(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_entitlements_active_entitlements (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_entitlements_active_entitlements_obj ON stripe_get_entitlements_active_entitlements(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_entitlements_active_entitlements_id (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_entitlements_active_entitlements_id_obj ON stripe_get_entitlements_active_entitlements_id(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_entitlements_features (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_entitlements_features_obj ON stripe_get_entitlements_features(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_entitlements_features (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_entitlements_features_obj ON stripe_post_entitlements_features(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_entitlements_features_id (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_entitlements_features_id_obj ON stripe_get_entitlements_features_id(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_entitlements_features_id (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_entitlements_features_id_obj ON stripe_post_entitlements_features_id(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_ephemeral_keys (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_ephemeral_keys_obj ON stripe_post_ephemeral_keys(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_delete_ephemeral_keys_key (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_delete_ephemeral_keys_key_obj ON stripe_delete_ephemeral_keys_key(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_events (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_events_obj ON stripe_get_events(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_events_id (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_events_id_obj ON stripe_get_events_id(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_exchange_rates (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_exchange_rates_obj ON stripe_get_exchange_rates(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_exchange_rates_rate_id (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_exchange_rates_rate_id_obj ON stripe_get_exchange_rates_rate_id(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_external_accounts_id (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_external_accounts_id_obj ON stripe_post_external_accounts_id(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_file_links (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_file_links_obj ON stripe_get_file_links(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_file_links (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_file_links_obj ON stripe_post_file_links(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_file_links_link (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_file_links_link_obj ON stripe_get_file_links_link(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_file_links_link (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_file_links_link_obj ON stripe_post_file_links_link(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_files (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_files_obj ON stripe_get_files(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_files (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_files_obj ON stripe_post_files(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_files_file (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_files_file_obj ON stripe_get_files_file(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_financial_connections_accounts (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_financial_connections_accounts_obj ON stripe_get_financial_connections_accounts(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_financial_connections_accounts_account (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_financial_connections_accounts_account_obj ON stripe_get_financial_connections_accounts_account(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_financial_connections_accounts_account_disconnect (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_financial_connections_accounts_account_obj ON stripe_post_financial_connections_accounts_account_disconnect(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_financial_connections_accounts_account_owners (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_financial_connections_accounts_account__obj ON stripe_get_financial_connections_accounts_account_owners(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_financial_connections_accounts_account_refresh (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_financial_connections_accounts_account_obj ON stripe_post_financial_connections_accounts_account_refresh(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_financial_connections_accounts_account_subscribe (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_financial_connections_accounts_account_obj ON stripe_post_financial_connections_accounts_account_subscribe(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_financial_connections_accounts_account_unsubscribe (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_financial_connections_accounts_account_obj ON stripe_post_financial_connections_accounts_account_unsubscribe(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_financial_connections_sessions (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_financial_connections_sessions_obj ON stripe_post_financial_connections_sessions(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_financial_connections_sessions_session (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_financial_connections_sessions_session_obj ON stripe_get_financial_connections_sessions_session(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_financial_connections_transactions (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_financial_connections_transactions_obj ON stripe_get_financial_connections_transactions(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_financial_connections_transactions_transaction (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_financial_connections_transactions_tran_obj ON stripe_get_financial_connections_transactions_transaction(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_forwarding_requests (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_forwarding_requests_obj ON stripe_get_forwarding_requests(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_forwarding_requests (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_forwarding_requests_obj ON stripe_post_forwarding_requests(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_forwarding_requests_id (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_forwarding_requests_id_obj ON stripe_get_forwarding_requests_id(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_identity_verification_reports (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_identity_verification_reports_obj ON stripe_get_identity_verification_reports(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_identity_verification_reports_report (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_identity_verification_reports_report_obj ON stripe_get_identity_verification_reports_report(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_identity_verification_sessions (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_identity_verification_sessions_obj ON stripe_get_identity_verification_sessions(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_identity_verification_sessions (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_identity_verification_sessions_obj ON stripe_post_identity_verification_sessions(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_identity_verification_sessions_session (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_identity_verification_sessions_session_obj ON stripe_get_identity_verification_sessions_session(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_identity_verification_sessions_session (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_identity_verification_sessions_session_obj ON stripe_post_identity_verification_sessions_session(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_identity_verification_sessions_session_cancel (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_identity_verification_sessions_session_obj ON stripe_post_identity_verification_sessions_session_cancel(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_identity_verification_sessions_session_redact (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_identity_verification_sessions_session_obj ON stripe_post_identity_verification_sessions_session_redact(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_invoice_payments (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_invoice_payments_obj ON stripe_get_invoice_payments(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_invoice_payments_invoice_payment (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_invoice_payments_invoice_payment_obj ON stripe_get_invoice_payments_invoice_payment(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_invoice_rendering_templates (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_invoice_rendering_templates_obj ON stripe_get_invoice_rendering_templates(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_invoice_rendering_templates_template (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_invoice_rendering_templates_template_obj ON stripe_get_invoice_rendering_templates_template(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_invoice_rendering_templates_template_archive (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_invoice_rendering_templates_template_a_obj ON stripe_post_invoice_rendering_templates_template_archive(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_invoice_rendering_templates_template_unarchive (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_invoice_rendering_templates_template_u_obj ON stripe_post_invoice_rendering_templates_template_unarchive(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_invoiceitems (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_invoiceitems_obj ON stripe_get_invoiceitems(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_invoiceitems (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_invoiceitems_obj ON stripe_post_invoiceitems(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_delete_invoiceitems_invoiceitem (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_delete_invoiceitems_invoiceitem_obj ON stripe_delete_invoiceitems_invoiceitem(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_invoiceitems_invoiceitem (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_invoiceitems_invoiceitem_obj ON stripe_get_invoiceitems_invoiceitem(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_invoiceitems_invoiceitem (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_invoiceitems_invoiceitem_obj ON stripe_post_invoiceitems_invoiceitem(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_invoices (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_invoices_obj ON stripe_get_invoices(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_invoices (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_invoices_obj ON stripe_post_invoices(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_invoices_create_preview (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_invoices_create_preview_obj ON stripe_post_invoices_create_preview(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_invoices_search (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_invoices_search_obj ON stripe_get_invoices_search(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_delete_invoices_invoice (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_delete_invoices_invoice_obj ON stripe_delete_invoices_invoice(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_invoices_invoice (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_invoices_invoice_obj ON stripe_get_invoices_invoice(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_invoices_invoice (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_invoices_invoice_obj ON stripe_post_invoices_invoice(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_invoices_invoice_add_lines (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_invoices_invoice_add_lines_obj ON stripe_post_invoices_invoice_add_lines(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_invoices_invoice_attach_payment (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_invoices_invoice_attach_payment_obj ON stripe_post_invoices_invoice_attach_payment(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_invoices_invoice_finalize (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_invoices_invoice_finalize_obj ON stripe_post_invoices_invoice_finalize(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_invoices_invoice_lines (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_invoices_invoice_lines_obj ON stripe_get_invoices_invoice_lines(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_invoices_invoice_lines_line_item_id (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_invoices_invoice_lines_line_item_id_obj ON stripe_post_invoices_invoice_lines_line_item_id(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_invoices_invoice_mark_uncollectible (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_invoices_invoice_mark_uncollectible_obj ON stripe_post_invoices_invoice_mark_uncollectible(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_invoices_invoice_pay (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_invoices_invoice_pay_obj ON stripe_post_invoices_invoice_pay(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_invoices_invoice_remove_lines (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_invoices_invoice_remove_lines_obj ON stripe_post_invoices_invoice_remove_lines(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_invoices_invoice_send (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_invoices_invoice_send_obj ON stripe_post_invoices_invoice_send(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_invoices_invoice_update_lines (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_invoices_invoice_update_lines_obj ON stripe_post_invoices_invoice_update_lines(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_invoices_invoice_void (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_invoices_invoice_void_obj ON stripe_post_invoices_invoice_void(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_issuing_authorizations (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_issuing_authorizations_obj ON stripe_get_issuing_authorizations(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_issuing_authorizations_authorization (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_issuing_authorizations_authorization_obj ON stripe_get_issuing_authorizations_authorization(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_issuing_authorizations_authorization (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_issuing_authorizations_authorization_obj ON stripe_post_issuing_authorizations_authorization(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_issuing_authorizations_authorization_approve (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_issuing_authorizations_authorization_a_obj ON stripe_post_issuing_authorizations_authorization_approve(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_issuing_authorizations_authorization_decline (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_issuing_authorizations_authorization_d_obj ON stripe_post_issuing_authorizations_authorization_decline(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_issuing_cardholders (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_issuing_cardholders_obj ON stripe_get_issuing_cardholders(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_issuing_cardholders (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_issuing_cardholders_obj ON stripe_post_issuing_cardholders(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_issuing_cardholders_cardholder (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_issuing_cardholders_cardholder_obj ON stripe_get_issuing_cardholders_cardholder(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_issuing_cardholders_cardholder (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_issuing_cardholders_cardholder_obj ON stripe_post_issuing_cardholders_cardholder(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_issuing_cards (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_issuing_cards_obj ON stripe_get_issuing_cards(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_issuing_cards (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_issuing_cards_obj ON stripe_post_issuing_cards(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_issuing_cards_card (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_issuing_cards_card_obj ON stripe_get_issuing_cards_card(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_issuing_cards_card (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_issuing_cards_card_obj ON stripe_post_issuing_cards_card(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_issuing_disputes (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_issuing_disputes_obj ON stripe_get_issuing_disputes(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_issuing_disputes (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_issuing_disputes_obj ON stripe_post_issuing_disputes(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_issuing_disputes_dispute (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_issuing_disputes_dispute_obj ON stripe_get_issuing_disputes_dispute(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_issuing_disputes_dispute (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_issuing_disputes_dispute_obj ON stripe_post_issuing_disputes_dispute(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_issuing_disputes_dispute_submit (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_issuing_disputes_dispute_submit_obj ON stripe_post_issuing_disputes_dispute_submit(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_issuing_personalization_designs (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_issuing_personalization_designs_obj ON stripe_get_issuing_personalization_designs(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_issuing_personalization_designs (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_issuing_personalization_designs_obj ON stripe_post_issuing_personalization_designs(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_issuing_personalization_designs_personalization_design (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_issuing_personalization_designs_persona_obj ON stripe_get_issuing_personalization_designs_personalization_design(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_issuing_personalization_designs_personalization_design (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_issuing_personalization_designs_person_obj ON stripe_post_issuing_personalization_designs_personalization_design(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_issuing_physical_bundles (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_issuing_physical_bundles_obj ON stripe_get_issuing_physical_bundles(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_issuing_physical_bundles_physical_bundle (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_issuing_physical_bundles_physical_bundl_obj ON stripe_get_issuing_physical_bundles_physical_bundle(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_issuing_settlements_settlement (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_issuing_settlements_settlement_obj ON stripe_get_issuing_settlements_settlement(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_issuing_settlements_settlement (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_issuing_settlements_settlement_obj ON stripe_post_issuing_settlements_settlement(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_issuing_tokens (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_issuing_tokens_obj ON stripe_get_issuing_tokens(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_issuing_tokens_token (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_issuing_tokens_token_obj ON stripe_get_issuing_tokens_token(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_issuing_tokens_token (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_issuing_tokens_token_obj ON stripe_post_issuing_tokens_token(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_issuing_transactions (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_issuing_transactions_obj ON stripe_get_issuing_transactions(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_issuing_transactions_transaction (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_issuing_transactions_transaction_obj ON stripe_get_issuing_transactions_transaction(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_issuing_transactions_transaction (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_issuing_transactions_transaction_obj ON stripe_post_issuing_transactions_transaction(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_link_account_sessions (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_link_account_sessions_obj ON stripe_post_link_account_sessions(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_link_account_sessions_session (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_link_account_sessions_session_obj ON stripe_get_link_account_sessions_session(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_linked_accounts (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_linked_accounts_obj ON stripe_get_linked_accounts(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_linked_accounts_account (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_linked_accounts_account_obj ON stripe_get_linked_accounts_account(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_linked_accounts_account_disconnect (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_linked_accounts_account_disconnect_obj ON stripe_post_linked_accounts_account_disconnect(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_linked_accounts_account_owners (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_linked_accounts_account_owners_obj ON stripe_get_linked_accounts_account_owners(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_linked_accounts_account_refresh (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_linked_accounts_account_refresh_obj ON stripe_post_linked_accounts_account_refresh(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_mandates_mandate (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_mandates_mandate_obj ON stripe_get_mandates_mandate(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_payment_attempt_records (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_payment_attempt_records_obj ON stripe_get_payment_attempt_records(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_payment_attempt_records_id (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_payment_attempt_records_id_obj ON stripe_get_payment_attempt_records_id(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_payment_intents (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_payment_intents_obj ON stripe_get_payment_intents(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_payment_intents (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_payment_intents_obj ON stripe_post_payment_intents(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_payment_intents_search (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_payment_intents_search_obj ON stripe_get_payment_intents_search(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_payment_intents_intent (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_payment_intents_intent_obj ON stripe_get_payment_intents_intent(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_payment_intents_intent (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_payment_intents_intent_obj ON stripe_post_payment_intents_intent(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_payment_intents_intent_amount_details_line_items (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_payment_intents_intent_amount_details_l_obj ON stripe_get_payment_intents_intent_amount_details_line_items(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_payment_intents_intent_apply_customer_balance (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_payment_intents_intent_apply_customer__obj ON stripe_post_payment_intents_intent_apply_customer_balance(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_payment_intents_intent_cancel (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_payment_intents_intent_cancel_obj ON stripe_post_payment_intents_intent_cancel(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_payment_intents_intent_capture (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_payment_intents_intent_capture_obj ON stripe_post_payment_intents_intent_capture(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_payment_intents_intent_confirm (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_payment_intents_intent_confirm_obj ON stripe_post_payment_intents_intent_confirm(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_payment_intents_intent_increment_authorization (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_payment_intents_intent_increment_autho_obj ON stripe_post_payment_intents_intent_increment_authorization(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_payment_intents_intent_verify_microdeposits (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_payment_intents_intent_verify_microdep_obj ON stripe_post_payment_intents_intent_verify_microdeposits(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_payment_links (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_payment_links_obj ON stripe_get_payment_links(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_payment_links (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_payment_links_obj ON stripe_post_payment_links(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_payment_links_payment_link (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_payment_links_payment_link_obj ON stripe_get_payment_links_payment_link(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_payment_links_payment_link (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_payment_links_payment_link_obj ON stripe_post_payment_links_payment_link(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_payment_links_payment_link_line_items (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_payment_links_payment_link_line_items_obj ON stripe_get_payment_links_payment_link_line_items(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_payment_method_configurations (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_payment_method_configurations_obj ON stripe_get_payment_method_configurations(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_payment_method_configurations (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_payment_method_configurations_obj ON stripe_post_payment_method_configurations(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_payment_method_configurations_configuration (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_payment_method_configurations_configura_obj ON stripe_get_payment_method_configurations_configuration(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_payment_method_configurations_configuration (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_payment_method_configurations_configur_obj ON stripe_post_payment_method_configurations_configuration(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_payment_method_domains (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_payment_method_domains_obj ON stripe_get_payment_method_domains(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_payment_method_domains (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_payment_method_domains_obj ON stripe_post_payment_method_domains(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_payment_method_domains_payment_method_domain (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_payment_method_domains_payment_method_d_obj ON stripe_get_payment_method_domains_payment_method_domain(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_payment_method_domains_payment_method_domain (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_payment_method_domains_payment_method__obj ON stripe_post_payment_method_domains_payment_method_domain(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_payment_method_domains_payment_method_domain_validate (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_payment_method_domains_payment_method__obj ON stripe_post_payment_method_domains_payment_method_domain_validate(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_payment_methods (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_payment_methods_obj ON stripe_get_payment_methods(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_payment_methods (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_payment_methods_obj ON stripe_post_payment_methods(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_payment_methods_payment_method (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_payment_methods_payment_method_obj ON stripe_get_payment_methods_payment_method(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_payment_methods_payment_method (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_payment_methods_payment_method_obj ON stripe_post_payment_methods_payment_method(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_payment_methods_payment_method_attach (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_payment_methods_payment_method_attach_obj ON stripe_post_payment_methods_payment_method_attach(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_payment_methods_payment_method_detach (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_payment_methods_payment_method_detach_obj ON stripe_post_payment_methods_payment_method_detach(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_payment_records (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_payment_records_obj ON stripe_get_payment_records(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_payment_records_report_payment (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_payment_records_report_payment_obj ON stripe_post_payment_records_report_payment(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_payment_records_id (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_payment_records_id_obj ON stripe_get_payment_records_id(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_payment_records_id_report_payment_attempt (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_payment_records_id_report_payment_atte_obj ON stripe_post_payment_records_id_report_payment_attempt(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_payment_records_id_report_payment_attempt_canceled (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_payment_records_id_report_payment_atte_obj ON stripe_post_payment_records_id_report_payment_attempt_canceled(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_payment_records_id_report_payment_attempt_failed (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_payment_records_id_report_payment_atte_obj ON stripe_post_payment_records_id_report_payment_attempt_failed(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_payment_records_id_report_payment_attempt_guaranteed (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_payment_records_id_report_payment_atte_obj ON stripe_post_payment_records_id_report_payment_attempt_guaranteed(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_payment_records_id_report_payment_attempt_informational (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_payment_records_id_report_payment_atte_obj ON stripe_post_payment_records_id_report_payment_attempt_informational(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_payment_records_id_report_refund (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_payment_records_id_report_refund_obj ON stripe_post_payment_records_id_report_refund(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_payouts (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_payouts_obj ON stripe_get_payouts(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_payouts (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_payouts_obj ON stripe_post_payouts(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_payouts_payout (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_payouts_payout_obj ON stripe_get_payouts_payout(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_payouts_payout (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_payouts_payout_obj ON stripe_post_payouts_payout(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_payouts_payout_cancel (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_payouts_payout_cancel_obj ON stripe_post_payouts_payout_cancel(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_payouts_payout_reverse (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_payouts_payout_reverse_obj ON stripe_post_payouts_payout_reverse(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_plans (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_plans_obj ON stripe_get_plans(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_plans (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_plans_obj ON stripe_post_plans(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_delete_plans_plan (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_delete_plans_plan_obj ON stripe_delete_plans_plan(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_plans_plan (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_plans_plan_obj ON stripe_get_plans_plan(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_plans_plan (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_plans_plan_obj ON stripe_post_plans_plan(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_prices (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_prices_obj ON stripe_get_prices(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_prices (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_prices_obj ON stripe_post_prices(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_prices_search (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_prices_search_obj ON stripe_get_prices_search(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_prices_price (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_prices_price_obj ON stripe_get_prices_price(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_prices_price (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_prices_price_obj ON stripe_post_prices_price(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_product_catalog_trial_offers (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_product_catalog_trial_offers_obj ON stripe_get_product_catalog_trial_offers(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_product_catalog_trial_offers (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_product_catalog_trial_offers_obj ON stripe_post_product_catalog_trial_offers(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_product_catalog_trial_offers_id (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_product_catalog_trial_offers_id_obj ON stripe_get_product_catalog_trial_offers_id(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_product_catalog_trial_offers_id (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_product_catalog_trial_offers_id_obj ON stripe_post_product_catalog_trial_offers_id(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_products (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_products_obj ON stripe_get_products(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_products (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_products_obj ON stripe_post_products(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_products_search (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_products_search_obj ON stripe_get_products_search(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_delete_products_id (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_delete_products_id_obj ON stripe_delete_products_id(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_products_id (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_products_id_obj ON stripe_get_products_id(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_products_id (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_products_id_obj ON stripe_post_products_id(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_products_product_features (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_products_product_features_obj ON stripe_get_products_product_features(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_products_product_features (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_products_product_features_obj ON stripe_post_products_product_features(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_delete_products_product_features_id (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_delete_products_product_features_id_obj ON stripe_delete_products_product_features_id(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_products_product_features_id (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_products_product_features_id_obj ON stripe_get_products_product_features_id(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_promotion_codes (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_promotion_codes_obj ON stripe_get_promotion_codes(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_promotion_codes (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_promotion_codes_obj ON stripe_post_promotion_codes(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_promotion_codes_promotion_code (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_promotion_codes_promotion_code_obj ON stripe_get_promotion_codes_promotion_code(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_promotion_codes_promotion_code (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_promotion_codes_promotion_code_obj ON stripe_post_promotion_codes_promotion_code(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_quotes (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_quotes_obj ON stripe_get_quotes(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_quotes (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_quotes_obj ON stripe_post_quotes(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_quotes_quote (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_quotes_quote_obj ON stripe_get_quotes_quote(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_quotes_quote (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_quotes_quote_obj ON stripe_post_quotes_quote(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_quotes_quote_accept (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_quotes_quote_accept_obj ON stripe_post_quotes_quote_accept(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_quotes_quote_cancel (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_quotes_quote_cancel_obj ON stripe_post_quotes_quote_cancel(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_quotes_quote_computed_upfront_line_items (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_quotes_quote_computed_upfront_line_item_obj ON stripe_get_quotes_quote_computed_upfront_line_items(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_quotes_quote_finalize (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_quotes_quote_finalize_obj ON stripe_post_quotes_quote_finalize(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_quotes_quote_line_items (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_quotes_quote_line_items_obj ON stripe_get_quotes_quote_line_items(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_quotes_quote_pdf (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_quotes_quote_pdf_obj ON stripe_get_quotes_quote_pdf(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_radar_early_fraud_warnings (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_radar_early_fraud_warnings_obj ON stripe_get_radar_early_fraud_warnings(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_radar_early_fraud_warnings_early_fraud_warning (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_radar_early_fraud_warnings_early_fraud__obj ON stripe_get_radar_early_fraud_warnings_early_fraud_warning(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_radar_payment_evaluations (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_radar_payment_evaluations_obj ON stripe_post_radar_payment_evaluations(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_radar_value_list_items (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_radar_value_list_items_obj ON stripe_get_radar_value_list_items(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_radar_value_list_items (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_radar_value_list_items_obj ON stripe_post_radar_value_list_items(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_delete_radar_value_list_items_item (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_delete_radar_value_list_items_item_obj ON stripe_delete_radar_value_list_items_item(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_radar_value_list_items_item (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_radar_value_list_items_item_obj ON stripe_get_radar_value_list_items_item(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_radar_value_lists (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_radar_value_lists_obj ON stripe_get_radar_value_lists(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_radar_value_lists (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_radar_value_lists_obj ON stripe_post_radar_value_lists(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_delete_radar_value_lists_value_list (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_delete_radar_value_lists_value_list_obj ON stripe_delete_radar_value_lists_value_list(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_radar_value_lists_value_list (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_radar_value_lists_value_list_obj ON stripe_get_radar_value_lists_value_list(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_radar_value_lists_value_list (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_radar_value_lists_value_list_obj ON stripe_post_radar_value_lists_value_list(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_refunds (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_refunds_obj ON stripe_get_refunds(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_refunds (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_refunds_obj ON stripe_post_refunds(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_refunds_refund (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_refunds_refund_obj ON stripe_get_refunds_refund(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_refunds_refund (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_refunds_refund_obj ON stripe_post_refunds_refund(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_refunds_refund_cancel (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_refunds_refund_cancel_obj ON stripe_post_refunds_refund_cancel(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_reporting_report_runs (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_reporting_report_runs_obj ON stripe_get_reporting_report_runs(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_reporting_report_runs (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_reporting_report_runs_obj ON stripe_post_reporting_report_runs(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_reporting_report_runs_report_run (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_reporting_report_runs_report_run_obj ON stripe_get_reporting_report_runs_report_run(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_reporting_report_types (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_reporting_report_types_obj ON stripe_get_reporting_report_types(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_reporting_report_types_report_type (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_reporting_report_types_report_type_obj ON stripe_get_reporting_report_types_report_type(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_reviews (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_reviews_obj ON stripe_get_reviews(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_reviews_review (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_reviews_review_obj ON stripe_get_reviews_review(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_reviews_review_approve (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_reviews_review_approve_obj ON stripe_post_reviews_review_approve(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_setup_attempts (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_setup_attempts_obj ON stripe_get_setup_attempts(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_setup_intents (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_setup_intents_obj ON stripe_get_setup_intents(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_setup_intents (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_setup_intents_obj ON stripe_post_setup_intents(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_setup_intents_intent (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_setup_intents_intent_obj ON stripe_get_setup_intents_intent(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_setup_intents_intent (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_setup_intents_intent_obj ON stripe_post_setup_intents_intent(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_setup_intents_intent_cancel (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_setup_intents_intent_cancel_obj ON stripe_post_setup_intents_intent_cancel(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_setup_intents_intent_confirm (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_setup_intents_intent_confirm_obj ON stripe_post_setup_intents_intent_confirm(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_setup_intents_intent_verify_microdeposits (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_setup_intents_intent_verify_microdepos_obj ON stripe_post_setup_intents_intent_verify_microdeposits(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_shipping_rates (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_shipping_rates_obj ON stripe_get_shipping_rates(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_shipping_rates (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_shipping_rates_obj ON stripe_post_shipping_rates(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_shipping_rates_shipping_rate_token (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_shipping_rates_shipping_rate_token_obj ON stripe_get_shipping_rates_shipping_rate_token(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_shipping_rates_shipping_rate_token (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_shipping_rates_shipping_rate_token_obj ON stripe_post_shipping_rates_shipping_rate_token(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_sigma_saved_queries_id (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_sigma_saved_queries_id_obj ON stripe_post_sigma_saved_queries_id(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_sigma_scheduled_query_runs (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_sigma_scheduled_query_runs_obj ON stripe_get_sigma_scheduled_query_runs(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_sigma_scheduled_query_runs_scheduled_query_run (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_sigma_scheduled_query_runs_scheduled_qu_obj ON stripe_get_sigma_scheduled_query_runs_scheduled_query_run(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_sources (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_sources_obj ON stripe_post_sources(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_sources_source (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_sources_source_obj ON stripe_get_sources_source(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_sources_source (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_sources_source_obj ON stripe_post_sources_source(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_sources_source_mandate_notifications_mandate_notificatio (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_sources_source_mandate_notifications_ma_obj ON stripe_get_sources_source_mandate_notifications_mandate_notificatio(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_sources_source_source_transactions (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_sources_source_source_transactions_obj ON stripe_get_sources_source_source_transactions(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_sources_source_source_transactions_source_transaction (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_sources_source_source_transactions_sour_obj ON stripe_get_sources_source_source_transactions_source_transaction(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_sources_source_verify (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_sources_source_verify_obj ON stripe_post_sources_source_verify(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_subscription_items (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_subscription_items_obj ON stripe_get_subscription_items(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_subscription_items (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_subscription_items_obj ON stripe_post_subscription_items(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_delete_subscription_items_item (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_delete_subscription_items_item_obj ON stripe_delete_subscription_items_item(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_subscription_items_item (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_subscription_items_item_obj ON stripe_get_subscription_items_item(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_subscription_items_item (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_subscription_items_item_obj ON stripe_post_subscription_items_item(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_subscription_schedules (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_subscription_schedules_obj ON stripe_get_subscription_schedules(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_subscription_schedules (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_subscription_schedules_obj ON stripe_post_subscription_schedules(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_subscription_schedules_schedule (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_subscription_schedules_schedule_obj ON stripe_get_subscription_schedules_schedule(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_subscription_schedules_schedule (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_subscription_schedules_schedule_obj ON stripe_post_subscription_schedules_schedule(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_subscription_schedules_schedule_cancel (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_subscription_schedules_schedule_cancel_obj ON stripe_post_subscription_schedules_schedule_cancel(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_subscription_schedules_schedule_release (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_subscription_schedules_schedule_releas_obj ON stripe_post_subscription_schedules_schedule_release(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_subscriptions (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_subscriptions_obj ON stripe_get_subscriptions(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_subscriptions (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_subscriptions_obj ON stripe_post_subscriptions(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_subscriptions_search (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_subscriptions_search_obj ON stripe_get_subscriptions_search(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_delete_subscriptions_subscription_exposed_id (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_delete_subscriptions_subscription_exposed_i_obj ON stripe_delete_subscriptions_subscription_exposed_id(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_subscriptions_subscription_exposed_id (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_subscriptions_subscription_exposed_id_obj ON stripe_get_subscriptions_subscription_exposed_id(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_subscriptions_subscription_exposed_id (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_subscriptions_subscription_exposed_id_obj ON stripe_post_subscriptions_subscription_exposed_id(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_delete_subscriptions_subscription_exposed_id_discount (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_delete_subscriptions_subscription_exposed_i_obj ON stripe_delete_subscriptions_subscription_exposed_id_discount(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_subscriptions_subscription_migrate (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_subscriptions_subscription_migrate_obj ON stripe_post_subscriptions_subscription_migrate(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_subscriptions_subscription_pause (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_subscriptions_subscription_pause_obj ON stripe_post_subscriptions_subscription_pause(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_subscriptions_subscription_resume (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_subscriptions_subscription_resume_obj ON stripe_post_subscriptions_subscription_resume(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_tax_associations_find (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_tax_associations_find_obj ON stripe_get_tax_associations_find(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_tax_calculations (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_tax_calculations_obj ON stripe_post_tax_calculations(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_tax_calculations_calculation (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_tax_calculations_calculation_obj ON stripe_get_tax_calculations_calculation(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_tax_calculations_calculation_line_items (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_tax_calculations_calculation_line_items_obj ON stripe_get_tax_calculations_calculation_line_items(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_tax_locations (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_tax_locations_obj ON stripe_get_tax_locations(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_tax_locations (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_tax_locations_obj ON stripe_post_tax_locations(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_tax_locations_location (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_tax_locations_location_obj ON stripe_get_tax_locations_location(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_tax_registrations (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_tax_registrations_obj ON stripe_get_tax_registrations(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_tax_registrations (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_tax_registrations_obj ON stripe_post_tax_registrations(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_tax_registrations_id (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_tax_registrations_id_obj ON stripe_get_tax_registrations_id(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_tax_registrations_id (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_tax_registrations_id_obj ON stripe_post_tax_registrations_id(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_tax_settings (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_tax_settings_obj ON stripe_get_tax_settings(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_tax_settings (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_tax_settings_obj ON stripe_post_tax_settings(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_tax_transactions_create_from_calculation (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_tax_transactions_create_from_calculati_obj ON stripe_post_tax_transactions_create_from_calculation(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_tax_transactions_create_reversal (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_tax_transactions_create_reversal_obj ON stripe_post_tax_transactions_create_reversal(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_tax_transactions_transaction (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_tax_transactions_transaction_obj ON stripe_get_tax_transactions_transaction(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_tax_transactions_transaction_line_items (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_tax_transactions_transaction_line_items_obj ON stripe_get_tax_transactions_transaction_line_items(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_tax_codes (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_tax_codes_obj ON stripe_get_tax_codes(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_tax_codes_id (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_tax_codes_id_obj ON stripe_get_tax_codes_id(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_tax_ids (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_tax_ids_obj ON stripe_get_tax_ids(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_tax_ids (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_tax_ids_obj ON stripe_post_tax_ids(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_delete_tax_ids_id (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_delete_tax_ids_id_obj ON stripe_delete_tax_ids_id(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_tax_ids_id (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_tax_ids_id_obj ON stripe_get_tax_ids_id(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_tax_rates (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_tax_rates_obj ON stripe_get_tax_rates(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_tax_rates (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_tax_rates_obj ON stripe_post_tax_rates(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_tax_rates_tax_rate (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_tax_rates_tax_rate_obj ON stripe_get_tax_rates_tax_rate(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_tax_rates_tax_rate (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_tax_rates_tax_rate_obj ON stripe_post_tax_rates_tax_rate(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_terminal_configurations (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_terminal_configurations_obj ON stripe_get_terminal_configurations(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_terminal_configurations (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_terminal_configurations_obj ON stripe_post_terminal_configurations(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_delete_terminal_configurations_configuration (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_delete_terminal_configurations_configuratio_obj ON stripe_delete_terminal_configurations_configuration(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_terminal_configurations_configuration (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_terminal_configurations_configuration_obj ON stripe_get_terminal_configurations_configuration(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_terminal_configurations_configuration (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_terminal_configurations_configuration_obj ON stripe_post_terminal_configurations_configuration(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_terminal_connection_tokens (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_terminal_connection_tokens_obj ON stripe_post_terminal_connection_tokens(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_terminal_locations (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_terminal_locations_obj ON stripe_get_terminal_locations(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_terminal_locations (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_terminal_locations_obj ON stripe_post_terminal_locations(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_delete_terminal_locations_location (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_delete_terminal_locations_location_obj ON stripe_delete_terminal_locations_location(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_terminal_locations_location (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_terminal_locations_location_obj ON stripe_get_terminal_locations_location(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_terminal_locations_location (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_terminal_locations_location_obj ON stripe_post_terminal_locations_location(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_terminal_onboarding_links (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_terminal_onboarding_links_obj ON stripe_post_terminal_onboarding_links(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_terminal_readers (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_terminal_readers_obj ON stripe_get_terminal_readers(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_terminal_readers (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_terminal_readers_obj ON stripe_post_terminal_readers(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_delete_terminal_readers_reader (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_delete_terminal_readers_reader_obj ON stripe_delete_terminal_readers_reader(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_terminal_readers_reader (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_terminal_readers_reader_obj ON stripe_get_terminal_readers_reader(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_terminal_readers_reader (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_terminal_readers_reader_obj ON stripe_post_terminal_readers_reader(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_terminal_readers_reader_cancel_action (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_terminal_readers_reader_cancel_action_obj ON stripe_post_terminal_readers_reader_cancel_action(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_terminal_readers_reader_collect_inputs (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_terminal_readers_reader_collect_inputs_obj ON stripe_post_terminal_readers_reader_collect_inputs(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_terminal_readers_reader_collect_payment_method (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_terminal_readers_reader_collect_paymen_obj ON stripe_post_terminal_readers_reader_collect_payment_method(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_terminal_readers_reader_confirm_payment_intent (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_terminal_readers_reader_confirm_paymen_obj ON stripe_post_terminal_readers_reader_confirm_payment_intent(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_terminal_readers_reader_process_payment_intent (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_terminal_readers_reader_process_paymen_obj ON stripe_post_terminal_readers_reader_process_payment_intent(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_terminal_readers_reader_process_setup_intent (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_terminal_readers_reader_process_setup__obj ON stripe_post_terminal_readers_reader_process_setup_intent(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_terminal_readers_reader_refund_payment (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_terminal_readers_reader_refund_payment_obj ON stripe_post_terminal_readers_reader_refund_payment(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_terminal_readers_reader_set_reader_display (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_terminal_readers_reader_set_reader_dis_obj ON stripe_post_terminal_readers_reader_set_reader_display(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_terminal_refunds (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_terminal_refunds_obj ON stripe_post_terminal_refunds(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_test_helpers_confirmation_tokens (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_test_helpers_confirmation_tokens_obj ON stripe_post_test_helpers_confirmation_tokens(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_test_helpers_customers_customer_fund_cash_balance (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_test_helpers_customers_customer_fund_c_obj ON stripe_post_test_helpers_customers_customer_fund_cash_balance(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_test_helpers_issuing_authorizations (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_test_helpers_issuing_authorizations_obj ON stripe_post_test_helpers_issuing_authorizations(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_test_helpers_issuing_authorizations_authorization_captu (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_test_helpers_issuing_authorizations_au_obj ON stripe_post_test_helpers_issuing_authorizations_authorization_captu(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_test_helpers_issuing_authorizations_authorization_expir (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_test_helpers_issuing_authorizations_au_obj ON stripe_post_test_helpers_issuing_authorizations_authorization_expir(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_test_helpers_issuing_authorizations_authorization_final (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_test_helpers_issuing_authorizations_au_obj ON stripe_post_test_helpers_issuing_authorizations_authorization_final(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_test_helpers_issuing_authorizations_authorization_fraud (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_test_helpers_issuing_authorizations_au_obj ON stripe_post_test_helpers_issuing_authorizations_authorization_fraud(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_test_helpers_issuing_authorizations_authorization_incre (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_test_helpers_issuing_authorizations_au_obj ON stripe_post_test_helpers_issuing_authorizations_authorization_incre(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_test_helpers_issuing_authorizations_authorization_rever (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_test_helpers_issuing_authorizations_au_obj ON stripe_post_test_helpers_issuing_authorizations_authorization_rever(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_test_helpers_issuing_cards_card_shipping_deliver (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_test_helpers_issuing_cards_card_shippi_obj ON stripe_post_test_helpers_issuing_cards_card_shipping_deliver(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_test_helpers_issuing_cards_card_shipping_fail (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_test_helpers_issuing_cards_card_shippi_obj ON stripe_post_test_helpers_issuing_cards_card_shipping_fail(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_test_helpers_issuing_cards_card_shipping_return (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_test_helpers_issuing_cards_card_shippi_obj ON stripe_post_test_helpers_issuing_cards_card_shipping_return(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_test_helpers_issuing_cards_card_shipping_ship (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_test_helpers_issuing_cards_card_shippi_obj ON stripe_post_test_helpers_issuing_cards_card_shipping_ship(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_test_helpers_issuing_cards_card_shipping_submit (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_test_helpers_issuing_cards_card_shippi_obj ON stripe_post_test_helpers_issuing_cards_card_shipping_submit(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_test_helpers_issuing_personalization_designs_personaliz (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_test_helpers_issuing_personalization_d_obj ON stripe_post_test_helpers_issuing_personalization_designs_personaliz(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_test_helpers_issuing_personalization_design_2 (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_test_helpers_issuing_personalization_d_obj ON stripe_post_test_helpers_issuing_personalization_design_2(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_test_helpers_issuing_personalization_design_3 (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_test_helpers_issuing_personalization_d_obj ON stripe_post_test_helpers_issuing_personalization_design_3(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_test_helpers_issuing_settlements (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_test_helpers_issuing_settlements_obj ON stripe_post_test_helpers_issuing_settlements(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_test_helpers_issuing_settlements_settlement_complete (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_test_helpers_issuing_settlements_settl_obj ON stripe_post_test_helpers_issuing_settlements_settlement_complete(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_test_helpers_issuing_transactions_create_force_capture (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_test_helpers_issuing_transactions_crea_obj ON stripe_post_test_helpers_issuing_transactions_create_force_capture(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_test_helpers_issuing_transactions_create_unlinked_refun (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_test_helpers_issuing_transactions_crea_obj ON stripe_post_test_helpers_issuing_transactions_create_unlinked_refun(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_test_helpers_issuing_transactions_transaction_refund (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_test_helpers_issuing_transactions_tran_obj ON stripe_post_test_helpers_issuing_transactions_transaction_refund(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_test_helpers_refunds_refund_expire (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_test_helpers_refunds_refund_expire_obj ON stripe_post_test_helpers_refunds_refund_expire(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_test_helpers_terminal_readers_reader_present_payment_me (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_test_helpers_terminal_readers_reader_p_obj ON stripe_post_test_helpers_terminal_readers_reader_present_payment_me(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_test_helpers_terminal_readers_reader_succeed_input_coll (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_test_helpers_terminal_readers_reader_s_obj ON stripe_post_test_helpers_terminal_readers_reader_succeed_input_coll(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_test_helpers_terminal_readers_reader_timeout_input_coll (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_test_helpers_terminal_readers_reader_t_obj ON stripe_post_test_helpers_terminal_readers_reader_timeout_input_coll(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_test_helpers_test_clocks (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_test_helpers_test_clocks_obj ON stripe_get_test_helpers_test_clocks(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_test_helpers_test_clocks (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_test_helpers_test_clocks_obj ON stripe_post_test_helpers_test_clocks(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_delete_test_helpers_test_clocks_test_clock (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_delete_test_helpers_test_clocks_test_clock_obj ON stripe_delete_test_helpers_test_clocks_test_clock(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_test_helpers_test_clocks_test_clock (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_test_helpers_test_clocks_test_clock_obj ON stripe_get_test_helpers_test_clocks_test_clock(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_test_helpers_test_clocks_test_clock_advance (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_test_helpers_test_clocks_test_clock_ad_obj ON stripe_post_test_helpers_test_clocks_test_clock_advance(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_test_helpers_treasury_inbound_transfers_id_fail (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_test_helpers_treasury_inbound_transfer_obj ON stripe_post_test_helpers_treasury_inbound_transfers_id_fail(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_test_helpers_treasury_inbound_transfers_id_return (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_test_helpers_treasury_inbound_transfer_obj ON stripe_post_test_helpers_treasury_inbound_transfers_id_return(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_test_helpers_treasury_inbound_transfers_id_succeed (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_test_helpers_treasury_inbound_transfer_obj ON stripe_post_test_helpers_treasury_inbound_transfers_id_succeed(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_test_helpers_treasury_outbound_payments_id (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_test_helpers_treasury_outbound_payment_obj ON stripe_post_test_helpers_treasury_outbound_payments_id(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_test_helpers_treasury_outbound_payments_id_fail (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_test_helpers_treasury_outbound_payment_obj ON stripe_post_test_helpers_treasury_outbound_payments_id_fail(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_test_helpers_treasury_outbound_payments_id_post (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_test_helpers_treasury_outbound_payment_obj ON stripe_post_test_helpers_treasury_outbound_payments_id_post(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_test_helpers_treasury_outbound_payments_id_return (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_test_helpers_treasury_outbound_payment_obj ON stripe_post_test_helpers_treasury_outbound_payments_id_return(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_test_helpers_treasury_outbound_transfers_outbound_trans (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_test_helpers_treasury_outbound_transfe_obj ON stripe_post_test_helpers_treasury_outbound_transfers_outbound_trans(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_test_helpers_treasury_outbound_transfers_ou_2 (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_test_helpers_treasury_outbound_transfe_obj ON stripe_post_test_helpers_treasury_outbound_transfers_ou_2(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_test_helpers_treasury_outbound_transfers_ou_3 (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_test_helpers_treasury_outbound_transfe_obj ON stripe_post_test_helpers_treasury_outbound_transfers_ou_3(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_test_helpers_treasury_outbound_transfers_ou_4 (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_test_helpers_treasury_outbound_transfe_obj ON stripe_post_test_helpers_treasury_outbound_transfers_ou_4(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_test_helpers_treasury_received_credits (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_test_helpers_treasury_received_credits_obj ON stripe_post_test_helpers_treasury_received_credits(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_test_helpers_treasury_received_debits (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_test_helpers_treasury_received_debits_obj ON stripe_post_test_helpers_treasury_received_debits(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_three_dsecure_authentications (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_three_dsecure_authentications_obj ON stripe_get_three_dsecure_authentications(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_three_dsecure_authentications (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_three_dsecure_authentications_obj ON stripe_post_three_dsecure_authentications(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_three_dsecure_authentications_authentication (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_three_dsecure_authentications_authentic_obj ON stripe_get_three_dsecure_authentications_authentication(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_three_dsecure_authentications_authentication_cancel (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_three_dsecure_authentications_authenti_obj ON stripe_post_three_dsecure_authentications_authentication_cancel(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_three_dsecure_authentications_authentication_submit (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_three_dsecure_authentications_authenti_obj ON stripe_post_three_dsecure_authentications_authentication_submit(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_tokens (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_tokens_obj ON stripe_post_tokens(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_tokens_token (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_tokens_token_obj ON stripe_get_tokens_token(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_topups (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_topups_obj ON stripe_get_topups(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_topups (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_topups_obj ON stripe_post_topups(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_topups_topup (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_topups_topup_obj ON stripe_get_topups_topup(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_topups_topup (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_topups_topup_obj ON stripe_post_topups_topup(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_topups_topup_cancel (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_topups_topup_cancel_obj ON stripe_post_topups_topup_cancel(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_transfers (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_transfers_obj ON stripe_get_transfers(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_transfers (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_transfers_obj ON stripe_post_transfers(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_transfers_id_reversals (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_transfers_id_reversals_obj ON stripe_get_transfers_id_reversals(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_transfers_id_reversals (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_transfers_id_reversals_obj ON stripe_post_transfers_id_reversals(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_transfers_transfer (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_transfers_transfer_obj ON stripe_get_transfers_transfer(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_transfers_transfer (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_transfers_transfer_obj ON stripe_post_transfers_transfer(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_transfers_transfer_reversals_id (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_transfers_transfer_reversals_id_obj ON stripe_get_transfers_transfer_reversals_id(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_transfers_transfer_reversals_id (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_transfers_transfer_reversals_id_obj ON stripe_post_transfers_transfer_reversals_id(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_treasury_credit_reversals (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_treasury_credit_reversals_obj ON stripe_get_treasury_credit_reversals(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_treasury_credit_reversals (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_treasury_credit_reversals_obj ON stripe_post_treasury_credit_reversals(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_treasury_credit_reversals_credit_reversal (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_treasury_credit_reversals_credit_revers_obj ON stripe_get_treasury_credit_reversals_credit_reversal(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_treasury_debit_reversals (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_treasury_debit_reversals_obj ON stripe_get_treasury_debit_reversals(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_treasury_debit_reversals (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_treasury_debit_reversals_obj ON stripe_post_treasury_debit_reversals(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_treasury_debit_reversals_debit_reversal (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_treasury_debit_reversals_debit_reversal_obj ON stripe_get_treasury_debit_reversals_debit_reversal(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_treasury_financial_accounts (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_treasury_financial_accounts_obj ON stripe_get_treasury_financial_accounts(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_treasury_financial_accounts (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_treasury_financial_accounts_obj ON stripe_post_treasury_financial_accounts(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_treasury_financial_accounts_financial_account (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_treasury_financial_accounts_financial_a_obj ON stripe_get_treasury_financial_accounts_financial_account(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_treasury_financial_accounts_financial_account (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_treasury_financial_accounts_financial__obj ON stripe_post_treasury_financial_accounts_financial_account(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_treasury_financial_accounts_financial_account_close (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_treasury_financial_accounts_financial__obj ON stripe_post_treasury_financial_accounts_financial_account_close(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_treasury_financial_accounts_financial_account_features (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_treasury_financial_accounts_financial_a_obj ON stripe_get_treasury_financial_accounts_financial_account_features(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_treasury_financial_accounts_financial_account_features (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_treasury_financial_accounts_financial__obj ON stripe_post_treasury_financial_accounts_financial_account_features(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_treasury_inbound_transfers (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_treasury_inbound_transfers_obj ON stripe_get_treasury_inbound_transfers(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_treasury_inbound_transfers (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_treasury_inbound_transfers_obj ON stripe_post_treasury_inbound_transfers(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_treasury_inbound_transfers_id (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_treasury_inbound_transfers_id_obj ON stripe_get_treasury_inbound_transfers_id(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_treasury_inbound_transfers_inbound_transfer_cancel (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_treasury_inbound_transfers_inbound_tra_obj ON stripe_post_treasury_inbound_transfers_inbound_transfer_cancel(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_treasury_outbound_payments (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_treasury_outbound_payments_obj ON stripe_get_treasury_outbound_payments(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_treasury_outbound_payments (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_treasury_outbound_payments_obj ON stripe_post_treasury_outbound_payments(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_treasury_outbound_payments_id (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_treasury_outbound_payments_id_obj ON stripe_get_treasury_outbound_payments_id(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_treasury_outbound_payments_id_cancel (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_treasury_outbound_payments_id_cancel_obj ON stripe_post_treasury_outbound_payments_id_cancel(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_treasury_outbound_transfers (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_treasury_outbound_transfers_obj ON stripe_get_treasury_outbound_transfers(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_treasury_outbound_transfers (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_treasury_outbound_transfers_obj ON stripe_post_treasury_outbound_transfers(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_treasury_outbound_transfers_outbound_transfer (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_treasury_outbound_transfers_outbound_tr_obj ON stripe_get_treasury_outbound_transfers_outbound_transfer(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_treasury_outbound_transfers_outbound_transfer_cancel (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_treasury_outbound_transfers_outbound_t_obj ON stripe_post_treasury_outbound_transfers_outbound_transfer_cancel(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_treasury_received_credits (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_treasury_received_credits_obj ON stripe_get_treasury_received_credits(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_treasury_received_credits_id (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_treasury_received_credits_id_obj ON stripe_get_treasury_received_credits_id(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_treasury_received_debits (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_treasury_received_debits_obj ON stripe_get_treasury_received_debits(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_treasury_received_debits_id (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_treasury_received_debits_id_obj ON stripe_get_treasury_received_debits_id(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_treasury_transaction_entries (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_treasury_transaction_entries_obj ON stripe_get_treasury_transaction_entries(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_treasury_transaction_entries_id (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_treasury_transaction_entries_id_obj ON stripe_get_treasury_transaction_entries_id(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_treasury_transactions (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_treasury_transactions_obj ON stripe_get_treasury_transactions(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_treasury_transactions_id (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_treasury_transactions_id_obj ON stripe_get_treasury_transactions_id(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_webhook_endpoints (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_webhook_endpoints_obj ON stripe_get_webhook_endpoints(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_webhook_endpoints (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_webhook_endpoints_obj ON stripe_post_webhook_endpoints(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_delete_webhook_endpoints_webhook_endpoint (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_delete_webhook_endpoints_webhook_endpoint_obj ON stripe_delete_webhook_endpoints_webhook_endpoint(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_get_webhook_endpoints_webhook_endpoint (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_get_webhook_endpoints_webhook_endpoint_obj ON stripe_get_webhook_endpoints_webhook_endpoint(stripe_object_id);

CREATE TABLE IF NOT EXISTS stripe_post_webhook_endpoints_webhook_endpoint (
    id BIGSERIAL PRIMARY KEY,
    stripe_object_id TEXT,
    request_params JSONB,
    request_body JSONB,
    response_status INTEGER,
    response_body JSONB NOT NULL,
    error_message TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_stripe_post_webhook_endpoints_webhook_endpoint_obj ON stripe_post_webhook_endpoints_webhook_endpoint(stripe_object_id);
