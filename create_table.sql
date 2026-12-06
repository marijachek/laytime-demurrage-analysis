-- Table definition for the port calls register

CREATE TABLE port_calls (
    call_id              INTEGER PRIMARY KEY,
    completion_date      TEXT    NOT NULL,
    vessel               TEXT    NOT NULL,
    port                 TEXT    NOT NULL,
    country              TEXT    NOT NULL,
    operation            TEXT    NOT NULL CHECK (operation IN ('Load', 'Discharge')),
    charterer            TEXT    NOT NULL,
    cargo                TEXT    NOT NULL,
    quantity_mt          INTEGER NOT NULL,
    rate_mt_day          INTEGER NOT NULL,
    terms                TEXT    NOT NULL,
    laytime_allowed_hrs  REAL    NOT NULL,
    time_counted_hrs     REAL    NOT NULL,
    demurrage_rate_usd   REAL    NOT NULL,
    despatch_rate_usd    REAL    NOT NULL,
    result_type          TEXT    NOT NULL CHECK (result_type IN ('Demurrage', 'Despatch', 'Nil')),
    hours_over_under     REAL    NOT NULL,
    amount_usd           REAL    NOT NULL,
    net_to_owners_usd    REAL    NOT NULL
);
