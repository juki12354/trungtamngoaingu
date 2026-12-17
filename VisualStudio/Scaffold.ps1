# Kiểm tra Database First mà không ghi đè mã nguồn có chú thích.
$ErrorActionPreference='Stop'
$project=Join-Path $PSScriptRoot 'VinhLanguages'
$target=Join-Path $env:TEMP ('VinhScaffold-'+(Get-Date -Format 'yyyyMMddHHmmss'))
Push-Location $project
try {
    $tool=Join-Path $env:USERPROFILE '.nuget\packages\dotnet-ef\10.0.7\tools\net8.0\any\dotnet-ef.exe'
    if (!(Test-Path -LiteralPath $tool)) {
        dotnet tool install dotnet-ef --version 10.0.7 --tool-path "$target\tools"
        $tool=Join-Path $target 'tools\dotnet-ef.exe'
    }
    & $tool dbcontext scaffold 'Name=ConnectionStrings:DefaultConnection' Microsoft.EntityFrameworkCore.SqlServer --output-dir "$target\Models" --context SchemaCheckContext --namespace VinhLanguages.DatabaseFirst --no-onconfiguring --data-annotations
    if ($LASTEXITCODE -ne 0) { throw 'Scaffold failed' }
    Write-Output "$target\Models"
} finally { Pop-Location }
