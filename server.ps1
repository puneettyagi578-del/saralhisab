param(
  [int[]]$Ports = @(8080, 8081, 8082, 8765),
  [switch]$OpenBrowser
)

$ErrorActionPreference = 'Stop'
$root = [System.IO.Path]::GetFullPath($PSScriptRoot)
if (-not $root.EndsWith('\')) { $root = $root + '\' }

$mime = @{
  '.html' = 'text/html; charset=utf-8'
  '.css' = 'text/css; charset=utf-8'
  '.js' = 'application/javascript; charset=utf-8'
  '.webmanifest' = 'application/manifest+json; charset=utf-8'
  '.json' = 'application/json; charset=utf-8'
  '.png' = 'image/png'
  '.ico' = 'image/x-icon'
  '.svg' = 'image/svg+xml'
  '.xml' = 'application/xml; charset=utf-8'
}

$listener = $null
$boundUrl = $null

foreach ($p in $Ports) {
  $candidate = "http://localhost:$p/"
  $tryListener = New-Object System.Net.HttpListener
  $tryListener.Prefixes.Add($candidate)
  try {
    $tryListener.Start()
    $listener = $tryListener
    $boundUrl = $candidate
    break
  } catch {
    try { $tryListener.Close() } catch {}
  }
}

if (-not $listener) {
  Write-Error "Could not bind any localhost port in: $($Ports -join ', ')"
  exit 1
}

Write-Host "SERVER_READY $boundUrl"
[Console]::Out.Flush()
if ($OpenBrowser) {
  Start-Process $boundUrl
}

try {
  while ($listener.IsListening) {
    $ctx = $listener.GetContext()
    try {
      $reqPath = [System.Uri]::UnescapeDataString($ctx.Request.Url.AbsolutePath)
      $rel = $reqPath.TrimStart('/')
      if ([string]::IsNullOrWhiteSpace($rel)) { $rel = 'index.html' }
      $candidatePath = [System.IO.Path]::GetFullPath((Join-Path $root ($rel -replace '/', '\')))

      if (-not $candidatePath.StartsWith($root, [System.StringComparison]::OrdinalIgnoreCase)) {
        $ctx.Response.StatusCode = 403
        $ctx.Response.OutputStream.Close()
        continue
      }

      if (Test-Path $candidatePath -PathType Container) {
        $candidatePath = Join-Path $candidatePath 'index.html'
      }

      if (Test-Path $candidatePath -PathType Leaf) {
        $ext = [System.IO.Path]::GetExtension($candidatePath).ToLowerInvariant()
        $ctx.Response.ContentType = if ($mime.ContainsKey($ext)) { $mime[$ext] } else { 'application/octet-stream' }
        $ctx.Response.Headers.Add('Cache-Control', 'no-cache')
        $bytes = [System.IO.File]::ReadAllBytes($candidatePath)
        $ctx.Response.ContentLength64 = $bytes.Length
        $ctx.Response.OutputStream.Write($bytes, 0, $bytes.Length)
      } else {
        $ctx.Response.StatusCode = 404
        $msg = [System.Text.Encoding]::UTF8.GetBytes('Not Found')
        $ctx.Response.ContentLength64 = $msg.Length
        $ctx.Response.OutputStream.Write($msg, 0, $msg.Length)
      }
    } catch {
      try { $ctx.Response.StatusCode = 500 } catch {}
    } finally {
      try { $ctx.Response.OutputStream.Close() } catch {}
    }
  }
} finally {
  if ($listener) { $listener.Stop(); $listener.Close() }
}
