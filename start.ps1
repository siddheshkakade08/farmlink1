param(
    [int]$Port = 8080
)
$ErrorActionPreference = "Stop"
$root = Split-Path -Parent $MyInvocation.MyCommand.Path
$files = @(
    "backend\Models.cs",
    "backend\Security.cs",
    "backend\Database.cs",
    "backend\WeatherService.cs",
    "backend\AssistantService.cs",
    "backend\Program.cs"
)
$usings = New-Object System.Collections.Generic.HashSet[string]
$bodies = New-Object System.Collections.Generic.List[string]
foreach ($rel in $files) {
    $lines = Get-Content -Encoding UTF8 (Join-Path $root $rel)
    $bodyLines = New-Object System.Collections.Generic.List[string]
    foreach ($line in $lines) {
        if ($line -match '^\s*using\s+[A-Za-z0-9_.]+;\s*$') {
            [void]$usings.Add($line.Trim())
        } else {
            $bodyLines.Add($line)
        }
    }
    $bodies.Add(($bodyLines -join "`r`n"))
}
$combined = (($usings | Sort-Object) -join "`r`n") + "`r`n" + ($bodies -join "`r`n")
Add-Type -TypeDefinition $combined -ReferencedAssemblies @("System.Web.Extensions")
[FarmLink.Program]::StartServer($root, $Port)
