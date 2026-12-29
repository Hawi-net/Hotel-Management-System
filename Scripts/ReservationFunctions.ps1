
# Create a new hotel reservation
function Add-Reservation {

    Write-Host "`n===== CREATE RESERVATION =====" -ForegroundColor Cyan

    $customerID = Read-Host "Enter Customer ID"
    $roomID = Read-Host "Enter Room ID"
    $checkIn = Read-Host "Enter check-in date (yyyy-MM-dd)"
    $checkOut = Read-Host "Enter check-out date (yyyy-MM-dd)"

    # Check whether the customer exists
    $customers = Import-Csv "$project/Data/Customers.csv"
    $customer = $customers | Where-Object {
        $_.CustomerID -eq $customerID
    }

    if (-not $customer) {
        Write-Host "Customer does not exist!" -ForegroundColor Red
        return
    }

    # Check whether the room exists
    $rooms = Import-Csv "$project/Data/Rooms.csv"
    $room = $rooms | Where-Object {
        $_.RoomID -eq $roomID
    }

    if (-not $room) {
        Write-Host "Room does not exist!" -ForegroundColor Red
        return
    }

    # Validate dates
    $startDate = [datetime]::MinValue
    $endDate = [datetime]::MinValue

    $validStart = [datetime]::TryParseExact(
        $checkIn, "yyyy-MM-dd",
        [Globalization.CultureInfo]::InvariantCulture,
        [Globalization.DateTimeStyles]::None,
        [ref]$startDate
    )

    $validEnd = [datetime]::TryParseExact(
        $checkOut, "yyyy-MM-dd",
        [Globalization.CultureInfo]::InvariantCulture,
        [Globalization.DateTimeStyles]::None,
        [ref]$endDate
    )

    if (-not $validStart -or -not $validEnd) {
        Write-Host "Invalid date format! Use yyyy-MM-dd." -ForegroundColor Red
        return
    }

    if ($endDate -le $startDate) {
        Write-Host "Check-out must be after check-in!" -ForegroundColor Red
        return
    }

    # Check overlapping reservations
    $reservations = Import-Csv "$project/Data/Reservations.csv"

    foreach ($booking in $reservations) {

        if ($booking.RoomID -eq $roomID -and $booking.Status -ne "Cancelled") {

            $oldStart = [datetime]$booking.CheckInDate
            $oldEnd = [datetime]$booking.CheckOutDate

            if ($startDate -lt $oldEnd -and $endDate -gt $oldStart) {
                Write-Host "Room is already reserved for these dates!" -ForegroundColor Red
                return
            }
        }
    }

    # Create reservation
    $reservation = [PSCustomObject]@{
        ReservationID = "RES-" + [guid]::NewGuid().ToString("N").Substring(0,8)
        CustomerID     = $customerID
        RoomID         = $roomID
        CheckInDate    = $checkIn
        CheckOutDate   = $checkOut
        Status         = "Confirmed"
    }

    $reservation | Export-Csv "$project/Data/Reservations.csv" -Append -NoTypeInformation

    Write-Host "`nReservation created successfully!" -ForegroundColor Green
    Write-Host "Reservation ID: $($reservation.ReservationID)"
}


# Display all reservations
function Show-Reservations {

    Write-Host "`n===== ALL RESERVATIONS =====" -ForegroundColor Cyan

    $reservations = Import-Csv "$project/Data/Reservations.csv"

    if (-not $reservations) {
        Write-Host "No reservations found."
        return
    }

    $reservations | Format-Table ReservationID, CustomerID, RoomID, CheckInDate, CheckOutDate, Status -AutoSize
}

# Cancel an existing reservation
function Cancel-Reservation {

    Write-Host "`n===== CANCEL RESERVATION =====" -ForegroundColor Cyan

    $id = Read-Host "Enter Reservation ID"

    $reservations = @(Import-Csv "$project/Data/Reservations.csv")

    $reservation = $reservations | Where-Object {
        $_.ReservationID -eq $id
    }

    if (-not $reservation) {
        Write-Host "Reservation not found!" -ForegroundColor Red
        return
    }

    if ($reservation.Status -ne "Confirmed") {
        Write-Host "Only confirmed reservations can be cancelled!" -ForegroundColor Red
        return
    }

    $confirm = Read-Host "Are you sure you want to cancel? (Y/N)"

    if ($confirm -ne "Y") {
        Write-Host "Cancellation stopped."
        return
    }

    foreach ($item in $reservations) {
        if ($item.ReservationID -eq $id) {
            $item.Status = "Cancelled"
        }
    }

    $reservations | Export-Csv "$project/Data/Reservations.csv" -NoTypeInformation

    Write-Host "Reservation cancelled successfully!" -ForegroundColor Green
}
