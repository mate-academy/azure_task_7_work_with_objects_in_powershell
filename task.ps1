# Write your code here
$files = Get-ChildItem -Path ./data
$result = @()

foreach ($file in $files) {
    $regionData = Get-Content $file.FullName -Raw | ConvertFrom-Json

    if ($regionData.Name -eq "Standard_B2pts_v2") {
        $result += $file.BaseName
    }
}

ConvertTo-Json -InputObject $result | Out-File -Path ./result.json