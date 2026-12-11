$regions = @()

$files = Get-ChildItem -Path "$PSScriptRoot\data" -Filter "*.json" -File

foreach ($file in $files) {
    $vmSizes = Get-Content -Path $file.FullName -Raw | ConvertFrom-Json

    $found = $vmSizes | Where-Object { $_.Name -eq "Standard_B2pts_v2" }

    if ($found) {
        $regions += $file.BaseName
    }
}

$resultPath = Join-Path $PSScriptRoot "result.json"

ConvertTo-Json -InputObject @($regions) | Set-Content -Path $resultPath -Encoding utf8
