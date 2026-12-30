# CITADEL independent copy (pull). Read-only SFTP, key-only, LAN-only. Writes ONLY under D:\Backups\citadel.
# Never touches other folders. Every downloaded file is verified (SHA-256) before it is kept.
$ErrorActionPreference = 'Stop'
$base = 'D:\Backups\citadel'
$key  = Join-Path $env:USERPROFILE '.ssh\backup_pull'
$kh   = Join-Path $env:USERPROFILE '.ssh\backup_known_hosts'
$srv  = 'backupuser@192.0.2.10'
$log  = Join-Path $base 'pull.log'
function Log($m) { $line = "{0} {1}" -f (Get-Date -Format 's'), $m; Add-Content -Path $log -Value $line; Write-Host $line }
$opts = @('-i', $key, '-o', 'BatchMode=yes', '-o', 'StrictHostKeyChecking=yes', '-o', "UserKnownHostsFile=$kh", '-o', 'IdentitiesOnly=yes', '-o', 'ConnectTimeout=15')
try {
    New-Item -ItemType Directory -Force $base | Out-Null
    Get-ChildItem $base -Recurse -Filter '*.part' -ErrorAction SilentlyContinue | Remove-Item -Force
    Log 'start'
    $mf = Join-Path $base 'MANIFEST.tsv'
    $b1 = Join-Path $env:TEMP 'citadel-pull-1.txt'
    "get manifest/MANIFEST.tsv `"$($mf -replace '\\','/')`"" | Set-Content $b1 -Encoding ascii
    & sftp @opts -b $b1 $srv *> $null
    if ($LASTEXITCODE -ne 0) { throw 'manifest download failed (server down, key rejected or host key changed)' }
    $rows = Get-Content $mf | Where-Object { $_ } | ForEach-Object { $p = $_ -split "`t"; [pscustomobject]@{ Rel = $p[0]; Size = [int64]$p[1]; Hash = $p[2] } }
    if (-not $rows) { throw 'empty manifest' }
    $need = @($rows | Where-Object { $l = Join-Path $base ($_.Rel -replace '/', '\'); -not (Test-Path $l) -or (Get-Item $l).Length -ne $_.Size })
    $needBytes = ($need | Measure-Object Size -Sum).Sum; if (-not $needBytes) { $needBytes = 0 }
    $free = (Get-PSDrive D).Free
    Log ("manifest {0} files, {1} to fetch ({2:N1} GB), D: free {3:N0} GB" -f $rows.Count, $need.Count, ($needBytes / 1GB), ($free / 1GB))
    if ($free -lt ($needBytes + 50GB)) { throw 'not enough free space on D: (need transfer size + 50 GB)' }
    if ($need.Count -gt 0) {
        $b2 = Join-Path $env:TEMP 'citadel-pull-2.txt'
        $lines = foreach ($r in $need) { $l = Join-Path $base ($r.Rel -replace '/', '\'); New-Item -ItemType Directory -Force (Split-Path $l) | Out-Null; "get `"$($r.Rel)`" `"$(($l + '.part') -replace '\\','/')`"" }
        $lines | Set-Content $b2 -Encoding ascii
        & sftp @opts -b $b2 $srv *> $null
        if ($LASTEXITCODE -ne 0) { Log "sftp reported errors (exit $LASTEXITCODE); verifying what arrived" }
    }
    $bad = 0
    foreach ($r in $need) {
        $l = Join-Path $base ($r.Rel -replace '/', '\'); $part = $l + '.part'
        if (-not (Test-Path $part)) { Log "MISSING $($r.Rel)"; $bad++; continue }
        $want = if ($r.Hash -eq '-') { [IO.Path]::GetFileName($r.Rel).ToLower() } else { $r.Hash.ToLower() }
        $got = (Get-FileHash -Algorithm SHA256 $part).Hash.ToLower()
        if ($got -eq $want -and (Get-Item $part).Length -eq $r.Size) { Move-Item -Force $part $l } else { Log "HASH MISMATCH $($r.Rel)"; Remove-Item -Force $part; $bad++ }
    }
    # retention: mirror the manifest, anything under $base that is not listed gets deleted
    $keep = @{}; foreach ($r in $rows) { $keep[(Join-Path $base ($r.Rel -replace '/', '\')).ToLower()] = 1 }
    Get-ChildItem $base -Recurse -File | Where-Object { $_.Name -notin 'pull.log', 'MANIFEST.tsv', 'pull-backups.ps1' -and -not $keep.ContainsKey($_.FullName.ToLower()) } | ForEach-Object { Log "retention: removing $($_.FullName)"; Remove-Item -Force $_.FullName }
    if ($bad -gt 0) { throw "$bad file(s) failed verification" }
    Set-Content (Join-Path $base 'LAST_SUCCESS.txt') (Get-Date -Format 's')
    Log ("done OK, {0} fetched" -f $need.Count)
} catch {
    Log ("FAILED: " + $_.Exception.Message)
    exit 1
}
