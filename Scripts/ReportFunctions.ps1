
# Generate hotel reports
function Generate-Reports {

    $reportDate = Get-Date -Format "yyyy-MM-dd_HH-mm"
    $reportFolder = "$project/Reports"

    # 1. Customer report
    $customers = Import-Csv "$project/Data/Customers.csv"
    $customers | Export-Csv "$reportFolder/Customers_$reportDate.csv" -NoTypeInformation

    # 2. Reservation report
    $reservations = Import-Csv "$project/Data/Reservations.csv"
    $reservations | Export-Csv "$reportFolder/Reservations_$reportDate.csv" -NoTypeInformation

    # 3. Room report
    $rooms = Import-Csv "$project/Data/Rooms.csv"
    $rooms | Export-Csv "$reportFolder/Rooms_$reportDate.csv" -NoTypeInformation

    # 4. Payment report
    $payments = Import-Csv "$project/Data/Payments.csv"
    $payments | Export-Csv "$reportFolder/Payments_$reportDate.csv" -NoTypeInformation

    # 5. Outstanding balance report
    $invoices = Import-Csv "$project/Data/Invoices.csv"

    $outstanding = $invoices | Where-Object {
        [double]$_.Balance -gt 0
    }

    $outstanding | Export-Csv "$reportFolder/Outstanding_$reportDate.csv" -NoTypeInformation

    # 6. Revenue summary
    $revenue = ($payments | Measure-Object -Property Amount -Sum).Sum

    $summary = [PSCustomObject]@{
        ReportDate = Get-Date -Format "yyyy-MM-dd"
        TotalCustomers = $customers.Count
        TotalRooms = $rooms.Count
        TotalReservations = $reservations.Count
        TotalPaymentsReceived = $revenue
    }

    $summary | Export-Csv "$reportFolder/Revenue_$reportDate.csv" -NoTypeInformation

    Write-Host "Reports generated successfully!" -ForegroundColor Green
    Write-Host "Check the Reports folder."
}

# Report showing current room occupancy
function Generate-OccupancyReport {

    $rooms = @(Import-Csv "$project/Data/Rooms.csv")
    $reservations = @(Import-Csv "$project/Data/Reservations.csv")

    $report = foreach ($room in $rooms) {

        $activeBooking = $reservations | Where-Object {
            $_.RoomID -eq $room.RoomID -and $_.Status -eq "CheckedIn"
        }

        $status = if ($activeBooking) { "Occupied" } else { "Available" }

        [PSCustomObject]@{
            RoomNumber = $room.RoomNumber
            RoomID = $room.RoomID
            Status = $status
        }
    }

    $report | Export-Csv "$project/Reports/OccupancyReport.csv" -NoTypeInformation

    Write-Host "Occupancy report created!" -ForegroundColor Green
    $report | Format-Table
}


# Report showing customer stay information
function Generate-CustomerStayReport {

    $customers = Import-Csv "$project/Data/Customers.csv"
    $reservations = Import-Csv "$project/Data/Reservations.csv"

    $report = foreach ($booking in $reservations) {

        $customer = $customers | Where-Object {
            $_.CustomerID -eq $booking.CustomerID
        }

        [PSCustomObject]@{
            CustomerName = $customer.FullName
            ReservationID = $booking.ReservationID
            RoomID = $booking.RoomID
            CheckIn = $booking.CheckInDate
            CheckOut = $booking.CheckOutDate
            Status = $booking.Status
        }
    }

    $report | Export-Csv "$project/Reports/CustomerStayReport.csv" -NoTypeInformation

    Write-Host "Customer stay report created!" -ForegroundColor Green
    $report | Format-Table
}
