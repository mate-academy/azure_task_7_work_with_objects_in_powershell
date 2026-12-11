$files = Get-ChildItem -Path ./data -Filter *.json

$regions = @()

foreach ($file in $files) {
    $content = Get-Content -Path $file.FullName -Raw
    $vmSizes = $content | ConvertFrom-Json
    $foundVM = $vmSizes | Where-Object {
        $_.Name -eq 'Standard_B2pts_v2'
    }

    if ($foundVM) {
        $region = $file.Name.Replace('.json', '')
        $regions += $region
    }
}

$regions | ConvertTo-Json -AsArray | Out-File -Path result.json

