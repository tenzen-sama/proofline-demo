CREATE TABLE orders (
    id           bigserial PRIMARY KEY,
    customer_id  text   NOT NULL,
    amount_cents bigint NOT NULL,
    created_at   timestamptz NOT NULL DEFAULT now()
);
