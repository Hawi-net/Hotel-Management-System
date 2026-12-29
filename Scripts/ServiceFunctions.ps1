
function Add-Service {

    Write-Host "`n===== ADD HOTEL SERVICE =====" -ForegroundColor Cyan

    $name = Read-Host "Enter service name"
    $priceText = Read-Host "Enter service price"

    $price = 0.0

    if ([string]::IsNullOrWhiteSpace($name) -or
        -not [double]::TryParse($priceText, [ref]$price) -or
        $price -le 0) {

        Write-Host "Enter a valid service name and price!" -ForegroundColor Red
        return
    }

    $services = Import-Csv "$project/Data/Services.csv"

    if ($services | Where-Object { $_.ServiceName -eq $name }) {
        Write-Host "Service already exists!" -ForegroundColor Red
        return
    }

    $service = [PSCustomObject]@{
        ServiceID   = "SRV-" + [guid]::NewGuid().ToString("N").Substring(0,8)
        ServiceName = $name
        Price       = $price
    }

    $service | Export-Csv "$project/Data/Services.csv" -Append -NoTypeInformation

    Write-Host "Service added successfully!" -ForegroundColor Green
    $service | Format-Table
}


function Show-Services {

    Write-Host "`n===== HOTEL SERVICES =====" -ForegroundColor Cyan

    $services = Import-Csv "$project/Data/Services.csv"

    if (-not $services) {
        Write-Host "No services found."
        return
    }

    $services | Format-Table ServiceID, ServiceName, Price -AutoSize
}
