CREATE TABLE accounts (
                          id            UUID         PRIMARY KEY,
                          owner_name    VARCHAR(100) NOT NULL,
                          balance_paise BIGINT       NOT NULL DEFAULT 0 CHECK (balance_paise >= 0),
                          created_at    TIMESTAMPTZ  NOT NULL DEFAULT now()
);