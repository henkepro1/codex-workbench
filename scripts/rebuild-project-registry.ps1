param()

$ErrorActionPreference = "Stop"

. (Join-Path $PSScriptRoot '_lib\Eol.ps1')

$root = Resolve-Path (Join-Path $PSScriptRoot "..")
$projectsRoot = Join-Path $root "projects"
$registryPath = Join-Path $root ".ai\projects\index.json"
$now = Get-Date -Format "yyyy-MM-ddTHH:mm:ssK"
$projects = @()

foreach ($directory in @(Get-ChildItem -LiteralPath $projectsRoot -Directory | Sort-Object Name)) {
    $indexPath = Join-Path $directory.FullName ".ai\index.json"
    if (-not (Test-Path -LiteralPath $indexPath)) {
        continue
    }

    $project = Read-Utf8Text -Path $indexPath | ConvertFrom-Json
    $projects += [pscustomobject]@{
        slug = $project.slug
        title = $project.title
        status = $project.status
        kind = if ($project.PSObject.Properties.Name -contains "kind") { $project.kind } else { "general" }
        source_path = $project.source_path
        path = "projects/$($project.slug)"
        index = "projects/$($project.slug)/.ai/index.json"
        created_at = $project.created_at
        last_updated = $project.last_updated
    }
}

[pscustomobject]@{
    schema_version = 1
    last_updated = $now
    projects_root = "projects"
    projects = @($projects | Sort-Object slug)
} | ConvertTo-Json -Depth 10 | ForEach-Object {
    Write-Utf8Lf -Path $registryPath -Content $_
}

Write-Output "Rebuilt project registry: .ai/projects/index.json"
