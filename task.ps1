$files = Get-ChildItem -Path "$PSScriptRoot/data" -Filter "*.json"
$regions = @()

foreach ($file in $files) {
    $sizes = Get-Content $file.FullName | ConvertFrom-Json
    $found = $sizes | Where-Object { $_.Name -eq "Standard_B2pts_v2" }
    if ($found) {
        $regions += $file.Name.Replace('.json', '')
    }
}

ConvertTo-Json -InputObject @($regions) | Set-Content -Path "$PSScriptRoot/result.json"
Write-Host "Saved $($regions.Count) regions to result.json"