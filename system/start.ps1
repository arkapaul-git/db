<#
.SYNOPSIS
    Launcher script for DPIA Privacy Benchmark & Ingestion Studio
#>

Write-Host "==========================================================" -ForegroundColor Cyan
Write-Host "   DPIA Benchmark & Privacy Data Processing Studio (PS)    " -ForegroundColor Cyan
Write-Host "==========================================================" -ForegroundColor Cyan
Write-Host "   ► Frontend Web UI:  http://127.0.0.1:8085/" -ForegroundColor Green
Write-Host "   ► Backend API Docs: http://127.0.0.1:8085/docs" -ForegroundColor Green
Write-Host "==========================================================" -ForegroundColor Cyan

$ScriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
Set-Location $ScriptDir

& python run.py
