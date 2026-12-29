
# Register a new hotel room
function Add-Room {

    Write-Host "`n===== ADD NEW ROOM =====" -ForegroundColor Cyan

    $roomNumber = Read-Host "Enter room number"
    $roomTypeID = Read-Host "Enter room type ID"

    if ([string]::IsNullOrWhiteSpace($roomNumber) -or
        [string]::IsNullOrWhiteSpace($roomTypeID)) {

        Write-Host "Room number and room type are required!" -ForegroundColor Red
        return
    }

    $rooms = Import-Csv "$project/Data/Rooms.csv"

    if ($rooms | Where-Object { $_.RoomNumber -eq $roomNumber }) {
        Write-Host "This room number already exists!" -ForegroundColor Red
        return
    }

    $room = [PSCustomObject]@{
        RoomID     = "ROOM-" + [guid]::NewGuid().ToString("N").Substring(0,8)
        RoomTypeID = $roomTypeID
        RoomNumber = $roomNumber
        Status     = "Available"
    }

    $room | Export-Csv "$project/Data/Rooms.csv" -Append -NoTypeInformation

    Write-Host "Room added successfully!" -ForegroundColor Green
    Write-Host "Room ID: $($room.RoomID)"
}


# Display all hotel rooms
function Show-Rooms {

    Write-Host "`n===== HOTEL ROOMS =====" -ForegroundColor Cyan

    $rooms = Import-Csv "$project/Data/Rooms.csv"

    if (-not $rooms) {
        Write-Host "No rooms registered yet."
        return
    }

    $rooms | Format-Table RoomID, RoomTypeID, RoomNumber, Status -AutoSize
}


# Search for a room
function Search-Room {

    $id = Read-Host "Enter Room ID"

    $rooms = Import-Csv "$project/Data/Rooms.csv"

    $room = $rooms | Where-Object { $_.RoomID -eq $id }

    if ($room) {
        Write-Host "Room found!" -ForegroundColor Green
        $room | Format-List
    }
    else {
        Write-Host "Room not found!" -ForegroundColor Red
    }
}
$rooms = Import-Csv "$project/Data/Rooms.csv"

$existingRoom = $rooms | Where-Object {
    $_.RoomNumber -eq $roomNumber
}

if ($existingRoom) {
    Write-Host "This room number already exists!" -ForegroundColor Red
    return
}