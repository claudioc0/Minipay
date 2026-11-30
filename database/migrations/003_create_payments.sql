CREATE TABLE payments (
    id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    public_id CHAR(26) COLLATE utf8mb4_bin NOT NULL,
    merchant_id BIGINT UNSIGNED NOT NULL,
    customer_id BIGINT UNSIGNED NOT NULL,
    amount BIGINT NOT NULL,
    currency CHAR(3) COLLATE utf8mb4_bin NOT NULL,
    status VARCHAR(20) COLLATE utf8mb4_bin NOT NULL DEFAULT 'pending',
    created_at DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
    updated_at DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6) ON UPDATE CURRENT_TIMESTAMP(6),
    captured_at DATETIME(6) NULL,

    CONSTRAINT uq_payments_public_id UNIQUE (public_id),
    CONSTRAINT chk_payments_amount CHECK (amount > 0),
    CONSTRAINT chk_payments_currency CHECK (REGEXP_LIKE(currency, '^[A-Z]{3}$', 'c')),
    CONSTRAINT chk_payments_status CHECK (
        status IN ('pending', 'authorized', 'captured', 'refunded', 'failed', 'canceled')
    ),
    CONSTRAINT fk_payments_merchant
        FOREIGN KEY (merchant_id) REFERENCES merchants(id)
        ON DELETE RESTRICT
        ON UPDATE RESTRICT,
    CONSTRAINT fk_payments_customer
        FOREIGN KEY (customer_id) REFERENCES customers(id)
        ON DELETE RESTRICT
        ON UPDATE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
