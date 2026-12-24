$ErrorActionPreference = "Stop"

$Repo = "FAAB-EXPERT/menos-eugene-app"
$ApiUrl = "https://api.github.com/repos/$Repo/releases/latest"

Write-Host "==> Installation de Menos-Eugène (Windows x64)..." -ForegroundColor Green

$Release = Invoke-RestMethod -Uri $ApiUrl -Headers @{ "Accept" = "application/vnd.github+json" }
$Asset = $Release.assets | Where-Object { $_.name -match '-setup\.exe$' } | Select-Object -First 1
if (-not $Asset) {
    $Asset = $Release.assets | Where-Object { $_.name -match '\.msi$' } | Select-Object -First 1
}
if (-not $Asset) {
    throw "Aucun installateur Windows (.exe/.msi) trouvé dans la dernière Release."
}

$OutFile = Join-Path $env:TEMP $Asset.name
Write-Host "==> Téléchargement : $($Asset.browser_download_url)"
Invoke-WebRequest -Uri $Asset.browser_download_url -OutFile $OutFile -UseBasicParsing

$SumsAsset = $Release.assets | Where-Object { $_.name -eq "SHA256SUMS.txt" } | Select-Object -First 1
if ($SumsAsset) {
    $SumsFile = Join-Path $env:TEMP "menos-eugene-SHA256SUMS.txt"
    Invoke-WebRequest -Uri $SumsAsset.browser_download_url -OutFile $SumsFile -UseBasicParsing
    $ExpectedLine = Get-Content $SumsFile | Where-Object { $_ -like "* $($Asset.name)" } | Select-Object -First 1
    if ($ExpectedLine) {
        $ExpectedHash = ($ExpectedLine -split '\s+')[0].ToLower()
        $ActualHash = (Get-FileHash -Path $OutFile -Algorithm SHA256).Hash.ToLower()
        if ($ActualHash -ne $ExpectedHash) {
            throw "Empreinte SHA-256 invalide pour $($Asset.name) !"
        }
        Write-Host "✓ Intégrité SHA-256 vérifiée ($($Asset.name))" -ForegroundColor Green
    }
}

Unblock-File -Path $OutFile -ErrorAction SilentlyContinue
Write-Host "✓ Fichier débloqué (Zone.Identifier supprimé). Lancement de l'installateur..." -ForegroundColor Green
Start-Process -FilePath $OutFile
