$target = "Standard_B2pts_v2"

$files = get-childitem -path "./data" -filter "*.json"

$regions = @()

foreach ($file in $files){
    $file_name = get-content -path $file.FullName | ConvertFrom-Json
    $targetVm = $file_name | Where-Object {
        $_.name -eq $target
    }
    if ($targetVm){
        $region = $file.name.replace(".json", "")
        $regions = $regions + $region
    }
}
ConvertTo-Json -InputObject @($regions) | Set-Content -Path './result.json'