param(
    [Parameter(Mandatory = $true)]
    [ValidatePattern('^[a-z0-9]+$')]
    [string]$ProjectId,

    [ValidatePattern('^[a-z0-9_-]+$')]
    [string]$Dataset = 'production',

    [switch]$DeployStudio,
    [switch]$DeployVercel
)

$ErrorActionPreference = 'Stop'

function Confirm-Command {
    if ($LASTEXITCODE -ne 0) {
        throw "The previous command failed with exit code $LASTEXITCODE."
    }
}

Push-Location $PSScriptRoot
try {
    $env:SANITY_STUDIO_PROJECT_ID = $ProjectId
    $env:SANITY_STUDIO_DATASET = $Dataset
    npm.cmd ci --no-audit --no-fund
    Confirm-Command
    npm.cmd run check
    Confirm-Command

    Push-Location studio
    try {
        if (Test-Path package-lock.json) {
            npm.cmd ci --no-audit --no-fund
        } else {
            npm.cmd install --no-audit --no-fund
        }
        Confirm-Command
        & ./node_modules/.bin/sanity.cmd login
        Confirm-Command
        & ./node_modules/.bin/sanity.cmd dataset import seed.ndjson $Dataset --missing
        Confirm-Command
        if ($DeployStudio) {
            & ./node_modules/.bin/sanity.cmd deploy
        } else {
            npm.cmd run build
        }
        Confirm-Command
    } finally {
        Pop-Location
    }

    if ($DeployVercel) {
        npx.cmd vercel deploy --prod --env "SANITY_PROJECT_ID=$ProjectId" --env "SANITY_DATASET=$Dataset"
        Confirm-Command
    }
} finally {
    Pop-Location
}
