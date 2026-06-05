param(
    [string]$SourceDir,
    [string]$OutputZip
)

Add-Type -AssemblyName System.IO.Compression.FileSystem

$tmpFile = [System.IO.Path]::Combine(
    [System.IO.Path]::GetTempPath(),
    "meow-" + [System.IO.Path]::GetRandomFileName() + ".zip"
)

$src = $SourceDir.TrimEnd('\')
$dst = $OutputZip

$parent = Split-Path $dst -Parent
if (-not (Test-Path $parent)) {
    New-Item -ItemType Directory -Path $parent -Force | Out-Null
}

Write-Host "Compressing..."
Write-Host "  Source: $src"
Write-Host "  Target: $dst"

try {
    [System.IO.Compression.ZipFile]::CreateFromDirectory($src, $tmpFile, 'Optimal', $false)
} catch {
    Write-Host "FAIL: $($_.Exception.Message)"
    exit 1
}

if (Test-Path $dst) {
    try { Remove-Item $dst -Force -ErrorAction Stop } catch {}
}

$retries = 0
$copied = $false
while (-not $copied -and $retries -lt 5) {
    try {
        Copy-Item -Path $tmpFile -Destination $dst -Force -ErrorAction Stop
        $copied = $true
    } catch {
        $retries++
        if ($retries -lt 5) {
            Write-Host "  Retry $retries..."
            Start-Sleep -Seconds 2
        }
    }
}

if (-not $copied) {
    Write-Host "WARNING: Could not copy to destination."
    Write-Host "Temp file saved: $tmpFile"
    Write-Host "Try again later."
    exit 1
}

Remove-Item $tmpFile -Force -ErrorAction SilentlyContinue

$size = (Get-Item $dst).Length
$mb = [math]::Round($size / 1MB, 1)
Write-Host "  OK - $mb MB"
exit 0
