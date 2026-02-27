-- DEV ONLY: seed roles, users, units, bookings (10k)
BEGIN;

-- 0) Delete dev data
TRUNCATE TABLE bookings RESTART IDENTITY CASCADE;
TRUNCATE TABLE user_roles RESTART IDENTITY CASCADE;
TRUNCATE TABLE users RESTART IDENTITY CASCADE;
TRUNCATE TABLE roles RESTART IDENTITY CASCADE;
TRUNCATE TABLE glamping_units RESTART IDENTITY CASCADE;
-- 1) Roles (Spring Security style)
INSERT INTO roles(name) VALUES
                            ('ROLE_ADMIN'),
                            ('ROLE_USER');
-- 2) Users (5)
-- bcrypt for "Password1!" (Spring Security BCryptPasswordEncoder)
INSERT INTO users(email, password_hash, enabled, created_at) VALUES
                                                                 ('admin@glamping.test', '$2a$10$wH1m8u3W5tqGg1q9wqQ8Oe8VQK7oZr0xqN0Zq1l3bq0c6xXc9pF2G', true, NOW()),
                                                                 ('user1@glamping.test', '$2a$10$wH1m8u3W5tqGg1q9wqQ8Oe8VQK7oZr0xqN0Zq1l3bq0c6xXc9pF2G', true, NOW()),
                                                                 ('user2@glamping.test', '$2a$10$wH1m8u3W5tqGg1q9wqQ8Oe8VQK7oZr0xqN0Zq1l3bq0c6xXc9pF2G', true, NOW()),
                                                                 ('user3@glamping.test', '$2a$10$wH1m8u3W5tqGg1q9wqQ8Oe8VQK7oZr0xqN0Zq1l3bq0c6xXc9pF2G', true, NOW()),
                                                                 ('user4@glamping.test', '$2a$10$wH1m8u3W5tqGg1q9wqQ8Oe8VQK7oZr0xqN0Zq1l3bq0c6xXc9pF2G', true, NOW());
-- 3) User roles
INSERT INTO user_roles(user_id, role_id)
SELECT u.id, r.id
FROM users u
         JOIN roles r ON r.name IN ('ROLE_ADMIN','ROLE_USER')
WHERE u.email = 'admin@glamping.test';

INSERT INTO user_roles(user_id, role_id)
SELECT u.id, r.id
FROM users u
         JOIN roles r ON r.name = 'ROLE_USER'
WHERE u.email <> 'admin@glamping.test';
-- 4) Glamping units (10)
INSERT INTO glamping_units(name, type, location, capacity, active, nightly_price, created_at)
SELECT
    'Unit ' || gs AS name,
    (ARRAY['CABIN','TENT','ROOM'])[(gs % 3) + 1]::varchar(30) AS type,
    (ARRAY['Zakopane','Gdańsk','Mazury','Bieszczady','Kaszuby'])[(gs % 5) + 1]::varchar(150) AS location,
    (gs % 6) + 2 AS capacity,
    true,
    ((gs % 20) + 10) * 25.00::numeric(10,2) AS nightly_price,
    NOW()
FROM generate_series(1, 10) gs;
-- 5) Bookings (10 000)
WITH u AS (
    SELECT id AS unit_id, row_number() OVER (ORDER BY id) AS unit_no
    FROM glamping_units
),
     b AS (
         SELECT
             u.unit_id,
             ((g % 5) + 1)::bigint AS user_id,               -- user_id 1..5
             (NOW() AT TIME ZONE 'UTC') + ((u.unit_no-1) * interval '4000 days') + (g * interval '3 days') AS start_at,
             (NOW() AT TIME ZONE 'UTC') + ((u.unit_no-1) * interval '4000 days') + (g * interval '3 days') + interval '2 days' AS end_at,
             CASE WHEN (g % 10) = 0 THEN 'CANCELLED' ELSE 'ACTIVE' END::varchar(30) AS status,
             NOW() AS created_at
         FROM u
                  CROSS JOIN generate_series(1, 1000) g
     )
INSERT INTO bookings(glamping_unit_id, user_id, start_at, end_at, status, created_at)
SELECT unit_id, user_id, start_at, end_at, status, created_at
FROM b;

COMMIT;
