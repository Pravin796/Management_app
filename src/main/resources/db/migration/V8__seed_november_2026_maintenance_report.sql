-- =============================================================================
-- Flyway Migration V8: Seed November 2026 Maintenance Report
-- =============================================================================
-- Source: Handwritten maintenance register (post-Diwali / November 2026 report)
-- Monthly maintenance rate: ₹500.00 per month per non-exempt room.
--
-- Summary:
--   * Top table (Paid entries for current period): 8 rooms, 12 monthly rows = ₹6,000.00 (PAID)
--   * Bottom list (Total pending arrears):        18 rooms, 60 monthly rows = ₹30,000.00 (PENDING)
--   * Remaining rooms (including exempt Room 207): ₹0 pending
-- =============================================================================

CREATE TABLE IF NOT EXISTS maintenance (
    id BIGSERIAL PRIMARY KEY,
    room_id BIGINT NOT NULL,
    billing_month DATE NOT NULL,
    amount NUMERIC(10, 2) NOT NULL,
    status VARCHAR(20) NOT NULL,
    created_at TIMESTAMP NOT NULL,
    updated_at TIMESTAMP NOT NULL,
    CONSTRAINT uk_maintenance_room_month UNIQUE (room_id, billing_month),
    CONSTRAINT fk_maintenance_room FOREIGN KEY (room_id) REFERENCES rooms(id)
);

-- Ensure all 40 initial rooms exist even if V2 was skipped by a baseline
INSERT INTO rooms (room_number, status, maintenance_exempt, created_at, updated_at)
VALUES
    ('101', 'ACTIVE', FALSE, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
    ('102', 'ACTIVE', FALSE, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
    ('103', 'ACTIVE', FALSE, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
    ('104', 'ACTIVE', FALSE, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
    ('105', 'ACTIVE', FALSE, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
    ('106', 'ACTIVE', FALSE, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
    ('107', 'ACTIVE', FALSE, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
    ('108', 'ACTIVE', FALSE, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
    ('109', 'ACTIVE', FALSE, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
    ('110', 'ACTIVE', FALSE, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
    ('201', 'ACTIVE', FALSE, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
    ('202', 'ACTIVE', FALSE, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
    ('203', 'ACTIVE', FALSE, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
    ('204', 'ACTIVE', FALSE, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
    ('205', 'ACTIVE', FALSE, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
    ('206', 'ACTIVE', FALSE, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
    ('207', 'ACTIVE', TRUE,  CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
    ('208', 'ACTIVE', FALSE, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
    ('209', 'ACTIVE', FALSE, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
    ('210', 'ACTIVE', FALSE, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
    ('301', 'ACTIVE', FALSE, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
    ('302', 'ACTIVE', FALSE, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
    ('303', 'ACTIVE', FALSE, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
    ('304', 'ACTIVE', FALSE, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
    ('305', 'ACTIVE', FALSE, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
    ('306', 'ACTIVE', FALSE, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
    ('307', 'ACTIVE', FALSE, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
    ('308', 'ACTIVE', FALSE, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
    ('309', 'ACTIVE', FALSE, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
    ('310', 'ACTIVE', FALSE, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
    ('401', 'ACTIVE', FALSE, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
    ('402', 'ACTIVE', FALSE, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
    ('403', 'ACTIVE', FALSE, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
    ('404', 'ACTIVE', FALSE, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
    ('405', 'ACTIVE', FALSE, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
    ('406', 'ACTIVE', FALSE, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
    ('407', 'ACTIVE', FALSE, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
    ('408', 'ACTIVE', FALSE, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
    ('409', 'ACTIVE', FALSE, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
    ('410', 'ACTIVE', FALSE, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (room_number) DO NOTHING;

WITH report_entries (room_number, billing_month, status) AS (
    VALUES
        -- =====================================================================
        -- 1. PAID RECORDS (Top Table) - Marked PAID without Payment/Allocation rows
        -- =====================================================================
        -- Room 107: 500 paid (Nov 2026)
        ('107', DATE '2026-11-01', 'PAID'),

        -- Room 203: 1000 paid (Sep, Oct 2026 cleared; Nov 2026 = 500 remains PENDING below)
        ('203', DATE '2026-09-01', 'PAID'),
        ('203', DATE '2026-10-01', 'PAID'),

        -- Room 204: 500 paid (Nov 2026; top margin note also mentions 204 - October = 1000)
        ('204', DATE '2026-11-01', 'PAID'),

        -- Room 209: 1000 paid (Oct, Nov 2026)
        ('209', DATE '2026-10-01', 'PAID'),
        ('209', DATE '2026-11-01', 'PAID'),

        -- Room 304: 500 paid (Nov 2026)
        ('304', DATE '2026-11-01', 'PAID'),

        -- Room 306: 500 paid (Nov 2026)
        ('306', DATE '2026-11-01', 'PAID'),

        -- Room 307: 500 paid (Nov 2026)
        ('307', DATE '2026-11-01', 'PAID'),

        -- Room 401: 1500 paid (Apr, May, Jun 2026 cleared out of 4000; 2500 remains PENDING below)
        -- Note: Register also has a "+300" margin note next to 401; standard monthly rate ₹500 applied.
        ('401', DATE '2026-04-01', 'PAID'),
        ('401', DATE '2026-05-01', 'PAID'),
        ('401', DATE '2026-06-01', 'PAID'),

        -- =====================================================================
        -- 2. PENDING RECORDS (Bottom List) - Split into ₹500/month ending Nov 2026
        -- =====================================================================
        -- Room 104: ₹1,500 pending (3 months)
        ('104', DATE '2026-09-01', 'PENDING'),
        ('104', DATE '2026-10-01', 'PENDING'),
        ('104', DATE '2026-11-01', 'PENDING'),

        -- Room 105: ₹1,500 pending (3 months)
        ('105', DATE '2026-09-01', 'PENDING'),
        ('105', DATE '2026-10-01', 'PENDING'),
        ('105', DATE '2026-11-01', 'PENDING'),

        -- Room 108: ₹1,000 pending (2 months)
        ('108', DATE '2026-10-01', 'PENDING'),
        ('108', DATE '2026-11-01', 'PENDING'),

        -- Room 201: ₹1,000 pending (2 months)
        ('201', DATE '2026-10-01', 'PENDING'),
        ('201', DATE '2026-11-01', 'PENDING'),

        -- Room 203: ₹500 pending (1 month; reduced from 1500 after 1000 payment)
        ('203', DATE '2026-11-01', 'PENDING'),

        -- Room 205: ₹1,500 pending (3 months)
        ('205', DATE '2026-09-01', 'PENDING'),
        ('205', DATE '2026-10-01', 'PENDING'),
        ('205', DATE '2026-11-01', 'PENDING'),

        -- Room 206: ₹1,500 pending (3 months)
        ('206', DATE '2026-09-01', 'PENDING'),
        ('206', DATE '2026-10-01', 'PENDING'),
        ('206', DATE '2026-11-01', 'PENDING'),

        -- Room 210: ₹500 pending (1 month)
        ('210', DATE '2026-11-01', 'PENDING'),

        -- Room 302: ₹4,000 pending (8 months; register notes "September mth = 302 = 4000")
        ('302', DATE '2026-04-01', 'PENDING'),
        ('302', DATE '2026-05-01', 'PENDING'),
        ('302', DATE '2026-06-01', 'PENDING'),
        ('302', DATE '2026-07-01', 'PENDING'),
        ('302', DATE '2026-08-01', 'PENDING'),
        ('302', DATE '2026-09-01', 'PENDING'),
        ('302', DATE '2026-10-01', 'PENDING'),
        ('302', DATE '2026-11-01', 'PENDING'),

        -- Room 303: ₹1,500 pending (3 months)
        ('303', DATE '2026-09-01', 'PENDING'),
        ('303', DATE '2026-10-01', 'PENDING'),
        ('303', DATE '2026-11-01', 'PENDING'),

        -- Room 309: ₹1,000 pending (2 months)
        ('309', DATE '2026-10-01', 'PENDING'),
        ('309', DATE '2026-11-01', 'PENDING'),

        -- Room 401: ₹2,500 pending (5 months; reduced from 4000 after 1500 payment)
        ('401', DATE '2026-07-01', 'PENDING'),
        ('401', DATE '2026-08-01', 'PENDING'),
        ('401', DATE '2026-09-01', 'PENDING'),
        ('401', DATE '2026-10-01', 'PENDING'),
        ('401', DATE '2026-11-01', 'PENDING'),

        -- Room 403: ₹1,000 pending (2 months)
        ('403', DATE '2026-10-01', 'PENDING'),
        ('403', DATE '2026-11-01', 'PENDING'),

        -- Room 404: ₹5,000 pending (10 months)
        ('404', DATE '2026-02-01', 'PENDING'),
        ('404', DATE '2026-03-01', 'PENDING'),
        ('404', DATE '2026-04-01', 'PENDING'),
        ('404', DATE '2026-05-01', 'PENDING'),
        ('404', DATE '2026-06-01', 'PENDING'),
        ('404', DATE '2026-07-01', 'PENDING'),
        ('404', DATE '2026-08-01', 'PENDING'),
        ('404', DATE '2026-09-01', 'PENDING'),
        ('404', DATE '2026-10-01', 'PENDING'),
        ('404', DATE '2026-11-01', 'PENDING'),

        -- Room 406: ₹1,000 pending (2 months)
        ('406', DATE '2026-10-01', 'PENDING'),
        ('406', DATE '2026-11-01', 'PENDING'),

        -- Room 407: ₹2,000 pending (4 months)
        ('407', DATE '2026-08-01', 'PENDING'),
        ('407', DATE '2026-09-01', 'PENDING'),
        ('407', DATE '2026-10-01', 'PENDING'),
        ('407', DATE '2026-11-01', 'PENDING'),

        -- Room 408: ₹2,000 pending (4 months)
        ('408', DATE '2026-08-01', 'PENDING'),
        ('408', DATE '2026-09-01', 'PENDING'),
        ('408', DATE '2026-10-01', 'PENDING'),
        ('408', DATE '2026-11-01', 'PENDING'),

        -- Room 409: ₹1,000 pending (2 months)
        ('409', DATE '2026-10-01', 'PENDING'),
        ('409', DATE '2026-11-01', 'PENDING')
)
INSERT INTO maintenance (room_id, billing_month, amount, status, created_at, updated_at)
SELECT
    r.id,
    e.billing_month,
    500.00,
    e.status,
    CURRENT_TIMESTAMP,
    CURRENT_TIMESTAMP
FROM report_entries e
INNER JOIN rooms r ON r.room_number = e.room_number
WHERE r.maintenance_exempt = FALSE
ON CONFLICT (room_id, billing_month) DO NOTHING;
