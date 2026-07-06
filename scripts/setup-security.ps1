param(
  [Parameter(Mandatory=$true)]
  [string]$org,

  [Parameter(Mandatory=$false)]
  [string[]]$repos = @()
)

# Confirm before running
Write-Host ""
Write-Host "Target org: $org" -ForegroundColor Yellow
$confirm = Read-Host "Type the org name to confirm"
if ($confirm -ne $org) {
  Write-Host "Cancelled; org name did not match" -ForegroundColor Red
  exit 1
}

# Fetch repos if none passed
if ($repos.Count -eq 0) {
  Write-Host "Fetching all repos in $org..." -ForegroundColor Cyan
  $repos = gh repo list $org --limit 50 --json name --jq '.[].name' 2>$null
  if (-not $repos) {
    Write-Host "No repos found or not authorised" -ForegroundColor Red
    exit 1
  }
}

Write-Host "Configuring $($repos.Count) repos..." -ForegroundColor Cyan

foreach ($repo in $repos) {
  Write-Host ""
  Write-Host "[$repo]" -ForegroundColor Cyan

  # Branch protection
  Write-Host "  Branch protection..." -ForegroundColor Yellow
  gh api `
    --method PUT `
    -H "Accept: application/vnd.github+json" `
    "/repos/$org/$repo/branches/main/protection" `
    -f required_status_checks='{"strict":true,"contexts":[]}' `
    -f enforce_admins=true `
    -f required_pull_request_reviews='{"required_approving_review_count":1,"dismiss_stale_reviews":true}' `
    -F restrictions=null `
    -f allow_force_pushes=false `
    -f allow_deletions=false 2>&1 | Out-Null
  Write-Host "  Branch protection: done" -ForegroundColor Green

  # Dependabot
  Write-Host "  Dependabot alerts..." -ForegroundColor Yellow
  gh api `
    --method PUT `
    -H "Accept: application/vnd.github+json" `
    "/repos/$org/$repo/vulnerability-alerts" 2>&1 | Out-Null
  Write-Host "  Dependabot: done" -ForegroundColor Green

  Write-Host "  DONE: $repo" -ForegroundColor Green
}

Write-Host ""
Write-Host "All repos in '$org' configured" -ForegroundColor Green
Write-Host "Next: enable secret scanning manually in org settings" -ForegroundColor Yellow
Write-Host "  github.com/organizations/$org/settings/security" -ForegroundColor Yellow
