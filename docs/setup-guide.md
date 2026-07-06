# Security Setup Guide

## Prerequisites
- GitHub CLI installed: winget install --id GitHub.cli
- Authenticated: gh auth login
- Must be an org owner to run the script

## Steps

### 1. Clone this repo
git clone https://github.com/lekanjava/github-security-setup.git
cd github-security-setup

### 2. Authenticate
gh auth login
gh auth status  # confirm correct account

### 3. Run the script
.\scripts\setup-security.ps1 -org "your-org-name"

### 4. Manual steps after script
Go to: github.com/organizations/YOUR-ORG/settings/security
Enable:
  - Secret scanning
  - Push protection
  - Dependabot security updates

### 5. Copy templates to org .github repo
Copy everything in templates/.github/ into your org's .github repo.
This applies PR templates, security policy, and contributing guide
to all repos in the org automatically.

## Re-using on a new project
Just run the script with a different -org value.
No changes needed to the script itself.
