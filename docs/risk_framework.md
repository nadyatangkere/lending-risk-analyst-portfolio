# 📋 Lending Portfolio Risk Framework
### Calibrated Risk Threshold & Governance Framework
**Based on:** LendingClub Portfolio Analysis (2007–2018)  
**Context:** Applicable for GoTo Financial (GoPay Pinjam / GoPayLater)  
**Author:** Nadya Tangkere  
**Last Updated:** April 2026

---

## 1. Overview

Framework ini dibangun berdasarkan **analisis aktual** 2.26 juta data pinjaman LendingClub (2007–2018), bukan sekadar benchmark industri generik. Setiap threshold dikalibrasi dengan mempertimbangkan:

- Kondisi nyata portfolio yang dianalisis
- Standar regulasi OJK (POJK No. 40/2019)
- Best practice industri fintech lending Indonesia
- Konteks produk GoTo Financial

> ⚠️ **Penting:** Threshold berbeda untuk setiap produk. Framework ini harus disesuaikan per produk (GoPayLater vs GoPay Pinjam vs Kredit UMKM) karena profil risiko, tenor, dan borrower-nya berbeda.

---

## 2. Traffic Light System

```
🟢 GREEN  = Dalam toleransi, monitor rutin
🟡 AMBER  = Watch list, perlu investigasi & action plan
🔴 RED    = Kritis, eskalasi ke manajemen & immediate action
```

---

## 3. Core Risk Metrics & Threshold

### 3A. Portfolio Quality Metrics

| Metric | Definition | 🟢 Green | 🟡 Amber | 🔴 Red | Aktual Portfolio | Status |
|---|---|---|---|---|---|---|
| **Charge-Off Rate** | Charged Off / Total Disbursement | < 5% | 5–10% | > 10% | **13.8%** | 🔴 |
| **NPL Rate (DPD >90)** | Outstanding DPD90+ / Total Outstanding | < 3% | 3–5% | > 5% | ~1.2% | 🟢 |
| **DPD >30 Ratio** | Outstanding DPD30+ / Total Outstanding | < 5% | 5–8% | > 8% | ~0.85% | 🟢 |
| **DPD 1–30 Ratio** | Outstanding DPD1-30 / Total Outstanding | < 3% | 3–5% | > 5% | ~0.18% | 🟢 |
| **Grace Period Rate** | Grace Period / Total Loans | < 1% | 1–2% | > 2% | 0.30% | 🟢 |

> **Insight:** NPL Rate terlihat hijau, tapi Charge-Off Rate 13.8% menunjukkan bahwa masalah bukan di akun yang sedang delinquent sekarang — melainkan pada **akumulasi kerugian historis** yang tidak pernah di-recovery dengan baik.

---

### 3B. Loss & Recovery Metrics

| Metric | Definition | 🟢 Green | 🟡 Amber | 🔴 Red | Aktual Portfolio | Status |
|---|---|---|---|---|---|---|
| **Recovery Rate** | Recoveries / Charged Off Amount | > 20% | 10–20% | < 10% | **7.97%** | 🔴 |
| **Net Recovery Rate** | (Recoveries - Fee) / Charged Off | > 15% | 8–15% | < 8% | ~6.5% | 🔴 |
| **Write-Off No Recovery %** | Write-Off tanpa recovery / Total CO | < 2% | 2–5% | > 5% | **29.7%** | 🔴 |
| **Collection Fee Ratio** | Collection Fee / Total Recoveries | < 10% | 10–20% | > 20% | ~5% | 🟢 |
| **Loss Given Default (LGD)** | 1 - Recovery Rate per loan | < 70% | 70–85% | > 85% | **90–94%** | 🔴 |

> **Insight:** LGD di atas 90% untuk semua grade adalah **alarm terbesar** dalam portfolio ini. Ini berarti ketika borrower default, hampir tidak ada yang bisa di-recover — mengindikasikan tidak ada collateral, tidak ada guarantor, dan collection strategy yang sangat lemah.

---

### 3C. Expected Loss Metrics (IFRS 9 Framework)

| Metric | Definition | 🟢 Green | 🟡 Amber | 🔴 Red | Aktual Portfolio | Status |
|---|---|---|---|---|---|---|
| **EL Rate — Grade A** | PD × LGD Grade A | < 5% | 5–8% | > 8% | **3.58%** | 🟢 |
| **EL Rate — Grade B** | PD × LGD Grade B | < 8% | 8–12% | > 12% | **8.32%** | 🟡 |
| **EL Rate — Grade C** | PD × LGD Grade C | < 10% | 10–15% | > 15% | **13.74%** | 🟡 |
| **EL Rate — Grade D** | PD × LGD Grade D | < 12% | 12–20% | > 20% | **19.31%** | 🟡 |
| **EL Rate — Grade E** | PD × LGD Grade E | < 15% | 15–25% | > 25% | **26.25%** | 🔴 |
| **EL Rate — Grade F** | PD × LGD Grade F | < 20% | 20–30% | > 30% | **33.41%** | 🔴 |
| **EL Rate — Grade G** | PD × LGD Grade G | < 20% | 20–30% | > 30% | **36.50%** | 🔴 |
| **Total EL / Portfolio** | Total EL / Total Outstanding | < 5% | 5–10% | > 10% | **~13%** | 🔴 |

---

### 3D. Credit Policy Metrics

| Metric | Definition | 🟢 Green | 🟡 Amber | 🔴 Red | Aktual Portfolio | Status |
|---|---|---|---|---|---|---|
| **Grade F–G Concentration** | Grade F+G / Total Loans | < 2% | 2–5% | > 5% | ~2.5% | 🟡 |
| **Grade D–G Concentration** | Grade D-G / Total Loans | < 15% | 15–25% | > 25% | ~24% | 🟡 |
| **Avg DTI — Approved Loans** | Average DTI borrower disetujui | < 20% | 20–30% | > 30% | ~18% | 🟢 |
| **Avg FICO — Grade C** | Average FICO score Grade C | > 680 | 660–680 | < 660 | ~695 | 🟢 |
| **Vintage Default Rate 12M** | Default rate cohort dalam 12 bulan | < 4% | 4–7% | > 7% | **varies** | 🟡 |

---

### 3E. Collection Performance Metrics

| Metric | Definition | 🟢 Green | 🟡 Amber | 🔴 Red | Aktual Portfolio | Status |
|---|---|---|---|---|---|---|
| **Roll Rate DPD 1–30 → 31–60** | % akun yang roll ke bucket berikutnya | < 20% | 20–35% | > 35% | N/A* | — |
| **Roll Rate DPD 31–60 → 61–90** | % akun yang roll ke bucket berikutnya | < 25% | 25–40% | > 40% | N/A* | — |
| **Self-Cure Rate** | % borrower bayar sendiri tanpa intervensi | > 40% | 25–40% | < 25% | **55%** | 🟢 |
| **Collection Contact Rate** | % akun delinquent yang berhasil dihubungi | > 80% | 60–80% | < 60% | N/A* | — |
| **Promise to Pay Rate** | % akun yang berjanji bayar setelah dihubungi | > 60% | 40–60% | < 40% | N/A* | — |
| **Promise Kept Rate** | % akun yang menepati janji bayar | > 70% | 50–70% | < 50% | N/A* | — |

> *N/A: Data tidak tersedia di dataset LendingClub publik. Di implementasi nyata (GoTo), metrics ini harus ditracking dari sistem collection.

---

## 4. Risk-Based Pricing Framework

Pricing yang benar harus **mengkompensasi seluruh komponen risiko**. Formula:

```
Minimum Interest Rate = Cost of Fund + Expected Loss Rate + Operating Cost + Profit Margin
```

### Rekomendasi Minimum Rate per Grade

| Grade | Cost of Fund | EL Rate | Operating Cost | Profit Margin | Min Rate | Rate Aktual | Gap |
|---|---|---|---|---|---|---|---|
| A | 8% | 3.58% | 2% | 2% | **15.58%** | 12.42% | -3.16% |
| B | 8% | 8.32% | 2% | 2% | **20.32%** | 12.97% | -7.35% |
| C | 8% | 13.74% | 2% | 2% | **25.74%** | ~14% | -11.74% |
| D | 8% | 19.31% | 2% | 2% | **31.31%** | ~17% | -14.31% |
| E | 8% | 26.25% | 2% | 2% | **38.25%** | ~19% | -19.25% |
| F | 8% | 33.41% | 2% | 2% | **45.41%** | ~21% | -24.41% |
| G | 8% | 36.50% | 2% | 2% | **48.50%** | ~22% | -26.50% |

> **Kesimpulan Kritis:** Seluruh grade mengalami **underpricing** — bunga yang dikumpulkan tidak cukup untuk menutup expected loss. Ini adalah bukti sistemik bahwa model pricing perlu di-rebuild dari awal.

---

## 5. Portfolio Concentration Limits

Untuk mencegah konsentrasi risiko berlebih pada satu segmen:

| Grade | Max % New Disbursement | Rationale |
|---|---|---|
| A | 30% | Low risk, tapi terlalu banyak berarti revenue rendah |
| B | 30% | Sweet spot risk-return |
| C | 25% | Acceptable dengan monitoring ketat |
| D | 10% | High risk, batasi volume |
| E | 4% | Very high risk, minimal exposure |
| F | 1% | Near-moratorium |
| G | 0% | **Moratorium** — EL rate tidak sustainable |

---

## 6. Early Warning System (EWS)

### Level 1 — Green Flag (Monitor)
Trigger ketika borrower menunjukkan 1 sinyal berikut:
- FICO turun 20–30 poin dalam 3 bulan
- Revolving utilization naik 10–20%
- Satu missed payment (DPD 1–15)
- Inquiry credit bureau meningkat 2–3x dalam 1 bulan

**Action:** Automated reminder, soft collection outreach

### Level 2 — Amber Flag (Watch List)
Trigger ketika borrower menunjukkan 2+ sinyal atau:
- FICO turun >30 poin dalam 3 bulan
- Revolving utilization naik >20%
- DPD 16–30
- Perubahan pola pembayaran (dari full payment ke minimum payment)

**Action:** Personal outreach, offer payment restructuring, flag untuk review

### Level 3 — Red Flag (Immediate Action)
Trigger ketika:
- DPD >30
- FICO turun >50 poin dalam 3 bulan
- Multiple missed payments
- Sudden spike in credit bureau inquiries (kemungkinan financial distress)

**Action:** Eskalasi ke collection team, offer hardship program, legal notice untuk high-value accounts

---

## 7. Collection Strategy Framework

### Segmentasi Berdasarkan DPD & Outstanding

```
┌─────────────────┬────────────────────┬──────────────────────────────────────┐
│   DPD Bucket    │  Outstanding       │  Strategy                            │
├─────────────────┼────────────────────┼──────────────────────────────────────┤
│ DPD 1–15        │ Semua              │ Automated SMS/WhatsApp reminder       │
│ DPD 16–30       │ < Rp5 juta         │ Automated + chatbot outreach          │
│ DPD 16–30       │ Rp5–50 juta        │ Personal call, payment arrangement    │
│ DPD 16–30       │ > Rp50 juta        │ Dedicated collector, restructuring    │
│ DPD 31–60       │ < Rp5 juta         │ Settlement offer (bayar 80%)          │
│ DPD 31–60       │ Rp5–50 juta        │ Restructuring: extend tenor           │
│ DPD 31–60       │ > Rp50 juta        │ Senior collector + legal warning      │
│ DPD 61–90       │ Semua              │ Final settlement offer (bayar 60–70%) │
│ DPD 91–180      │ < Rp10 juta        │ Sell to debt collector                │
│ DPD 91–180      │ > Rp10 juta        │ Legal action + internal recovery      │
│ DPD 180+        │ < Rp5 juta         │ Write-off                             │
│ DPD 180+        │ > Rp5 juta         │ Legal enforcement + write-off         │
└─────────────────┴────────────────────┴──────────────────────────────────────┘
```

### Target Recovery Rate per Bucket

| DPD Bucket | Current Rate | Target 6 Bulan | Target 12 Bulan |
|---|---|---|---|
| DPD 1–30 | ~0% (self-cure) | Self-cure 45% | Self-cure 50% |
| DPD 31–60 | ~15% | 25% | 35% |
| DPD 61–90 | ~8% | 15% | 22% |
| DPD 91–180 | ~5% | 12% | 18% |
| Charged Off | **7.97%** | **15%** | **20%** |

---

## 8. Reporting Cadence

| Frequency | Report | Audience | Key Metrics |
|---|---|---|---|
| **Harian** | DPD Snapshot | Collection Team | New delinquency count, DPD movement |
| **Mingguan** | Collection Performance | Collection Manager | Roll rate, contact rate, PTP rate |
| **Bulanan** | Portfolio Quality Report | Risk Committee | NPL, Charge-off, Recovery Rate, EL |
| **Bulanan** | Vintage Report | Credit Policy Team | Default rate per cohort |
| **Quarterly** | Credit Policy Review | C-Level | Scorecard validation, policy update |
| **Semi-annual** | IFRS 9 Provisioning | CFO, Regulator | EL vs Provision coverage ratio |

---

## 9. Governance & Escalation Path

```
Level 1 — Analyst
└── Monitor metrics harian, flag anomali, update dashboard

Level 2 — Risk Manager  
└── Investigasi anomali, approve restructuring < Rp50 juta
    Eskalasi jika: metric masuk Amber zone

Level 3 — Head of Risk
└── Approve policy changes, restructuring Rp50–500 juta
    Eskalasi jika: metric masuk Red zone

Level 4 — Risk Committee (C-Level)
└── Approve moratorium, major policy overhaul
    Convene jika: 2+ core metrics masuk Red zone simultaneously

Level 5 — Board of Directors
└── Strategic risk appetite setting, regulatory reporting
    Convene jika: Systemic risk identified
```

---

## 10. Current Portfolio Assessment Summary

Berdasarkan data aktual LendingClub 2007–2018:

```
OVERALL PORTFOLIO HEALTH SCORE: 🔴 CRITICAL

Core Issues:
🔴 Charge-Off Rate    : 13.8%   (threshold: <5%)
🔴 Recovery Rate      : 7.97%   (threshold: >20%)
🔴 LGD                : 90-94%  (threshold: <70%)
🔴 Total Expected Loss: Rp74.8T (13% of portfolio)
🔴 Write-Off No Recov : Rp23.5T (29.7% of all CO)

Watch List:
🟡 Grade D–G Concentration : 24% (threshold: <15%)
🟡 EL Rate Grade B–D       : 8-19% (approaching Red)
🟡 Grade F–G Concentration : 2.5% (approaching Red)

In Tolerance:
🟢 NPL Rate (DPD 90+) : ~1.2%
🟢 Self-Cure Rate     : 55%
🟢 EL Rate Grade A    : 3.58%
🟢 Avg DTI            : ~18%
```

---

## 11. Disclaimer

Framework ini dibuat untuk keperluan **portfolio analisis dan edukasi** berdasarkan dataset publik LendingClub. Threshold yang digunakan mengacu pada kombinasi:
- Standar industri perbankan dan fintech Indonesia
- Regulasi OJK (POJK No. 40/2019 tentang Kualitas Aset)
- Kalibrasi berdasarkan data aktual portfolio yang dianalisis

Implementasi di perusahaan nyata harus disesuaikan dengan:
- Risk appetite perusahaan yang ditetapkan Board
- Regulasi OJK yang berlaku saat implementasi
- Karakteristik produk dan borrower yang spesifik

---

*Document Version: 1.0 | April 2026*