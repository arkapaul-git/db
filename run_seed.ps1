<#
.SYNOPSIS
    Cross-platform PowerShell Runner for MySQL Seeding Suite
.DESCRIPTION
    Runs seed.py with optional arguments or falls back to importing seed_data.sql.
#>

param(
    [string]$HostName = "127.0.0.1",
    [int]$Port = 3306,
    [string]$User = "root",
    [string]$Password = "",
    [string]$Database = "ecommerce_seed_db",
    [switch]$SqlOnly
)

Write-Host "==========================================================" -ForegroundColor Cyan
Write-Host "       MySQL Database Seeding Suite (PowerShell)          " -ForegroundColor Cyan
Write-Host "==========================================================" -ForegroundColor Cyan

$pythonCmd = Get-Command python -ErrorAction SilentlyContinue

if ($pythonCmd) {
    Write-Host "[INFO] Executing seed.py with Python..." -ForegroundColor Green
    $argsList = @()
    if ($SqlOnly) { $argsList += "--sql-only" }
    if ($PSBoundParameters.ContainsKey('HostName')) { $argsList += "--host", $HostName }
    if ($PSBoundParameters.ContainsKey('Port')) { $argsList += "--port", $Port }
    if ($PSBoundParameters.ContainsKey('User')) { $argsList += "--user", $User }
    if ($PSBoundParameters.ContainsKey('Password')) { $argsList += "--password", $Password }
    if ($PSBoundParameters.ContainsKey('Database')) { $argsList += "--database", $Database }

    & python seed.py @argsList
} else {
    Write-Host "[WARN] Python was not found in PATH." -ForegroundColor Yellow
    $mysqlCmd = Get-Command mysql -ErrorAction SilentlyContinue
    if ($mysqlCmd) {
        Write-Host "[INFO] Importing seed_data.sql directly via MySQL CLI..." -ForegroundColor Green
        & mysql -h $HostName -P $Port -u $User -p $Database -e "source seed_data.sql"
    } else {
        Write-Host "[ERROR] Neither Python nor mysql CLI was found in PATH." -ForegroundColor Red
        Write-Host "[INFO] Open MySQL Workbench or phpMyAdmin and execute 'seed_data.sql' manually." -ForegroundColor Yellow
    }
}
