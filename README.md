# github-security-setup

Reusable GitHub security setup toolkit. Clone this repo and run the
script to configure branch protection, secret scanning, and Dependabot
across all repos in any GitHub org.

## Usage

```powershell
# Clone
git clone https://github.com/lekanjava/github-security-setup.git
cd github-security-setup

# Authenticate GitHub CLI first
gh auth login

# Run against any org
.\scripts\setup-security.ps1 -org "routerflit"
```

## What it configures
- Branch protection on main (require PR, require review, block force push)
- Secret scanning and push protection
- Dependabot vulnerability alerts
- Applies PR template, security policy, contributing guide to the org

## Templates
All files in `templates/` can be copied into any repo or org `.github` folder.
