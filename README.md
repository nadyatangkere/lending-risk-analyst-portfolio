# Lending Portfolio Risk Analysis
### A Data-Driven Risk Management Study 

**Author:** Nadya Tangkere  
**Role Target:** Lending Risk Analyst  
**Dataset:** LendingClub (2007–2018) | 2.26 Million Loans  
**Tools:** PostgreSQL · Power BI · Python  

---

## 📌 Business Context

Perusahaan fintech lending menghadapi tantangan fundamental yang sama dengan LendingClub: bagaimana menyalurkan kredit secara masif ke jutaan borrower — banyak di antaranya *unbanked* atau *underbanked* — sambil menjaga kualitas portofolio tetap sehat dan kerugian tetap terkendali.

Proyek ini mensimulasikan pekerjaan seorang **Lending Risk Analyst** yang ditugaskan untuk:

1. Mengidentifikasi kondisi kesehatan portofolio secara menyeluruh
2. Menemukan akar masalah di balik tingginya charge-off rate
3. Memberikan rekomendasi strategis berbasis data untuk memperbaiki credit policy, collection strategy, dan risk-based pricing

---

## 🗂️ Dataset

| Attribute | Detail |
|---|---|
| **Source** | [LendingClub Loan Data — Kaggle](https://www.kaggle.com/datasets/wordsforthewise/lending-club) |
| **Period** | 2007 – 2018 Q4 |
| **Total Records** | ~2.26 juta pinjaman |
| **Total Features** | 151 kolom |
| **Database** | PostgreSQL 16 |
| **Key Tables** | `accepted_loans`, `rejected_loans`, `loan_snapshots` |

### Kategori Fitur Utama
- **Identitas & Metadata:** loan_id, member_id, issue_date, grade, sub_grade
- **Credit Bureau:** FICO score, DTI, delinquency history, inquiry count
- **Payment & Outstanding:** total_pymnt, recoveries, collection_recovery_fee
- **Behavioral:** hardship_flag, debt_settlement_flag, settlement_status
- **Joint Application:** sec_app_fico, dti_joint, revol_bal_joint

---

## 🔧 Tech Stack & Methodology

```
Data Pipeline:
CSV (Kaggle) → Python (pandas) → PostgreSQL → Power BI

Tools:
├── PostgreSQL 16    : Database & SQL Analysis
├── Python 3.10      : ETL Pipeline (pandas, sqlalchemy, psycopg2)
├── Power BI Desktop : Dashboard & Visualization
└── pgAdmin 4        : Database Management
```

### ETL Process
Data mentah dari Kaggle memiliki format tanggal `Mon-YYYY` (contoh: `Dec-2015`) yang tidak kompatibel dengan PostgreSQL. Pipeline Python dibangun untuk:
- Membaca CSV dalam chunks 5,000 baris agar RAM tidak overload
- Mengkonversi format tanggal secara otomatis sebelum insert
- Menangani error per-row agar proses import tidak berhenti di tengah jalan

---

## 📊 Key Findings

### 1. Portfolio Overview

| Metric | Value | Status |
|---|---|---|
| Total Loans | 2,260,114 | — |
| Total Portfolio | Rp577,654 Miliar | — |
| Charged Off Amount | Rp80,961 Miliar | 🔴 Kritis |
| Recovery Rate | 7.97% | 🔴 Di bawah threshold |
| Unrecovered Loss | Rp74,506 Miliar | 🔴 Sangat Kritis |
| Active Delinquent (DPD 31-120) | Rp4,869 Miliar | ⚠️ Watch List |

---

### 2. Expected Loss per Grade (PD × LGD × EAD)

| Grade | Total Loans | EAD (IDR M) | PD | LGD | Expected Loss (IDR M) | EL Rate |
|---|---|---|---|---|---|---|
| A | 415,648 | 102,761 | 3.82% | 93.74% | 3,680 | 3.58% |
| B | 658,453 | 157,798 | 8.93% | 93.18% | 13,130 | 8.32% |
| C | 648,020 | 164,347 | 14.87% | 92.37% | 22,574 | 13.74% |
| D | 330,386 | 88,434 | 21.03% | 91.80% | 17,073 | 19.31% |
| E | 150,231 | 45,315 | 28.82% | 91.07% | 11,894 | 26.25% |
| F | 45,740 | 15,045 | 37.00% | 90.30% | 5,027 | 33.41% |
| G | 11,436 | 3,954 | 40.55% | 90.01% | 1,443 | 36.50% |
| **Total** | **2,260,114** | **577,654** | — | — | **74,821** | — |

**Critical Finding:** LGD konsisten di atas 90% untuk semua grade — artinya ketika borrower default, hampir seluruh outstanding **tidak bisa di-recover**. Ini mengindikasikan lemahnya strategi collection dan tidak adanya collateral yang memadai.

---

### 3. Collection Segmentation

| Segment | Loans | Exposure (IDR M) | Recovery (IDR M) | % Portfolio |
|---|---|---|---|---|
| Self-Cure | 1,244,227 | 299,886 | 0 | 55.06% |
| Collected - Partial | 214,739 | 57,449 | 6,455 | 9.50% |
| Write-Off No Recovery | 90,598 | 23,512 | 0 | 4.01% |
| Active Delinquent | 20,112 | 5,906 | 0 | 0.89% |

**Critical Finding:** **Rp23,512 Miliar di-write off tanpa recovery sama sekali** — ini adalah uang yang hilang permanen tanpa upaya collection apapun. Dengan recovery rate industri yang baik di 15-25%, seharusnya setidaknya Rp3,500-5,800 Miliar dari angka ini masih bisa di-recover.

---

### 4. Vintage Analysis — Default Rate Trend

Berdasarkan analisis cohort 2007–2018:

- **Grade C–E** secara konsisten memiliki default rate **14-34%** sepanjang semua cohort
- **Cohort 2015** adalah tahun dengan volume tertinggi sekaligus default rate tertinggi — menandakan ekspansi agresif tanpa pengetatan credit policy
- **Post-2016** terlihat slight improvement — kemungkinan karena mulai ada policy tightening
- **Grade A** relatif stabil di 3.8-6.6% — satu-satunya grade yang masih dalam toleransi

---

## 🔍 Root Cause Analysis

### Masalah 1 — Credit Scoring Tidak Efektif
Model scoring yang ada **gagal membedakan** risiko aktual antar grade. Spread interest rate hanya 3% antara Grade A (12.42%) dan Grade G (~20%), padahal spread expected loss-nya mencapai **33%** (3.58% vs 36.50%). Pricing tidak mengkompensasi risiko.

### Masalah 2 — Collection Strategy Reaktif, Bukan Proaktif
90,598 akun senilai Rp23.5T di-write off tanpa recovery — menandakan **tidak ada early intervention** sebelum akun masuk bucket 180+ DPD. Tim collection baru bergerak setelah kerugian terjadi, bukan sebelumnya.

### Masalah 3 — Ekspansi Tanpa Risk Gate
Cohort 2015 menunjukkan volume disbursement tertinggi dengan default rate tertinggi — classic symptom dari **growth over risk** mindset. Credit policy tidak diperketat meski data historis sudah menunjukkan tren memburuk sejak 2011.

---

## 💡 Strategic Recommendations

### Immediate Action (0–30 Hari)
1. **Portfolio Triage:** Fokus collection intensif pada DPD 31-120 (Rp4,869M) — golden window sebelum masuk Charged Off
2. **Moratorium Grade F & G:** EL rate 33-36% tidak sustainable — hentikan sementara sampai model diperbaiki
3. **Recovery Campaign:** 90,598 akun write-off tanpa recovery perlu dikerjakan ulang — target minimum recovery 15%

### Short Term (30–90 Hari)
1. **Rebuild Credit Scorecard:** Integrasikan behavioral data (payment pattern, app usage) sebagai additional feature. Target: Gini > 0.45, KS > 35%
2. **Risk-Based Pricing Redesign:**
   ```
   Minimum Rate = Cost of Fund + (PD × LGD) + Operating Cost + Profit Margin
   Grade D minimum: 8% + 19.31% + 2% + 2% = 31.31%
   Grade G minimum: 8% + 36.50% + 2% + 2% = 48.50%
   ```
3. **Early Warning System:** Flag borrower Current yang berisiko migrate ke delinquent berdasarkan FICO drift, utilization spike, dan payment behavior

### Medium Term (90–180 Hari)
1. **Collection Strategy Redesign:** Target recovery rate 18-22% dalam 6 bulan
2. **Portfolio Concentration Limit:** Grade D max 10%, Grade E max 4%, Grade F-G max 1%
3. **IFRS 9 Provisioning Review:** Pastikan provision ≥ Total Expected Loss (Rp74,821M)

---

## 📈 Dashboard

![Lending Portfolio Risk Dashboard](dashboard/dashboard_screenshot.png)

Dashboard mencakup:
- **KPI Cards:** Total Loans, Total Portfolio, Charged Off Amount, Recovery Rate
- **DPD Bucket Chart:** Distribusi outstanding per bucket keterlambatan
- **Expected Loss Chart:** EL per grade dengan gradient risiko
- **Collection Segmentation:** Donut chart outcome collection
- **Vintage Analysis:** Default rate trend per cohort year & grade

---

## SQL Queries

Semua analisis dilakukan menggunakan PostgreSQL dengan query yang mencakup:

```sql
-- Contoh: Expected Loss Calculation (PD × LGD × EAD)
WITH grade_stats AS (
    SELECT
        grade,
        COUNT(*)                                        AS total_loans,
        SUM(funded_amnt)                                AS ead,
        ROUND(
            SUM(CASE WHEN loan_status IN ('Charged Off','Default')
                     THEN 1 ELSE 0 END)
            * 1.0 / NULLIF(COUNT(*), 0)
        , 4)                                            AS pd,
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
    ROUND(ead * 17000 / 1000000000, 2)                  AS ead_idr_miliar,
    ROUND(pd * 100, 2)                                  AS pd_pct,
    ROUND(GREATEST(lgd, 0) * 100, 2)                    AS lgd_pct,
    ROUND(pd * GREATEST(lgd, 0) * ead * 17000
          / 1000000000, 2)                              AS expected_loss_idr_miliar,
    ROUND(pd * GREATEST(lgd, 0) * 100, 2)               AS el_rate_pct
FROM grade_stats
ORDER BY grade;
```

Lihat file lengkap di: [`sql/lending_club_postgresql_full.sql`](sql/lending_club_postgresql_full.sql)

---

## Repository Structure

```
lending-risk-analyst-portfolio/
│
├── README.md                             ← You are here
│
├── sql/
│   └── lending_club_postgresql_full.sql  ← Schema DDL + 8 sections query
│
├── data/
│   ├── dpd_bucket.csv                    ← DPD aging bucket analysis
│   ├── expected_loss.csv                 ← PD × LGD × EAD per grade
│   ├── collection.csv                    ← Collection segmentation
│   └── vintage.csv                       ← Default rate by cohort & grade
│
├── dashboard/
│   ├── dashboard_screenshot.jpg          ← Power BI dashboard screenshot
│   └── dashborad master.pbix             ← Power BI source file
│
└── docs/
    └── risk_framework.md                 ← Risk threshold framework
```

---

## 🚀 How to Reproduce

### 1. Setup Database
```bash
# Buat database PostgreSQL
createdb lending_club_db

# Jalankan schema DDL
psql -d lending_club_db -f sql/lending_club_postgresql_full.sql
```

### 2. Import Data
```python
# Install dependencies
pip install pandas sqlalchemy psycopg2-binary

# Jalankan import script
python import_lending.py
```

### 3. Run Analysis Queries
Buka pgAdmin → connect ke `lending_club_db` → jalankan query di folder `sql/`

### 4. Open Dashboard
Buka file `dashboard/dashborad master.pbix` menggunakan Power BI Desktop

---

## 📬 Contact

**Nadya Tangkere**  
Aspiring Lending Risk Analyst  
📧 nadyatangkere@gmail.com  
💼 www.linkedin.com/in/nadyatangkere

---

*This portfolio project is for educational purposes, demonstrating data analysis capabilities in the context of lending risk management.*