param(
    [Parameter(Mandatory = $true)][string]$Url,
    [string]$OutDir = "sources",
    [string]$OutFile = "",
    [switch]$Reader
)

function Normalize-Url([string]$InputUrl) {
    if ($InputUrl -match '^https?://') {
        return $InputUrl
    }
    return "https://$InputUrl"
}

function To-SafeFileName([string]$InputUrl) {
    $u = $InputUrl -replace '^https?://', ''
    $u = $u -replace '[^A-Za-z0-9._-]', '_'
    return $u
}

$finalUrl = Normalize-Url $Url
if ($Reader) {
    # Jina AI reader converts HTML to plain text for easier parsing.
    $finalUrl = "https://r.jina.ai/http://$finalUrl"
}

if (-not (Test-Path $OutDir)) {
    New-Item -ItemType Directory -Force -Path $OutDir | Out-Null
}

if ([string]::IsNullOrWhiteSpace($OutFile)) {
    $safe = To-SafeFileName $Url
    $ext = "html"
    if ($Reader) {
        $ext = "txt"
    }
    $OutFile = Join-Path $OutDir ("$safe.$ext")
}

$ua = "Mozilla/5.0 (CodexCLI; +https://openai.com)"
& curl.exe -L -A $ua --fail $finalUrl -o $OutFile
if ($LASTEXITCODE -ne 0) {
    throw "Fetch failed: $finalUrl"
}

$meta = @{
    url        = $Url
    fetched_at = (Get-Date).ToString("o")
    reader     = [bool]$Reader
    saved_to   = $OutFile
}
$metaPath = "$OutFile.meta.json"
$meta | ConvertTo-Json -Depth 3 | Set-Content -Encoding ASCII $metaPath

Write-Host "Saved: $OutFile"
Write-Host "Meta:  $metaPath"
