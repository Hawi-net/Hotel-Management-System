
function Backup-Data {

    $backupDate = Get-Date -Format "yyyy-MM-dd_HH-mm-ss"
    $backupPath = "$project/Backups/Backup_$backupDate"

    New-Item -ItemType Directory -Path $backupPath -Force | Out-Null

    Copy-Item "$project/Data/*" -Destination $backupPath -Recurse

    Write-Host "Backup completed successfully!" -ForegroundColor Green
    Write-Host "Backup location: $backupPath"
}
