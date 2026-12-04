param(
  [string]$PrgPath = (Join-Path $PSScriptRoot "okun_argentina.prg")
)

Stop-Process -Name "EViews12_x64" -Force -ErrorAction SilentlyContinue
Start-Sleep -Milliseconds 500

$mgr = New-Object -ComObject EViews.Manager
$app = $mgr.GetApplication(0)
if (-not $app) {
  throw "No se pudo obtener instancia COM de EViews.Manager"
}

$prgDir = Split-Path -Parent $PrgPath
$lines = Get-Content -Path $PrgPath -Encoding UTF8
$lineNo = 0
foreach ($raw in $lines) {
  $lineNo++
  $cmd = $raw.Trim()
  if ($cmd -eq "" -or $cmd.StartsWith("'") -or $cmd -eq "exit" -or $cmd.StartsWith("mode ") -or $cmd.StartsWith("logmode") -or $cmd.StartsWith("logsave")) {
    continue
  }
  if ($cmd -eq "cd @runpath") {
    $cmd = "cd `"$prgDir`""
  }
  try {
    $app.Run($cmd)
  } catch {
    Write-Output "FAILED LINE $lineNo : $cmd"
    Write-Output "ERROR: $_"
    try { [void][System.Runtime.InteropServices.Marshal]::ReleaseComObject($app) } catch {}
    try { [void][System.Runtime.InteropServices.Marshal]::ReleaseComObject($mgr) } catch {}
    Stop-Process -Name "EViews12_x64" -Force -ErrorAction SilentlyContinue
    exit 1
  }
}

Write-Output "EVIEWS COM EXECUTION SUCCEEDED ($lineNo lines processed)"
try { $app.Run("close @all") } catch {}
try { [void][System.Runtime.InteropServices.Marshal]::ReleaseComObject($app) } catch {}
try { [void][System.Runtime.InteropServices.Marshal]::ReleaseComObject($mgr) } catch {}
Stop-Process -Name "EViews12_x64" -Force -ErrorAction SilentlyContinue
exit 0
