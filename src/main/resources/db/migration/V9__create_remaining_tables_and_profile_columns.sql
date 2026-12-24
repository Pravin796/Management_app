-- =============================================================================
-- Flyway Migration V9: Create Remaining Tables & User Profile Columns
-- =============================================================================
-- Ensures 100% schema coverage across all JPA entities so production can safely
-- run with spring.jpa.hibernate.ddl-auto=validate on a fresh PostgreSQL DB.
-- Idempotent: safe to run on both fresh databases and existing dev databases.
-- =============================================================================

-- 1. User profile picture columns (User.java)
ALTER TABLE users
ADD COLUMN IF NOT EXISTS profile_picture_url VARCHAR(255),
ADD COLUMN IF NOT EXISTS profile_picture_public_id VARCHAR(255);

-- 2. Cash payment requests (CashPaymentRequest.java)
CREATE TABLE IF NOT EXISTS cash_payment_requests (
    id BIGSERIAL PRIMARY KEY,
    room_id BIGINT NOT NULL,
    amount NUMERIC(10, 2) NOT NULL,
    status VARCHAR(20) NOT NULL,
    admin_note VARCHAR(500),
    created_at TIMESTAMP NOT NULL,
    verified_at TIMESTAMP,
    rejected_at TIMESTAMP,
    CONSTRAINT fk_cash_payment_request_room FOREIGN KEY (room_id) REFERENCES rooms(id)
);

-- 3. Payment allocations (PaymentAllocation.java)
CREATE TABLE IF NOT EXISTS payment_allocations (
    id BIGSERIAL PRIMARY KEY,
    payment_id BIGINT NOT NULL,
    maintenance_id BIGINT NOT NULL,
    amount NUMERIC(10, 2) NOT NULL,
    CONSTRAINT uk_payment_allocation UNIQUE (payment_id, maintenance_id),
    CONSTRAINT fk_payment_allocation_payment FOREIGN KEY (payment_id) REFERENCES payments(id),
    CONSTRAINT fk_payment_allocation_maintenance FOREIGN KEY (maintenance_id) REFERENCES maintenance(id)
);

-- 4. Notifications (Notification.java)
CREATE TABLE IF NOT EXISTS notifications (
    id BIGSERIAL PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    message TEXT NOT NULL,
    category VARCHAR(50) NOT NULL,
    target_type VARCHAR(50) NOT NULL,
    target_user_id BIGINT,
    target_room_id BIGINT,
    created_by BIGINT,
    created_at TIMESTAMP NOT NULL,
    CONSTRAINT fk_notification_target_user FOREIGN KEY (target_user_id) REFERENCES users(id),
    CONSTRAINT fk_notification_target_room FOREIGN KEY (target_room_id) REFERENCES rooms(id),
    CONSTRAINT fk_notification_created_by FOREIGN KEY (created_by) REFERENCES users(id)
);

-- 5. Notification recipients (NotificationRecipient.java)
CREATE TABLE IF NOT EXISTS notification_recipients (
    id BIGSERIAL PRIMARY KEY,
    notification_id BIGINT NOT NULL,
    user_id BIGINT NOT NULL,
    is_read BOOLEAN NOT NULL DEFAULT FALSE,
    read_at TIMESTAMP,
    created_at TIMESTAMP NOT NULL,
    CONSTRAINT uk_recipient_notification_user UNIQUE (notification_id, user_id),
    CONSTRAINT fk_recipient_notification FOREIGN KEY (notification_id) REFERENCES notifications(id),
    CONSTRAINT fk_recipient_user FOREIGN KEY (user_id) REFERENCES users(id)
);

-- 6. User Expo push tokens (UserPushToken.java)
CREATE TABLE IF NOT EXISTS user_push_tokens (
    id BIGSERIAL PRIMARY KEY,
    user_id BIGINT NOT NULL,
    push_token VARCHAR(255) NOT NULL,
    device_type VARCHAR(50),
    created_at TIMESTAMP NOT NULL,
    updated_at TIMESTAMP NOT NULL,
    CONSTRAINT uk_user_push_token UNIQUE (push_token),
    CONSTRAINT fk_user_push_token_user FOREIGN KEY (user_id) REFERENCES users(id)
);
