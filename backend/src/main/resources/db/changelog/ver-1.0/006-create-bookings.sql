CREATE TABLE bookings
(
    id               BIGSERIAL,
    glamping_unit_id BIGINT      NOT NULL,
    user_id          BIGINT      NOT NULL,
    start_at         TIMESTAMPTZ NOT NULL,
    end_at           TIMESTAMPTZ NOT NULL,
    status           VARCHAR(30) NOT NULL DEFAULT 'ACTIVE',
    created_at       TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    CONSTRAINT pk_bookings PRIMARY KEY (id),
    CONSTRAINT fk_bookings_glamping_unit
        FOREIGN KEY (glamping_unit_id) REFERENCES glamping_units (id)
            ON DELETE RESTRICT,
    CONSTRAINT fk_bookings_user
        FOREIGN KEY (user_id) REFERENCES users (id)
            ON DELETE RESTRICT,
    CONSTRAINT chk_bookings_time_range CHECK (end_at > start_at),
    CONSTRAINT chk_bookings_status CHECK (status IN ('ACTIVE', 'CANCELLED'))
);
