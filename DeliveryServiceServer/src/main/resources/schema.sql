DROP TABLE IF EXISTS users CASCADE;
DROP TABLE IF EXISTS shipments CASCADE;
DROP TABLE IF EXISTS cargo_types CASCADE;
DROP TABLE IF EXISTS status CASCADE;
DROP TABLE IF EXISTS shipment_movements CASCADE;
DROP TABLE IF EXISTS shipment_events CASCADE;
DROP TABLE IF EXISTS warehouses CASCADE;
DROP TABLE IF EXISTS warehouse_inventory CASCADE;
DROP TABLE IF EXISTS roles CASCADE;
DROP TABLE IF EXISTS daily_counters CASCADE;

CREATE TABLE roles (
    role_id text PRIMARY KEY
);

CREATE TABLE users
(
    user_id    bigint PRIMARY KEY GENERATED ALWAYS AS IDENTITY,
    username   varchar(32),
    phone      varchar(16),
    email      varchar(32),
    role_id    text REFERENCES roles(role_id),
    password   text,
    created_at timestamptz
);

CREATE TABLE cargo_types
(
    cargo_type_id bigint PRIMARY KEY,
    pretty_name   text
);

CREATE TABLE status
(
    status_id     text PRIMARY KEY,
    pretty_name   text,
    description   text
);

CREATE TABLE warehouses
(
    warehouse_id    bigint PRIMARY KEY GENERATED ALWAYS AS IDENTITY,
    name            text,
    address         text,
    responsible_staff_id bigint REFERENCES users(user_id)
);

CREATE TABLE user_addresses
(
    address_id bigint PRIMARY KEY GENERATED ALWAYS AS IDENTITY,
    user_id    bigint REFERENCES users (user_id),
    address    text NOT NULL,
    is_deleted boolean NOT NULL DEFAULT FALSE
);

CREATE TABLE shipments
(
    shipment_id     bigint PRIMARY KEY GENERATED ALWAYS AS IDENTITY,
    tracking_number VARCHAR(20) UNIQUE,
    sender_id       bigint NOT NULL REFERENCES users(user_id),
    recipient_id    bigint NOT NULL REFERENCES users(user_id),
    weight_kg       numeric(8,2),
    volume_m3       numeric(8,2),
    cargo_type_id   bigint REFERENCES cargo_types(cargo_type_id),
    created_at      timestamptz,
    current_status  text REFERENCES status(status_id),
    warehouse_id    bigint REFERENCES warehouses(warehouse_id),
    prefer_delivery_time timestamptz,
    delivery_address_id  bigint REFERENCES user_addresses(address_id)
);

CREATE TABLE shipment_events
(
    event_id    bigint PRIMARY KEY GENERATED ALWAYS AS IDENTITY,
    shipment_id bigint
);




CREATE TABLE shipment_movements
(
    movement_id  bigint PRIMARY KEY GENERATED ALWAYS AS IDENTITY,
    shipment_id  bigint REFERENCES shipments(shipment_id),
    status_id    text REFERENCES status(status_id),
    timestamp    timestamptz,
    staff_id     bigint REFERENCES users(user_id),
    warehouse_id bigint REFERENCES warehouses(warehouse_id)
);


CREATE TABLE warehouse_inventory
(
    warehouse_id bigint REFERENCES warehouses(warehouse_id),
    shipment_id  bigint REFERENCES shipments(shipment_id),
    placed_at    TIMESTAMP,
    PRIMARY KEY (warehouse_id, shipment_id)
);

CREATE TABLE daily_counters(
    counter_date TIMESTAMP PRIMARY KEY,
    value BIGINT NOT NULL
);

INSERT INTO cargo_types(cargo_type_id, pretty_name)
VALUES (1, 'DEFAULT');

INSERT INTO status (status_id, pretty_name)
VALUES ('WAITING_PICKUP', '');

INSERT INTO status (status_id, pretty_name)
VALUES ('PICKED_UP', '');

INSERT INTO status (status_id, pretty_name)
VALUES ('INBOUND_TO_WAREHOUSE', '');

INSERT INTO status (status_id, pretty_name)
VALUES ('AT_WAREHOUSE', '');

INSERT INTO status (status_id, pretty_name)
VALUES ('OUT_FOR_DELIVERY', '');

INSERT INTO status (status_id, pretty_name)
VALUES ('COURIER_DELIVERY', '');

INSERT INTO status (status_id, pretty_name)
VALUES ('DELIVERED', '');

INSERT INTO roles(role_id)
VALUES ('ADMIN');

INSERT INTO roles(role_id)
VALUES ('SUPERVISOR');

INSERT INTO roles(role_id)
VALUES ('OPERATOR');

INSERT INTO roles(role_id)
VALUES ('MANAGER');

INSERT INTO roles(role_id)
VALUES ('COURIER');

INSERT INTO roles(role_id)
VALUES ('CLIENT');

insert into  users(user_id, username, phone, email, role_id, password, created_at)
    OVERRIDING SYSTEM VALUE
values (10 , 'test_usr', '+7999999999', 'test_usr@example.com', 'ADMIN', '$2a$10$YIKCEVVcG/inga54oRW0YOEYxKmrtmUy3pNichb/aBfYlXCq89ULG', now()),
       (11, 'courier', '...', '...', 'COURIER', '$2a$10$YIKCEVVcG/inga54oRW0YOEYxKmrtmUy3pNichb/aBfYlXCq89ULG', now());