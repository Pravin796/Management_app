CREATE TABLE IF NOT EXISTS payments (
    id BIGSERIAL PRIMARY KEY,
    room_id BIGINT NOT NULL,
    amount NUMERIC(10, 2) NOT NULL,
    method VARCHAR(20) NOT NULL,
    status VARCHAR(20) NOT NULL,
    transaction_reference VARCHAR(255),
    verified_at TIMESTAMP,
    created_at TIMESTAMP NOT NULL,
    updated_at TIMESTAMP NOT NULL,
    CONSTRAINT uk_payments_transaction_reference UNIQUE (transaction_reference),
    CONSTRAINT fk_payments_room FOREIGN KEY (room_id) REFERENCES rooms(id)
);

ALTER TABLE payments
ADD COLUMN IF NOT EXISTS screenshot_url VARCHAR(500);
