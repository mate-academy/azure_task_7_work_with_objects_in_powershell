$targetVmSize = "Standard_B2pts_v2"
$dataPath = Join-Path -Path $PSScriptRoot -ChildPath "data"
$resultPath = Join-Path -Path $PSScriptRoot -ChildPath "result.json"

$regions = @()
$files = Get-ChildItem -Path $dataPath -Filter "*.json" | Sort-Object Name

foreach ($file in $files) {
    $vmSizes = Get-Content -Path $file.FullName -Raw | ConvertFrom-Json
    $found = $vmSizes | Where-Object { $_.Name -eq $targetVmSize }
    if ($found) {
        $regions += $file.Name.Replace('.json', '')
    }
}

ConvertTo-Json -InputObject @($regions) | Set-Content -Path $resultPath
