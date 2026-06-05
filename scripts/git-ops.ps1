param (
    [Parameter(Mandatory=$true)]
    [ValidateSet("start", "save", "merge")]
    [string]$Action,

    [Parameter(Mandatory=$false)]
    [string]$Value = ""
)

$ErrorActionPreference = "Stop"

# Force workspace directory context to the script's parent engine folder
$ProjectRoot = Split-Path -Parent (Split-Path -Parent $MyInvocation.MyCommand.Definition)
Set-Location $ProjectRoot

switch ($Action) {
    "start" {
        if (-not $Value) { throw "Error: Specify a branch name. Example: git space-start feature-mesh-parser" }
        Write-Host "Syncing develop trunk and spawning branch: $Value..." -ForegroundColor Cyan
        git checkout develop
        git pull origin develop
        git checkout -b "feature/spacepath-$Value"
    }
    "save" {
        $msg = if ($Value) { $Value } else { "feat(spacepath): automated workspace snapshot" }
        Write-Host "Executing local checkpoint: '$msg'..." -ForegroundColor Cyan
        git add .
        git commit -m $msg
    }
    "merge" {
        if (-not $Value) { throw "Error: Specify the branch name to merge. Example: git space-merge feature-mesh-parser" }
        Write-Host "Executing rebase and merge pipeline for $Value..." -ForegroundColor Cyan
        git checkout develop
        git pull origin develop
        git rebase "feature/spacepath-$Value"
        git push origin develop
        git branch -d "feature/spacepath-$Value"
        Write-Host "Branch feature/spacepath-$Value successfully integrated and cleared." -ForegroundColor Green
    }
}