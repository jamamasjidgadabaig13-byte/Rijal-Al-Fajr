# Runs Rijal Al Fajr Studio against MySQL 8.0 (set DB_PASSWORD before running)
$env:Path = [System.Environment]::GetEnvironmentVariable("Path","Machine") + ";" + [System.Environment]::GetEnvironmentVariable("Path","User")
if (-not $env:DB_USER) { $env:DB_USER = "root" }
if (-not $env:DB_PASSWORD) {
    $sec = Read-Host "Enter MySQL password for user '$($env:DB_USER)'" -AsSecureString
    $bstr = [System.Runtime.InteropServices.Marshal]::SecureStringToBSTR($sec)
    $env:DB_PASSWORD = [System.Runtime.InteropServices.Marshal]::PtrToStringAuto($bstr)
}
Write-Host "Starting RIJAL AL FAJR - Smart Management & Creative Studio (MySQL 8.0)..." -ForegroundColor Green
Write-Host "Open http://localhost:8080 in your browser." -ForegroundColor Yellow
java -jar "$PSScriptRoot\target\rijal-al-fajr-studio-1.0.0.jar"
