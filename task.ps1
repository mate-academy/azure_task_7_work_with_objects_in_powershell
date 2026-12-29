# Write your code here
$files = Get-ChildItem "$PSScriptRoot/data" -Filter "*.json"
$regions = @()
foreach ($file in $files) {
    $foundVM = Get-Content $file.FullName -Raw |
        ConvertFrom-Json |
        Where-Object { $_.Name -eq "Standard_B2pts_v2" }

    if ($null -ne $foundVM) {
        $regions += $file.BaseName
    }
}
ConvertTo-Json -InputObject $regions |
    Set-Content "$PSScriptRoot/result.json"