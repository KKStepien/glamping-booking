CREATE TABLE glamping_units
(
    id            BIGSERIAL,
    name          VARCHAR(150)   NOT NULL,
    type          VARCHAR(30)    NOT NULL,
    location      VARCHAR(150)   NOT NULL,
    capacity      INT            NOT NULL,
    active        BOOLEAN        NOT NULL DEFAULT true,
    nightly_price NUMERIC(10, 2) NOT NULL,
    created_at    TIMESTAMPTZ    NOT NULL DEFAULT NOW(),
    CONSTRAINT pk_glamping_units PRIMARY KEY (id),
    CONSTRAINT chk_glamping_units_capacity_positive CHECK (capacity > 0),
    CONSTRAINT chk_glamping_units_price_positive CHECK (nightly_price > 0),
    CONSTRAINT chk_glamping_units_type CHECK (type IN ('CABIN', 'TENT', 'ROOM'))
);
