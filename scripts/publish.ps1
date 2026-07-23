param(
    [string]$RemoteUrl = "https://github.com/Coderz123/CommodityTrade.git"
)

$ErrorActionPreference = "Stop"

if (-not (Test-Path ".git")) {
    git init
}

git add .
$staged = git diff --cached --name-only
if ($staged) {
    git commit -m "Initial CommodityTrade enterprise specification"
}

git branch -M main
$origin = git remote get-url origin 2>$null
if ($LASTEXITCODE -eq 0) {
    git remote set-url origin $RemoteUrl
} else {
    git remote add origin $RemoteUrl
}

git push -u origin main
