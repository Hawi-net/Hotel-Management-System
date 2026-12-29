
function Register-Customer {

    Write-Host "`n===== REGISTER NEW CUSTOMER =====" -ForegroundColor Cyan

    $name = Read-Host "Enter customer full name"
    $phone = Read-Host "Enter phone number"
    $email = Read-Host "Enter email address"
    $address = Read-Host "Enter customer address"

    # Validate required information
    if ([string]::IsNullOrWhiteSpace($name)) {
        Write-Host "Customer name is required!" -ForegroundColor Red
        return
    }

    if ([string]::IsNullOrWhiteSpace($phone)) {
        Write-Host "Phone number is required!" -ForegroundColor Red
        return
    }

    # Generate a unique customer ID
    $customerID = "CUST-" + [guid]::NewGuid().ToString("N").Substring(0,8)

    # Create customer record
    $customer = [PSCustomObject]@{
        CustomerID = $customerID
        FullName   = $name
        Phone      = $phone
        Email      = $email
        Address    = $address
    }

    # Save customer to CSV
    $customer | Export-Csv -Path "$project/Data/Customers.csv" -Append -NoTypeInformation

    Write-Host "`nCustomer registered successfully!" -ForegroundColor Green
    Write-Host "Customer ID: $customerID"
}

# Display all registered customers
function Show-Customers {

    Write-Host "`n===== ALL HOTEL CUSTOMERS =====" -ForegroundColor Cyan

    $customers = Import-Csv "$project/Data/Customers.csv"

    if ($customers.Count -eq 0) {
        Write-Host "No customers found."
        return
    }

    $customers | Format-Table CustomerID, FullName, Phone, Email -AutoSize
}


# Search for a customer using Customer ID
function Search-Customer {

    Write-Host "`n===== SEARCH CUSTOMER =====" -ForegroundColor Cyan

    $id = Read-Host "Enter Customer ID"

    $customers = Import-Csv "$project/Data/Customers.csv"

    $customer = $customers | Where-Object {
        $_.CustomerID -eq $id
    }

    if ($customer) {
        Write-Host "`nCustomer found!" -ForegroundColor Green
        $customer | Format-List
    }
    else {
        Write-Host "Customer not found!" -ForegroundColor Red
    }
}
