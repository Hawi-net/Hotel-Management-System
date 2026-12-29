
# Generate an invoice for a completed stay
function Generate-Invoice {

    Write-Host "`n===== GENERATE INVOICE =====" -ForegroundColor Cyan

    $reservationID = Read-Host "Enter Reservation ID"

    $reservations = Import-Csv "$project/Data/Reservations.csv"

    $reservation = $reservations | Where-Object {
        $_.ReservationID -eq $reservationID
    }

    if (-not $reservation) {
        Write-Host "Reservation not found!" -ForegroundColor Red
        return
    }

    if ($reservation.Status -ne "Completed") {
        Write-Host "Customer must check out first!" -ForegroundColor Red
        return
    }

    $invoices = Import-Csv "$project/Data/Invoices.csv"

    if ($invoices | Where-Object { $_.ReservationID -eq $reservationID }) {
        Write-Host "An invoice already exists for this reservation!" -ForegroundColor Red
        return
    }

    $rooms = Import-Csv "$project/Data/Rooms.csv"
    $room = $rooms | Where-Object { $_.RoomID -eq $reservation.RoomID }

    $roomTypes = Import-Csv "$project/Data/RoomTypes.csv"
    $roomType = $roomTypes | Where-Object { $_.RoomTypeID -eq $room.RoomTypeID }

    if (-not $roomType) {
        Write-Host "Room type not found!" -ForegroundColor Red
        return
    }

    $start = [datetime]$reservation.CheckInDate
    $end = [datetime]$reservation.CheckOutDate
    $nights = ($end - $start).Days

    $total = $nights * [double]$roomType.PricePerNight

    $invoice = [PSCustomObject]@{
        InvoiceID     = "INV-" + [guid]::NewGuid().ToString("N").Substring(0,8)
        ReservationID = $reservationID
        TotalAmount   = $total
        PaidAmount    = 0
        Balance       = $total
    }

    $invoice | Export-Csv "$project/Data/Invoices.csv" -Append -NoTypeInformation

    Write-Host "Invoice created successfully!" -ForegroundColor Green
    $invoice | Format-List
}


# Record a payment
function Record-Payment {

    Write-Host "`n===== RECORD PAYMENT =====" -ForegroundColor Cyan

    $invoiceID = Read-Host "Enter Invoice ID"
    $amountText = Read-Host "Enter payment amount"
    $method = Read-Host "Enter payment method"

    $amount = 0.0

    if (-not [double]::TryParse($amountText, [ref]$amount) -or $amount -le 0) {
        Write-Host "Enter a valid amount greater than zero!" -ForegroundColor Red
        return
    }

    $invoices = @(Import-Csv "$project/Data/Invoices.csv")

    $invoice = $invoices | Where-Object { $_.InvoiceID -eq $invoiceID }

    if (-not $invoice) {
        Write-Host "Invoice not found!" -ForegroundColor Red
        return
    }

    if ($amount -gt [double]$invoice.Balance) {
        Write-Host "Payment cannot exceed the remaining balance!" -ForegroundColor Red
        return
    }

    foreach ($item in $invoices) {
        if ($item.InvoiceID -eq $invoiceID) {
            $item.PaidAmount = [double]$item.PaidAmount + $amount
            $item.Balance = [double]$item.TotalAmount - [double]$item.PaidAmount
        }
    }

    $invoices | Export-Csv "$project/Data/Invoices.csv" -NoTypeInformation

    $payment = [PSCustomObject]@{
        PaymentID     = "PAY-" + [guid]::NewGuid().ToString("N").Substring(0,8)
        InvoiceID     = $invoiceID
        Amount        = $amount
        PaymentDate   = (Get-Date).ToString("yyyy-MM-dd")
        PaymentMethod = $method
    }

    $payment | Export-Csv "$project/Data/Payments.csv" -Append -NoTypeInformation

    Write-Host "Payment recorded successfully!" -ForegroundColor Green
}
