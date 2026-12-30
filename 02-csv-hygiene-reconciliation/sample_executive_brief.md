# Q1 Distribution Reconciliation — Executive Brief (Sanitized Case Study)

## Summary of Findings

A programmatic reconciliation of **696 raw Q1 delivery records** against the **47-agency partner directory** uncovered **61,120 lbs** of distorted or unmapped volume in the raw export (**621,677 lbs** raw vs. **560,557 lbs** verified across the 47 canonical partner agencies, plus **812 lbs** logged to an unmapped recipient).

When uncleaned raw figures were aggregated at the county level, **Ellis County** appeared **+1.4% over plan** (`29.8` vs. `29.4` lbs/family/month). After removing scale-calibration test entries (`T-99` / `999 lbs`) and duplicate Ellis County records, **Ellis County was actually -18.3% under plan (`24.0` lbs/family/month)**—confirming regional under-allocation that raw exports had masked.

---

## By County — Lbs per Family per Month (Cleaned)

| County | Planned | Jan | Feb | Mar | Q1 Avg | vs Plan |
|---|---:|---:|---:|---:|---:|---:|
| Harlan | 41.9 | 42.7 | 42.0 | 33.5 | 39.4 | -6.1% |
| Price | 39.5 | 40.0 | 38.8 | 30.6 | 36.4 | -7.8% |
| Ellis | 29.4 | 25.5 | 26.4 | 20.2 | 24.0 | -18.3% |

---

## Data Hygiene Issues Isolated by `reconcile_distributions.ps1`

1. **Test/Sentinel Rows (`T-99` / `999 lbs`):** 48 rows dated `2026-03-01` logged exactly `999 lbs` on truck `T-99` (**47,952 lbs** total), artificially inflating March across all counties.
2. **Exact Duplicate Deliveries:** 18 duplicate rows (matching date, agency, pounds, and truck—all in Ellis County, totaling **12,356 lbs**) skewed Ellis County's raw average above plan.
3. **Unstandardized Agency Spellings:** Manual truck-loading entries split deliveries across variant spellings (`Grace Fellowsihp`, `Grace Fellowship`, `Mt. Zion Food Pantry`, `Mount Zion Food Pantry`, `St. Paul Food Shelf`), creating false under-allocation rankings until normalized against the canonical directory.
4. **Unmapped Recipient:** One `812-lb` delivery (`2026-02-17`, truck `T-14`) was logged to an entity not listed in the 47-agency partner directory.
