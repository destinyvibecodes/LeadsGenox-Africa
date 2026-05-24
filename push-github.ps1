# Run after creating an empty repo on GitHub: https://github.com/new
# Usage: .\push-github.ps1 -GitHubUser "your-username" -RepoName "leadsgenox"

param(
  [Parameter(Mandatory = $true)]
  [string]$GitHubUser,
  [string]$RepoName = "leadsgenox"
)

$ErrorActionPreference = "Stop"
Set-Location $PSScriptRoot

$git = Get-Command git -ErrorAction SilentlyContinue
if (-not $git) {
  $candidates = @(
    "C:\Program Files\Git\bin\git.exe",
    "C:\Program Files\Git\cmd\git.exe"
  )
  foreach ($c in $candidates) {
    if (Test-Path $c) { $git = @{ Source = $c }; break }
  }
}
if (-not $git) {
  Write-Host "Git not found. Install from https://git-scm.com/download/win then run this script again." -ForegroundColor Red
  exit 1
}

$remote = "https://github.com/$GitHubUser/$RepoName.git"

if (-not (Test-Path ".git")) {
  & $git.Source init
}
& $git.Source add .
& $git.Source commit -m "Initial commit: LeadsGenox marketing site with day/night mode" 2>$null
if ($LASTEXITCODE -ne 0) {
  $status = & $git.Source status --porcelain
  if ($status) {
    & $git.Source add .
    & $git.Source commit -m "Initial commit: LeadsGenox marketing site with day/night mode"
  }
}
& $git.Source branch -M main

$remotes = & $git.Source remote 2>$null
if ($remotes -notcontains "origin") {
  & $git.Source remote add origin $remote
} else {
  & $git.Source remote set-url origin $remote
}

Write-Host "`nPushing to $remote ...`n" -ForegroundColor Cyan
& $git.Source push -u origin main

Write-Host "`nDone. Enable GitHub Pages: Repo -> Settings -> Pages -> Source: GitHub Actions`n" -ForegroundColor Green
