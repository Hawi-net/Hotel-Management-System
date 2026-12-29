
# Add a new room type
function Add-RoomType {

    Write-Host "`n===== ADD ROOM TYPE =====" -ForegroundColor Cyan

    $typeName = Read-Host "Enter room type name"
    $price = Read-Host "Enter price per night"
    $description = Read-Host "Enter description"

    if ([string]::IsNullOrWhiteSpace($typeName)) {
        Write-Host "Room type name is required!" -ForegroundColor Red
        return
    }

    $validPrice = 0.0

    if (-not [double]::TryParse($price, [ref]$validPrice) -or $validPrice -le 0) {
        Write-Host "Enter a valid price greater than zero!" -ForegroundColor Red
        return
    }

    $types = Import-Csv "$project/Data/RoomTypes.csv"

    if ($types | Where-Object { $_.TypeName -eq $typeName }) {
        Write-Host "Room type already exists!" -ForegroundColor Red
        return
    }

    $roomType = [PSCustomObject]@{
        RoomTypeID     = "RT-" + [guid]::NewGuid().ToString("N").Substring(0,6)
        TypeName       = $typeName
        PricePerNight  = $validPrice
        Description    = $description
    }

    $roomType | Export-Csv "$project/Data/RoomTypes.csv" -Append -NoTypeInformation

    Write-Host "Room type added successfully!" -ForegroundColor Green
    Write-Host "Room Type ID: $($roomType.RoomTypeID)"
}


# Display all room types
function Show-RoomTypes {

    Write-Host "`n===== ROOM TYPES =====" -ForegroundColor Cyan

    $types = Import-Csv "$project/Data/RoomTypes.csv"

    if (-not $types) {
        Write-Host "No room types found."
        return
    }

    $types | Format-Table RoomTypeID, TypeName, PricePerNight, Description -AutoSize
}
