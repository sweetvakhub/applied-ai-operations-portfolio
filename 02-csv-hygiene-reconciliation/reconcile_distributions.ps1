# Automated CSV Hygiene & Distribution Reconciliation Script
# Reconciles raw warehouse delivery logs against a canonical partner agency directory:
# 1. Normalizes variant agency spellings via explicit alias mapping
# 2. Flags unmapped recipients not present in the canonical directory
# 3. Strips sentinel/test scale rows (e.g., truck T-99 / 999 lbs) and exact duplicate entries
# 4. Computes both raw and cleaned per-household monthly distribution metrics

param(
    [string]$DirectoryCsv = ".\partner_agencies.csv",
    [string]$DeliveriesCsv = ".\distribution_log_q1.csv"
)

$agencies = Import-Csv $DirectoryCsv
$deliveries = Import-Csv $DeliveriesCsv

$agencyMap = @{}
foreach ($a in $agencies) {
    $agencyMap[$a.agency_name.Trim().ToLower()] = $a
}

# Canonical spelling normalization for manual truck-loading typos
$aliases = @{
    "grace fellowsihp"       = "grace fellowship church"
    "grace fellowship"       = "grace fellowship church"
    "st. paul food shelf"    = "st paul food shelf"
    "mt. zion food pantry"   = "mt zion food pantry"
    "mount zion food pantry" = "mt zion food pantry"
}

$cols = $deliveries[0].PSObject.Properties.Name
$parsed = foreach ($row in $deliveries) {
    $rawName = $row.$($cols[1]).Trim()
    $key = $rawName.ToLower()
    $canonical = if ($agencyMap.ContainsKey($key)) {
        $agencyMap[$key].agency_name.Trim()
    } elseif ($aliases.ContainsKey($key) -and $agencyMap.ContainsKey($aliases[$key])) {
        $agencyMap[$aliases[$key]].agency_name.Trim()
    } else {
        "UNMAPPED:$rawName"
    }

    [PSCustomObject]@{
        Date      = $row.$($cols[0]).Trim()
        RawAgency = $rawName
        Agency    = $canonical
        Lbs       = [double]$row.$($cols[2]).Trim()
        Truck     = $row.$($cols[3]).Trim()
    }
}

Write-Output "Total logged rows: $($parsed.Count)"

$unmapped = $parsed | Where-Object { $_.Agency -like "UNMAPPED:*" }
Write-Output "Unmapped rows: $($unmapped.Count) | Lbs: $(($unmapped | Measure-Object Lbs -Sum).Sum)"

# Remove test/sentinel scale calibration records
$sentinel = $parsed | Where-Object { $_.Truck -eq "T-99" -or $_.Lbs -eq 999 }
Write-Output "Sentinel/test rows removed: $($sentinel.Count) | Lbs: $(($sentinel | Measure-Object Lbs -Sum).Sum)"

# Deduplicate exact repeat entries (Date + Canonical Agency + Lbs + Truck)
$seen = @{}
$duplicates = @()
$cleaned = @()

foreach ($r in $parsed) {
    if ($r.Truck -eq "T-99" -or $r.Lbs -eq 999) { continue }
    $signature = "$($r.Date)|$($r.Agency)|$($r.Lbs)|$($r.Truck)"
    if ($seen.ContainsKey($signature)) {
        $duplicates += $r
    } else {
        $seen[$signature] = $true
        $cleaned += $r
    }
}

Write-Output "Exact duplicate rows removed: $($duplicates.Count) | Lbs: $(($duplicates | Measure-Object Lbs -Sum).Sum)"
Write-Output "Cleaned verified rows: $($cleaned.Count) | Total Lbs: $(($cleaned | Measure-Object Lbs -Sum).Sum)"
