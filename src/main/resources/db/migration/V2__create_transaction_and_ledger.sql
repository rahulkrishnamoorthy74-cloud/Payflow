CREATE TABLE transactions (
                              id              UUID        PRIMARY KEY,
                              type            VARCHAR(10) NOT NULL CHECK (type IN ('DEPOSIT', 'TRANSFER')),
                              from_account_id UUID        NOT NULL REFERENCES accounts (id),
                              to_account_id   UUID        NOT NULL REFERENCES accounts (id),
                              amount_paise    BIGINT      NOT NULL CHECK (amount_paise > 0),
                              created_at      TIMESTAMPTZ NOT NULL DEFAULT now(),
                              CHECK (from_account_id <> to_account_id)
);

CREATE TABLE ledger_entries (
                                id             BIGSERIAL   PRIMARY KEY,
                                transaction_id UUID        NOT NULL REFERENCES transactions (id),
                                account_id     UUID        NOT NULL REFERENCES accounts (id),
                                direction      VARCHAR(6)  NOT NULL CHECK (direction IN ('DEBIT', 'CREDIT')),
                                amount_paise   BIGINT      NOT NULL CHECK (amount_paise > 0),
                                created_at     TIMESTAMPTZ NOT NULL DEFAULT now(),
                                UNIQUE (transaction_id, direction)
);