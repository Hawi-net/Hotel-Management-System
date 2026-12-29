
# HOTEL RESERVATION AND MANAGEMENT SYSTEM

# Set the project directory
$project = $PSScriptRoot

# Load all function files
. "$project/Scripts/ReportFunctions.ps1"
. "$project/Scripts/BackupFunctions.ps1"
. "$project/Scripts/CustomerFunctions.ps1"
. "$project/Scripts/RoomFunctions.ps1"
. "$project/Scripts/RoomTypeFunctions.ps1"
. "$project/Scripts/ReservationFunctions.ps1"
. "$project/Scripts/StayFunctions.ps1"
. "$project/Scripts/PaymentFunctions.ps1"
. "$project/Scripts/ServiceFunctions.ps1"


# Main menu
do {
    Clear-Host

    Write-Host "========================================" -ForegroundColor Cyan
    Write-Host "   HOTEL MANAGEMENT SYSTEM" -ForegroundColor Yellow
    Write-Host "========================================" -ForegroundColor Cyan

    Write-Host "1.  Register Customer"
    Write-Host "2.  Show Customers"
    Write-Host "3.  Search Customer"
    Write-Host "4.  Add Room Type"
    Write-Host "5.  Show Room Types"
    Write-Host "6.  Add Room"
    Write-Host "7.  Show Rooms"
    Write-Host "8.  Search Room"
    Write-Host "9.  Create Reservation"
    Write-Host "10. Show Reservations"
    Write-Host "11. Customer Check-In"
    Write-Host "12. Customer Check-Out"
    Write-Host "13. Generate Invoice"
    Write-Host "14. Record Payment"
    Write-Host "15. Add Hotel Service"
    Write-Host "16. Show Hotel Services"
    Write-Host "17. Generate Reports"
    Write-Host "18. Backup Data"
    Write-Host "19. Cancel Reservation"
    Write-Host "20. Generate Occupancy Report"
    Write-Host "21. Generate Customer Stay Report"
    Write-Host "0.  Exit"

    Write-Host "========================================"

    $choice = Read-Host "Enter your choice"

    switch ($choice) {

        "1"  { Register-Customer }
        "2"  { Show-Customers }
        "3"  { Search-Customer }
        "4"  { Add-RoomType }
        "5"  { Show-RoomTypes }
        "6"  { Add-Room }
        "7"  { Show-Rooms }
        "8"  { Search-Room }
        "9"  { Add-Reservation }
        "10" { Show-Reservations }
        "11" { Check-In }
        "12" { Check-Out }
        "13" { Generate-Invoice }
        "14" { Record-Payment }
        "15" { Add-Service }
        "16" { Show-Services }
        "17" { Generate-Reports }
        "18" { Backup-Data }
        "19" { Cancel-Reservation }
        "20" { Generate-OccupancyReport }
        "21" { Generate-CustomerStayReport }

        "0" {
            Write-Host "Thank you for using the Hotel Management System!" -ForegroundColor Green
        }

        default {
            Write-Host "Invalid choice! Please try again." -ForegroundColor Red
        }
    }

    if ($choice -ne "0") {
        Read-Host "`nPress Enter to return to the main menu"
    }

} while ($choice -ne "0")
