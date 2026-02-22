# Dive Photogrammetry Rig - Repository Structure Setup
# Created: 2025-02-12
# Purpose: Initialize complete project directory structure with .gitkeep and starter .md files

$baseDir = "G:\My Drive\Projects\dive-photogrammetry-rig"

# Define all directories to create
$directories = @(
    "docs/assets",
    "docs/decision_log",
    "research/reference_papers",
    "hardware/mechanical/cad_source",
    "hardware/mechanical/exports",
    "hardware/mechanical/drawings",
    "hardware/electrical/schematics",
    "hardware/electrical/datasheets",
    "firmware/src",
    "firmware/include",
    "firmware/lib",
    "software/ingest",
    "software/processing/metashape_workflows",
    "software/calibration",
    "software/export",
    "validation/reports",
    "validation/scripts",
    "data"
)

# Create all directories
Write-Host "Creating directory structure..." -ForegroundColor Cyan
foreach ($dir in $directories) {
    $fullPath = Join-Path $baseDir $dir
    if (-not (Test-Path $fullPath)) {
        New-Item -ItemType Directory -Path $fullPath -Force | Out-Null
        Write-Host "  Created: $dir" -ForegroundColor Green
    }
}

# Create .gitkeep files in empty directories that need to be tracked
$gitkeepDirs = @(
    "docs/assets",
    "docs/decision_log",
    "research/reference_papers",
    "hardware/mechanical/cad_source",
    "hardware/mechanical/exports",
    "hardware/mechanical/drawings",
    "hardware/electrical/schematics",
    "hardware/electrical/datasheets",
    "firmware/lib",
    "software/calibration",
    "validation/reports",
    "validation/scripts"
)

Write-Host "" 
Write-Host "Creating .gitkeep files..." -ForegroundColor Cyan
foreach ($dir in $gitkeepDirs) {
    $gitkeepPath = Join-Path $baseDir "$dir\.gitkeep"
    "" | Out-File -FilePath $gitkeepPath -Encoding utf8 -NoNewline
    Write-Host "  $dir/.gitkeep" -ForegroundColor Green
}

Write-Host ""
Write-Host "Repository structure created successfully!" -ForegroundColor Green
Write-Host "Next steps:" -ForegroundColor Yellow
Write-Host "  1. Review the .gitignore file" -ForegroundColor White
Write-Host "  2. Initialize git: git init" -ForegroundColor White
Write-Host "  3. Review and customize the documentation templates" -ForegroundColor White
