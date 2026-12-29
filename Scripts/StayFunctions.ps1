
# Customer check-in
function Check-In {

    Write-Host "`n===== CUSTOMER CHECK-IN =====" -ForegroundColor Cyan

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
        Write-Host "Only confirmed reservations can check in!" -ForegroundColor Red
        return
    }

    foreach ($item in $reservations) {
        if ($item.ReservationID -eq $id) {
            $item.Status = "CheckedIn"
        }
    }

    $reservations | Export-Csv "$project/Data/Reservations.csv" -NoTypeInformation

    Write-Host "Customer checked in successfully!" -ForegroundColor Green
}


# Customer check-out
function Check-Out {

    Write-Host "`n===== CUSTOMER CHECK-OUT =====" -ForegroundColor Cyan

    $id = Read-Host "Enter Reservation ID"

    $reservations = @(Import-Csv "$project/Data/Reservations.csv")

    $reservation = $reservations | Where-Object {
        $_.ReservationID -eq $id
    }

    if (-not $reservation) {
        Write-Host "Reservation not found!" -ForegroundColor Red
        return
    }

    if ($reservation.Status -ne "CheckedIn") {
        Write-Host "Customer must check in before checking out!" -ForegroundColor Red
        return
    }

    foreach ($item in $reservations) {
        if ($item.ReservationID -eq $id) {
            $item.Status = "Completed"
        }
    }

    $reservations | Export-Csv "$project/Data/Reservations.csv" -NoTypeInformation

    Write-Host "Customer checked out successfully!" -ForegroundColor Green
}
