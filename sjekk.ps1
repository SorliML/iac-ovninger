# sjekk.ps1 - den lokale feedback-lokken.
# Kjores fra rota av repoet:
#   pwsh ./sjekk.ps1
#   pwsh ./sjekk.ps1 -Mappe Modul8

param([string]$Mappe = "Modul5/modules/network")

$steg = [ordered]@{
    "fmt"      = { terraform fmt -check -recursive }
    "init"     = { terraform init -backend=false -input=false > $null }
    "validate" = { terraform validate }
    "tflint"   = { tflint --init > $null; tflint }

    # Checkov startes direkte fra pipx-miljoet pa denne maskinen
    "checkov"  = {
        & "$env:LOCALAPPDATA\pipx\pipx\venvs\checkov\Scripts\python.exe" `
          "$env:LOCALAPPDATA\pipx\pipx\venvs\checkov\Scripts\checkov" -d .
    }

    "test"     = { terraform test }
}

Push-Location $Mappe
try {
    foreach ($navn in $steg.Keys) {
        Write-Host "`n== $navn ==" -ForegroundColor Cyan
        & $steg[$navn]

        if ($LASTEXITCODE -ne 0) {
            Write-Host "`nX Stoppet pa $navn" -ForegroundColor Red
            exit 1
        }
    }

    Write-Host "`nV Alle sjekkene er gronne" -ForegroundColor Green
}
finally {
    Pop-Location
}