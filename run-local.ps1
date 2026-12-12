$ErrorActionPreference = "Stop"
$jdkBin = "C:\Program Files\Eclipse Adoptium\jdk-21.0.13.10002-hotspot\bin"
if (Test-Path $jdkBin) { $env:Path = "$jdkBin;$env:Path" }
$env:Path = $env:Path + ";" + [System.Environment]::GetEnvironmentVariable("Path","Machine") + ";" + [System.Environment]::GetEnvironmentVariable("Path","User")

Set-Location $PSScriptRoot
$inUse = Get-NetTCPConnection -LocalPort 8080 -ErrorAction SilentlyContinue
if ($inUse) {
    Write-Host "Rijal Al Fajr Studio is already running on http://localhost:8080" -ForegroundColor Yellow
    Start-Process "http://localhost:8080"
    exit 0
}
if (Test-Path ".\data\rijal_al_fajr_db.lock.db") {
    Remove-Item ".\data\rijal_al_fajr_db.lock.db" -Force -ErrorAction SilentlyContinue
}
Write-Host "Starting RIJAL AL FAJR - Smart Management & Creative Studio..." -ForegroundColor Green
Write-Host "Browser will open http://localhost:8080 automatically once ready..." -ForegroundColor Yellow
Start-Job -ScriptBlock {
    for ($i=0; $i -lt 45; $i++) {
        Start-Sleep -Seconds 2
        try {
            $r = Invoke-WebRequest -Uri "http://localhost:8080/api/public/namaz-timings" -UseBasicParsing -TimeoutSec 2
            if ($r.StatusCode -eq 200) { Start-Process "http://localhost:8080"; break }
        } catch {}
    }
} | Out-Null
java -jar "$PSScriptRoot\target\rijal-al-fajr-studio-1.0.0.jar" --spring.profiles.active=local
