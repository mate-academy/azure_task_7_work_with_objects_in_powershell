# Wri# VM size we are looking for
$vmSize = "Standard_B2pts_v2"

# Paths: data folder and result file (next to this script)
$dataFolder = "$PSScriptRoot/data"
$resultFile = "$PSScriptRoot/result.json"

# Empty list for region names
$regions = @()

# Get all JSON files from the data folder
$files = Get-ChildItem -Path $dataFolder -Filter "*.json"

foreach ($file in $files) {
    # Read the file and convert JSON text into a list of objects
    $vmSizes = Get-Content -Path $file.FullName -Raw | ConvertFrom-Json

    # Look for the VM size we need
    $found = $vmSizes | Where-Object { $_.Name -eq $vmSize }

    if ($found) {
        # Region name = file name without ".json"
        $regions += $file.Name.Replace('.json', '')
    }
}

# Save the result as JSON
ConvertTo-Json -InputObject $regions | Out-File -FilePath $resultFile