# Verify Folder Integrity Script
# This script compares a folder against a previously generated integrity report
# Use this to verify that a folder has NOT been tampered with since the report was created

param(
    [Parameter(Mandatory=$true)]
    [string]$FolderPath,
    
    [Parameter(Mandatory=$true)]
    [string]$ReportPath
)

Write-Host "`n========================================" -ForegroundColor Cyan
Write-Host "FOLDER INTEGRITY VERIFICATION CHECKER" -ForegroundColor Cyan
Write-Host "========================================`n" -ForegroundColor Cyan

# Check if folder exists
if (-not (Test-Path $FolderPath)) {
    Write-Host "ERROR: Folder not found: $FolderPath" -ForegroundColor Red
    exit 1
}

# Check if report exists
if (-not (Test-Path $ReportPath)) {
    Write-Host "ERROR: Report file not found: $ReportPath" -ForegroundColor Red
    exit 1
}

Write-Host "Folder: $FolderPath" -ForegroundColor Yellow
Write-Host "Report: $ReportPath`n" -ForegroundColor Yellow

# Read the original report
$reportContent = Get-Content -Path $ReportPath -Raw

# Extract the original master hash from the report
$masterHashMatch = $reportContent -match 'MASTER HASH: ([A-F0-9]+)'
if (-not $masterHashMatch) {
    Write-Host "ERROR: Could not find MASTER HASH in the report file." -ForegroundColor Red
    Write-Host "Make sure you are using a valid integrity report." -ForegroundColor Red
    exit 1
}

$originalMasterHash = $matches[1]
Write-Host "Original Master Hash (from report):" -ForegroundColor Yellow
Write-Host $originalMasterHash -ForegroundColor Cyan
Write-Host ""

# Calculate current master hash
Write-Host "Calculating current folder hash...`n" -ForegroundColor Green

$files = Get-ChildItem -Path $FolderPath -Recurse -File | Sort-Object FullName
$currentHashData = @()

foreach ($file in $files) {
    $relativePath = $file.FullName.Substring($FolderPath.Length).TrimStart('\')
    $hash = Get-FileHash -Path $file.FullName -Algorithm SHA256
    
    $currentHashData += [PSCustomObject]@{
        Path = $relativePath
        Hash = $hash.Hash
    }
}

# Sort hash data by path for consistent master hash calculation
$sortedCurrentHashData = $currentHashData | Sort-Object Path

# Create current master hash using the same method as generation script
$combinedHashes = ($sortedCurrentHashData | ForEach-Object { "$($_.Path)|$($_.Hash)" }) -join "`n"
$masterHashInput = [System.Text.Encoding]::UTF8.GetBytes($combinedHashes)
$currentMasterHashBytes = [System.Security.Cryptography.SHA256]::Create().ComputeHash($masterHashInput)
$currentMasterHash = [System.BitConverter]::ToString($currentMasterHashBytes) -replace '-',''


Write-Host "Current Master Hash (just calculated):" -ForegroundColor Yellow
Write-Host $currentMasterHash -ForegroundColor Cyan
Write-Host ""

# Compare
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "           VERIFICATION RESULT" -ForegroundColor Cyan
Write-Host "========================================`n" -ForegroundColor Cyan

if ($originalMasterHash -eq $currentMasterHash) {
    Write-Host "VERIFICATION PASSED" -ForegroundColor Green
    Write-Host "The folder has NOT been modified" -ForegroundColor Green
    Write-Host "All files are identical to the original report" -ForegroundColor Green
    Write-Host "`nThe folder integrity is INTACT.`n" -ForegroundColor Green
    exit 0
} else {
    Write-Host "VERIFICATION FAILED" -ForegroundColor Red
    Write-Host "The folder HAS been modified" -ForegroundColor Red
    Write-Host "Files have been added, removed, or changed" -ForegroundColor Red
    Write-Host "`nThe folder has been TAMPERED WITH.`n" -ForegroundColor Red
    
    # Try to show what changed (if CSV exists)
    $csvPath = $ReportPath -replace '\.txt$', '.csv'
    if (Test-Path $csvPath) {
        Write-Host "Attempting to identify changes...`n" -ForegroundColor Yellow
        
        $originalData = Import-Csv -Path $csvPath
        $originalHashes = @{}
        foreach ($item in $originalData) {
            $originalHashes[$item.Path] = $item.Hash
        }
        
        $currentHashes = @{}
        foreach ($item in $currentHashData) {
            $currentHashes[$item.Path] = $item.Hash
        }
        
        # Find modified files
        $modified = @()
        foreach ($path in $currentHashes.Keys) {
            if ($originalHashes.ContainsKey($path)) {
                if ($originalHashes[$path] -ne $currentHashes[$path]) {
                    $modified += $path
                }
            }
        }
        
        # Find new files
        $added = $currentHashes.Keys | Where-Object { -not $originalHashes.ContainsKey($_) }
        
        # Find deleted files
        $removed = $originalHashes.Keys | Where-Object { -not $currentHashes.ContainsKey($_) }
        
        if ($modified.Count -gt 0) {
            Write-Host "Modified files:" -ForegroundColor Yellow
            $modified | ForEach-Object { Write-Host "  - $_" -ForegroundColor Red }
            Write-Host ""
        }
        
        if ($added.Count -gt 0) {
            Write-Host "Added files (not in original):" -ForegroundColor Yellow
            $added | ForEach-Object { Write-Host "  + $_" -ForegroundColor Red }
            Write-Host ""
        }
        
        if ($removed.Count -gt 0) {
            Write-Host "Removed files (missing from current):" -ForegroundColor Yellow
            $removed | ForEach-Object { Write-Host "  - $_" -ForegroundColor Red }
            Write-Host ""
        }
    }
    
    exit 1
}

Write-Host "========================================`n" -ForegroundColor Cyan