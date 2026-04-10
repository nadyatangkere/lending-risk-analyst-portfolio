-- ============================================================
-- LENDING CLUB - FINAL ANALYSIS QUERIES
-- Portofolio: Lending Risk Analyst 
-- Author: Nadya Tangkere
-- Database: PostgreSQL 16
-- Kurs: 1 USD = Rp17.000
-- ============================================================


-- ============================================================
-- SECTION 1: SCHEMA DDL
-- ============================================================

CREATE TABLE IF NOT EXISTS accepted_loans (

    -- Identitas & Metadata
    id                                      VARCHAR(20),
    member_id                               VARCHAR(20),
    loan_amnt                               NUMERIC(12,2),
    funded_amnt                             NUMERIC(12,2),
    funded_amnt_inv                         NUMERIC(12,2),
    term                                    VARCHAR(20),
    int_rate                                NUMERIC(6,3),
    installment                             NUMERIC(10,2),
    grade                                   CHAR(1),
    sub_grade                               VARCHAR(3),
    emp_title                               VARCHAR(100),
    emp_length                              VARCHAR(20),
    home_ownership                          VARCHAR(20),
    annual_inc                              NUMERIC(14,2),
    verification_status                     VARCHAR(30),
    issue_d                                 DATE,
    loan_status                             VARCHAR(50),
    pymnt_plan                              CHAR(1),
    url                                     TEXT,
    "desc"                                  TEXT,
    purpose                                 VARCHAR(50),
    title                                   VARCHAR(200),
    zip_code                                VARCHAR(10),
    addr_state                              VARCHAR(5),
    dti                                     NUMERIC(8,3),
    initial_list_status                     CHAR(1),
    policy_code                             INTEGER,
    application_type                        VARCHAR(20),
    disbursement_method                     VARCHAR(20),

    -- Credit Bureau — Delinquency & Inquiry
    delinq_2yrs                             INTEGER,
    earliest_cr_line                        DATE,
    fico_range_low                          INTEGER,
    fico_range_high                         INTEGER,
    inq_last_6mths                          INTEGER,
    mths_since_last_delinq                  INTEGER,
    mths_since_last_record                  INTEGER,
    mths_since_last_major_derog             INTEGER,
    last_fico_range_high                    INTEGER,
    last_fico_range_low                     INTEGER,
    last_credit_pull_d                      DATE,

    -- Credit Bureau — Akun & Utilization
    open_acc                                INTEGER,
    pub_rec                                 INTEGER,
    revol_bal                               NUMERIC(14,2),
    revol_util                              NUMERIC(6,3),
    total_acc                               INTEGER,
    collections_12_mths_ex_med              INTEGER,
    acc_now_delinq                          INTEGER,
    tot_coll_amt                            NUMERIC(14,2),
    tot_cur_bal                             NUMERIC(14,2),
    open_acc_6m                             INTEGER,
    open_act_il                             INTEGER,
    open_il_12m                             INTEGER,
    open_il_24m                             INTEGER,
    mths_since_rcnt_il                      INTEGER,
    total_bal_il                            NUMERIC(14,2),
    il_util                                 NUMERIC(6,3),
    open_rv_12m                             INTEGER,
    open_rv_24m                             INTEGER,
    max_bal_bc                              NUMERIC(12,2),
    all_util                                NUMERIC(6,3),
    total_rev_hi_lim                        NUMERIC(14,2),
    inq_fi                                  INTEGER,
    total_cu_tl                             INTEGER,
    inq_last_12m                            INTEGER,
    acc_open_past_24mths                    INTEGER,
    avg_cur_bal                             NUMERIC(12,2),
    bc_open_to_buy                          NUMERIC(12,2),
    bc_util                                 NUMERIC(6,3),
    chargeoff_within_12_mths                INTEGER,
    delinq_amnt                             NUMERIC(12,2),
    tax_liens                               INTEGER,
    pub_rec_bankruptcies                    INTEGER,
    tot_hi_cred_lim                         NUMERIC(14,2),
    total_bal_ex_mort                       NUMERIC(14,2),
    total_bc_limit                          NUMERIC(12,2),
    total_il_high_credit_limit              NUMERIC(14,2),

    -- Behavioral / Trend Features
    mo_sin_old_il_acct                      INTEGER,
    mo_sin_old_rev_tl_op                    INTEGER,
    mo_sin_rcnt_rev_tl_op                   INTEGER,
    mo_sin_rcnt_tl                          INTEGER,
    mort_acc                                INTEGER,
    mths_since_recent_bc                    INTEGER,
    mths_since_recent_bc_dlq                INTEGER,
    mths_since_recent_inq                   INTEGER,
    mths_since_recent_revol_delinq          INTEGER,
    num_accts_ever_120_pd                   INTEGER,
    num_actv_bc_tl                          INTEGER,
    num_actv_rev_tl                         INTEGER,
    num_bc_sats                             INTEGER,
    num_bc_tl                               INTEGER,
    num_il_tl                               INTEGER,
    num_op_rev_tl                           INTEGER,
    num_rev_accts                           INTEGER,
    num_rev_tl_bal_gt_0                     INTEGER,
    num_sats                                INTEGER,
    num_tl_120dpd_2m                        INTEGER,
    num_tl_30dpd                            INTEGER,
    num_tl_90g_dpd_24m                      INTEGER,
    num_tl_op_past_12m                      INTEGER,
    pct_tl_nvr_dlq                          NUMERIC(6,3),
    percent_bc_gt_75                        NUMERIC(6,3),

    -- Payment & Outstanding
    out_prncp                               NUMERIC(12,2),
    out_prncp_inv                           NUMERIC(12,2),
    total_pymnt                             NUMERIC(12,2),
    total_pymnt_inv                         NUMERIC(12,2),
    total_rec_prncp                         NUMERIC(12,2),
    total_rec_int                           NUMERIC(12,2),
    total_rec_late_fee                      NUMERIC(10,2),
    recoveries                              NUMERIC(12,2),
    collection_recovery_fee                 NUMERIC(10,2),
    last_pymnt_d                            DATE,
    last_pymnt_amnt                         NUMERIC(12,2),
    next_pymnt_d                            DATE,

    -- Joint Application
    annual_inc_joint                        NUMERIC(14,2),
    dti_joint                               NUMERIC(8,3),
    verification_status_joint               VARCHAR(30),
    revol_bal_joint                         NUMERIC(14,2),
    sec_app_fico_range_low                  INTEGER,
    sec_app_fico_range_high                 INTEGER,
    sec_app_earliest_cr_line                DATE,
    sec_app_inq_last_6mths                  INTEGER,
    sec_app_mort_acc                        INTEGER,
    sec_app_open_acc                        INTEGER,
    sec_app_revol_util                      NUMERIC(6,3),
    sec_app_open_act_il                     INTEGER,
    sec_app_num_rev_accts                   INTEGER,
    sec_app_chargeoff_within_12_mths        INTEGER,
    sec_app_collections_12_mths_ex_med      INTEGER,
    sec_app_mths_since_last_major_derog     INTEGER,

    -- Hardship Program
    hardship_flag                           CHAR(1),
    hardship_type                           VARCHAR(50),
    hardship_reason                         VARCHAR(100),
    hardship_status                         VARCHAR(20),
    deferral_term                           INTEGER,
    hardship_amount                         NUMERIC(12,2),
    hardship_start_date                     DATE,
    hardship_end_date                       DATE,
    payment_plan_start_date                 DATE,
    hardship_length                         INTEGER,
    hardship_dpd                            INTEGER,
    hardship_loan_status                    VARCHAR(50),
    orig_projected_additional_accrued_interest NUMERIC(12,2),
    hardship_payoff_balance_amount          NUMERIC(12,2),
    hardship_last_payment_amount            NUMERIC(12,2),

    -- Debt Settlement
    debt_settlement_flag                    CHAR(1),
    debt_settlement_flag_date               DATE,
    settlement_status                       VARCHAR(30),
    settlement_date                         DATE,
    settlement_amount                       NUMERIC(12,2),
    settlement_percentage                   NUMERIC(6,3),
    settlement_term                         INTEGER
);

-- Index untuk performance query
CREATE INDEX IF NOT EXISTS idx_loans_issue_d        ON accepted_loans(issue_d);
CREATE INDEX IF NOT EXISTS idx_loans_status         ON accepted_loans(loan_status);
CREATE INDEX IF NOT EXISTS idx_loans_grade          ON accepted_loans(grade);
CREATE INDEX IF NOT EXISTS idx_loans_hardship       ON accepted_loans(hardship_flag);
CREATE INDEX IF NOT EXISTS idx_loans_settlement     ON accepted_loans(debt_settlement_flag);


-- ============================================================
-- SECTION 2: DATA VERIFICATION
-- Jalankan setelah import untuk memastikan data masuk dengan benar
-- ============================================================

-- Cek jumlah total baris
SELECT COUNT(*) AS total_loans FROM accepted_loans;

-- Cek sample data
SELECT
    id,
    loan_amnt,
    grade,
    loan_status,
    issue_d,
    dti,
    fico_range_low
FROM accepted_loans
LIMIT 10;


-- ============================================================
-- SECTION 3: DPD AGING BUCKET ANALYSIS
-- Output: dpd_bucket.csv
-- ============================================================

SELECT
    CASE
        WHEN loan_status = 'Fully Paid'             THEN '0 - Fully Paid'
        WHEN loan_status = 'Current'                THEN '1 - Current'
        WHEN loan_status = 'In Grace Period'        THEN '2 - Grace Period'
        WHEN loan_status = 'Late (16-30 days)'      THEN '3 - DPD 1-30'
        WHEN loan_status = 'Late (31-120 days)'     THEN '4 - DPD 31-120'
        WHEN loan_status = 'Default'                THEN '5 - Default'
        WHEN loan_status = 'Charged Off'            THEN '6 - Charged Off'
        ELSE '7 - Other'
    END                                             AS dpd_bucket,
    COUNT(*)                                        AS total_loans,
    -- Konversi ke IDR Miliar (1 USD = Rp17.000)
    ROUND(SUM(funded_amnt) * 17000 / 1000000000, 2)
                                                    AS total_outstanding_idr_miliar,
    ROUND(AVG(int_rate), 2)                         AS avg_int_rate_pct,
    ROUND(SUM(recoveries) * 17000 / 1000000000, 2)
                                                    AS total_recoveries_idr_miliar,
    ROUND(
        SUM(recoveries) * 100.0
        / NULLIF(SUM(funded_amnt), 0)
    , 2)                                            AS recovery_rate_pct
FROM accepted_loans
GROUP BY 1
ORDER BY 1;


-- ============================================================
-- SECTION 4: EXPECTED LOSS ANALYSIS (PD × LGD × EAD)
-- Output: expected_loss.csv
-- ============================================================

WITH grade_stats AS (
    SELECT
        grade,
        COUNT(*)                                        AS total_loans,
        SUM(funded_amnt)                                AS ead,
        -- PD: Probability of Default
        ROUND(
            SUM(CASE WHEN loan_status IN ('Charged Off','Default')
                     THEN 1 ELSE 0 END)
            * 1.0 / NULLIF(COUNT(*), 0)
        , 4)                                            AS pd,
        -- LGD: Loss Given Default (1 - Recovery Rate)
        ROUND(
            1 - SUM(recoveries)
            / NULLIF(SUM(CASE WHEN loan_status IN ('Charged Off','Default')
                              THEN funded_amnt ELSE 0 END), 0)
        , 4)                                            AS lgd
    FROM accepted_loans
    GROUP BY grade
)
SELECT
    grade,
    total_loans,
    -- EAD dalam IDR Miliar
    ROUND(ead * 17000 / 1000000000, 2)                  AS ead_idr_miliar,
    ROUND(pd * 100, 2)                                  AS pd_pct,
    ROUND(GREATEST(lgd, 0) * 100, 2)                    AS lgd_pct,
    -- Expected Loss = PD × LGD × EAD
    ROUND(pd * GREATEST(lgd, 0) * ead * 17000
          / 1000000000, 2)                              AS expected_loss_idr_miliar,
    ROUND(pd * GREATEST(lgd, 0) * 100, 2)               AS el_rate_pct
FROM grade_stats
ORDER BY grade;


-- ============================================================
-- SECTION 5: COLLECTION & RECOVERY SEGMENTATION
-- Output: collection.csv
-- ============================================================

SELECT
    CASE
        WHEN loan_status = 'Fully Paid'
         AND collection_recovery_fee = 0
         AND recoveries = 0                             THEN '1. Self-Cure'
        WHEN loan_status = 'Fully Paid'
         AND recoveries > 0                             THEN '2. Collected - Full'
        WHEN loan_status = 'Charged Off'
         AND recoveries > 0                             THEN '3. Collected - Partial'
        WHEN loan_status = 'Charged Off'
         AND recoveries = 0                             THEN '4. Write-Off No Recovery'
        WHEN loan_status LIKE 'Late%'                   THEN '5. Active Delinquent'
        ELSE '6. Other'
    END                                                 AS collection_segment,
    COUNT(*)                                            AS loan_count,
    ROUND(SUM(funded_amnt) * 17000 / 1000000000, 2)    AS exposure_idr_miliar,
    ROUND(SUM(recoveries) * 17000 / 1000000000, 2)     AS recovered_idr_miliar,
    ROUND(
        COUNT(*) * 100.0 / SUM(COUNT(*)) OVER()
    , 2)                                                AS pct_of_portfolio
FROM accepted_loans
GROUP BY 1
ORDER BY 1;


-- ============================================================
-- SECTION 6: VINTAGE ANALYSIS
-- Default Rate per Cohort Year & Grade
-- Output: vintage.csv
-- ============================================================

SELECT
    DATE_TRUNC('year', issue_d)::DATE                   AS cohort_year,
    grade,
    COUNT(*)                                            AS total_loans,
    ROUND(
        SUM(CASE WHEN loan_status IN ('Charged Off','Default')
                 THEN 1 ELSE 0 END)
        * 100.0 / NULLIF(COUNT(*), 0)
    , 2)                                                AS default_rate_pct,
    ROUND(SUM(funded_amnt) * 17000 / 1000000000, 2)     AS total_funded_idr_miliar
FROM accepted_loans
WHERE issue_d IS NOT NULL
  AND grade IN ('A','B','C','D','E')
GROUP BY 1, 2
ORDER BY 1, 2;


-- ============================================================
-- SECTION 7: ADDITIONAL ANALYSIS
-- Query tambahan untuk insight lebih dalam
-- ============================================================

-- 7A. DTI Risk Segmentation
SELECT
    CASE
        WHEN dti < 10  THEN '1. 0-10% Low Risk'
        WHEN dti < 20  THEN '2. 10-20% Moderate'
        WHEN dti < 30  THEN '3. 20-30% High'
        WHEN dti < 40  THEN '4. 30-40% Very High'
        ELSE               '5. 40%+ Extreme'
    END                                                 AS dti_segment,
    COUNT(*)                                            AS total_loans,
    ROUND(AVG(int_rate), 2)                             AS avg_int_rate,
    ROUND(AVG((fico_range_low + fico_range_high) / 2.0), 0)
                                                        AS avg_fico,
    ROUND(
        SUM(CASE WHEN loan_status IN ('Charged Off','Default')
                 THEN 1 ELSE 0 END)
        * 100.0 / NULLIF(COUNT(*), 0)
    , 2)                                                AS default_rate_pct
FROM accepted_loans
WHERE dti IS NOT NULL
GROUP BY 1
ORDER BY 1;


-- 7B. Recovery Rate per Grade
SELECT
    grade,
    COUNT(CASE WHEN loan_status = 'Charged Off' THEN 1 END)
                                                        AS chargedoff_count,
    ROUND(SUM(CASE WHEN loan_status = 'Charged Off'
              THEN funded_amnt ELSE 0 END)
              * 17000 / 1000000000, 2)                  AS chargedoff_idr_miliar,
    ROUND(SUM(recoveries) * 17000 / 1000000000, 2)     AS recovered_idr_miliar,
    ROUND(
        SUM(recoveries) * 100.0
        / NULLIF(SUM(CASE WHEN loan_status = 'Charged Off'
                     THEN funded_amnt ELSE 0 END), 0)
    , 2)                                                AS recovery_rate_pct
FROM accepted_loans
GROUP BY grade
ORDER BY grade;


-- 7C. FICO vs Default Rate
SELECT
    CASE
        WHEN (fico_range_low + fico_range_high) / 2 < 620  THEN '1. < 620 (Poor)'
        WHEN (fico_range_low + fico_range_high) / 2 < 660  THEN '2. 620-659 (Fair)'
        WHEN (fico_range_low + fico_range_high) / 2 < 700  THEN '3. 660-699 (Good)'
        WHEN (fico_range_low + fico_range_high) / 2 < 740  THEN '4. 700-739 (Very Good)'
        ELSE                                                    '5. 740+ (Excellent)'
    END                                                 AS fico_segment,
    COUNT(*)                                            AS total_loans,
    ROUND(AVG(int_rate), 2)                             AS avg_int_rate,
    ROUND(
        SUM(CASE WHEN loan_status IN ('Charged Off','Default')
                 THEN 1 ELSE 0 END)
        * 100.0 / NULLIF(COUNT(*), 0)
    , 2)                                                AS default_rate_pct,
    ROUND(SUM(funded_amnt) * 17000 / 1000000000, 2)     AS total_funded_idr_miliar
FROM accepted_loans
WHERE fico_range_low IS NOT NULL
GROUP BY 1
ORDER BY 1;


-- ============================================================
-- SECTION 8: EXECUTIVE SUMMARY VIEW
-- Untuk koneksi langsung ke Power BI / Tableau
-- ============================================================

CREATE OR REPLACE VIEW vw_portfolio_dashboard AS
SELECT
    DATE_TRUNC('quarter', issue_d)::DATE                AS quarter,
    grade,
    purpose,
    term,
    application_type,
    addr_state,
    COUNT(*)                                            AS total_loans,
    ROUND(SUM(funded_amnt) * 17000 / 1000000000, 2)    AS total_funded_idr_miliar,
    ROUND(AVG(int_rate), 2)                             AS avg_int_rate,
    ROUND(AVG(dti), 2)                                  AS avg_dti,
    ROUND(AVG((fico_range_low + fico_range_high) / 2.0), 0)
                                                        AS avg_fico,
    SUM(CASE WHEN loan_status IN ('Charged Off','Default')
             THEN 1 ELSE 0 END)                         AS default_count,
    ROUND(
        SUM(CASE WHEN loan_status IN ('Charged Off','Default')
                 THEN 1 ELSE 0 END)
        * 100.0 / NULLIF(COUNT(*), 0)
    , 2)                                                AS default_rate_pct,
    ROUND(SUM(recoveries) * 17000 / 1000000000, 2)     AS total_recoveries_idr_miliar,
    ROUND(SUM(total_pymnt) * 17000 / 1000000000, 2)    AS total_payments_idr_miliar,
    ROUND(SUM(out_prncp) * 17000 / 1000000000, 2)      AS total_outstanding_idr_miliar
FROM accepted_loans
WHERE issue_d IS NOT NULL
GROUP BY 1, 2, 3, 4, 5, 6;

-- Jalankan view:
-- SELECT * FROM vw_portfolio_dashboard ORDER BY quarter, grade;