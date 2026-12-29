# 🏨 Hotel Management System

## 📌 Project Overview

The **Hotel Management System** is a menu-driven application developed using **PowerShell**. It helps hotel staff manage customers, rooms, reservations, check-ins, check-outs, invoices, and payments.

The system uses CSV files to store and manage information, making it simple to use without requiring a database server.

## 🎯 Project Objectives

- Simplify hotel management operations.
- Store and organize customer information.
- Manage rooms and room types.
- Create and manage reservations.
- Track customer check-in and check-out.
- Generate invoices and record payments.
- Generate reports and create data backups.

## ✨ Features

- **Customer Management:** Register, search, and view customers.
- **Room Management:** Add rooms and manage room types.
- **Reservation Management:** Create, view, and cancel reservations.
- **Check-in & Check-out:** Manage guest stays.
- **Invoice Management:** Generate invoices after completed stays.
- **Payment Management:** Record payments and track outstanding balances.
- **Hotel Services:** Register and view available services.
- **Reports:** Generate customer, reservation, occupancy, revenue, and payment reports.
- **Data Backup:** Back up project data.

## 🛠️ Technologies Used

- PowerShell 7
- CSV files for data storage
- Git and GitHub for version control

## 📂 Project Structure

```text
HotelManagementSystem/
│
├── Main.ps1
├── Scripts/
│   ├── CustomerFunctions.ps1
│   ├── RoomFunctions.ps1
│   ├── RoomTypeFunctions.ps1
│   ├── ReservationFunctions.ps1
│   ├── StayFunctions.ps1
│   ├── PaymentFunctions.ps1
│   ├── ServiceFunctions.ps1
│   ├── ReportFunctions.ps1
│   └── BackupFunctions.ps1
│
├── Data/
├── Reports/
├── Logs/
├── Backups/
└── Documentation/
```

## 🚀 How to Run the Project

### Requirements
- PowerShell 7 or later recommended.
- Windows or macOS with PowerShell installed.

### Steps

1. Clone the repository:

```bash
git clone YOUR_GITHUB_REPOSITORY_URL
```

2. Open the project folder:

```bash
cd HotelManagementSystem
```

3. Run the application:

```powershell
./Main.ps1
```

On Windows, if script execution is blocked, open PowerShell and run:

```powershell
Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass
```

Then run `./Main.ps1` again.

## 💾 Data Storage

The system stores its records in CSV files inside the `Data` folder. Reports are saved in the `Reports` folder, and backups are stored in the `Backups` folder.

## 👩‍💻 Project Information

**Project Name:** Hotel Management System  
**Course:** Operating Systems (PowerShell Practical Project)  
**Developer:** [Your Name]  
**Institution:** [Your Institution]  
**Year:** 2026

## 📌 Future Improvements

- Integrate hotel service charges into invoices.
- Improve occupancy reports with date-range selection.
- Add user authentication and role-based access.
- Integrate a database for more advanced data management.

---

**Thank you for visiting my project!** ⭐
