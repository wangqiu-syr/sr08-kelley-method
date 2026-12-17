# Build report/report.pdf from report/report.md on Windows without Node or
# Playwright: the same pandoc step as build.sh, then headless Chrome (or Edge)
# prints the page. The footer and margins of print.js are given as print CSS
# (page.css, @page margin boxes). Run from anywhere:
#   powershell -ExecutionPolicy Bypass -File report\pdf\build_windows.ps1
# PANDOC and CHROME set the programs if they are not found; REF sets the GitHub
# ref that the report's relative links point to (default: v + the version in
# CITATION.cff).
$ErrorActionPreference = 'Stop'
$here = Split-Path -Parent $MyInvocation.MyCommand.Path
$root = (Resolve-Path (Join-Path $here '..\..')).Path

$pandoc = $env:PANDOC
if (-not $pandoc) { $c = Get-Command pandoc -ErrorAction SilentlyContinue; if ($c) { $pandoc = $c.Source } }
if (-not $pandoc) { $pandoc = 'C:\Program Files\RStudio\resources\app\bin\quarto\bin\tools\pandoc.exe' }
$chrome = $env:CHROME
if (-not $chrome) {
  $chrome = @('C:\Program Files\Google\Chrome\Application\chrome.exe',
              'C:\Program Files (x86)\Microsoft\Edge\Application\msedge.exe') |
    Where-Object { Test-Path $_ } | Select-Object -First 1
}
if (-not (Test-Path $pandoc)) { throw "pandoc not found; set PANDOC" }
if (-not $chrome) { throw "Chrome or Edge not found; set CHROME" }

$cff = Get-Content (Join-Path $root 'CITATION.cff') -Encoding UTF8
$version = ($cff | Select-String '^version: *"?([^"]*)"?$').Matches[0].Groups[1].Value
$repo = ($cff | Select-String '^repository-code: *"?https://github.com/([^"]*)"?$').Matches[0].Groups[1].Value
$ref = if ($env:REF) { $env:REF } else { "v$version" }
$a0 = [array]::IndexOf([string[]]$cff, 'authors:')                   # first author of the release
$author = ((($cff[($a0 + 1)..($a0 + 2)] -join ' ') -replace '.*family-names: *"?([^"\s]+)"?.*given-names: *"?([^"]+?)"?\s*$', '$2 $1')).Trim()
$title = ((Get-Content (Join-Path $root 'report\report.md') -Encoding UTF8 -TotalCount 1) -replace '^# ', '')

$tmp = Join-Path ([IO.Path]::GetTempPath()) ("report_pdf_" + [guid]::NewGuid().ToString('N'))
New-Item -ItemType Directory $tmp | Out-Null
try {
  $footer = "Wang " + [char]0x00B7 + " version $version"
  $page = (Get-Content (Join-Path $here 'page.css') -Raw -Encoding UTF8).Replace('FOOTER', $footer)
  [IO.File]::WriteAllText((Join-Path $tmp 'page.css'), $page, (New-Object Text.UTF8Encoding $false))
  Push-Location (Join-Path $root 'report')
  $env:REPO_BLOB = "https://github.com/$repo/blob/$ref/"
  & $pandoc report.md -f gfm+implicit_figures+tex_math_dollars -t html5 --mathml --standalone --embed-resources --section-divs `
    --lua-filter (Join-Path $here 'filter.lua') --css (Join-Path $here 'style.css') --css (Join-Path $tmp 'page.css') `
    -M lang=en -M "pagetitle=$title" -o (Join-Path $tmp 'report.html')
  if ($LASTEXITCODE -ne 0) { throw "pandoc failed" }
  # texmath marks every bracket stretchy, and Chrome then spaces them as large fences
  $hp = Join-Path $tmp 'report.html'
  $h = [IO.File]::ReadAllText($hp, [Text.Encoding]::UTF8) -replace '<mo stretchy="true" form="(prefix|postfix)">', '<mo stretchy="false" form="$1" lspace="0" rspace="0">' -replace '<mo accent="true">', '<mo accent="true" stretchy="false">'
  [IO.File]::WriteAllText($hp, $h, (New-Object Text.UTF8Encoding $false))
  Pop-Location
  $html = 'file:///' + ((Join-Path $tmp 'report.html') -replace '\\', '/')
  $pdf = Join-Path $root 'report\report.pdf'
  $p = Start-Process -FilePath $chrome -Wait -PassThru -WindowStyle Hidden -ArgumentList @(
    '--headless', '--disable-gpu', '--no-pdf-header-footer', "--user-data-dir=$tmp\profile",
    "--print-to-pdf=`"$pdf`"", $html)
  if (-not (Test-Path $pdf)) { throw "printing failed" }
  # Chrome writes no Author; add it to the document information by an incremental update
  # (a new Info object, one xref entry and a trailer that points back to the old xref).
  $enc = [Text.Encoding]::GetEncoding(28591)
  $bytes = [IO.File]::ReadAllBytes($pdf); $s = $enc.GetString($bytes)
  $sx = $s.LastIndexOf('startxref'); $prev = [int64](($s.Substring($sx + 9) -split '\s+' | Where-Object { $_ })[0])
  $tr = $s.Substring($s.LastIndexOf('trailer'), $sx - $s.LastIndexOf('trailer'))
  $size = [regex]::Match($tr, '/Size (\d+)').Groups[1].Value; $rootRef = [regex]::Match($tr, '/Root (\d+ \d+ R)').Groups[1].Value
  $info = [regex]::Match($tr, '/Info (\d+) (\d+) R')
  $o = [regex]::Match($s, "(?m)^$($info.Groups[1].Value) $($info.Groups[2].Value) obj\s*(<<[\s\S]*?>>)\s*endobj")
  if (-not $o.Success) { throw "PDF Info object not found" }
  $dict = $o.Groups[1].Value -replace '/Author \((?:\\.|[^\\)])*\)', ''
  $dict = $dict.Substring(0, $dict.Length - 2) + "`n/Author ($author)>>"
  $objOff = $bytes.Length + 1
  $obj = "`n$($info.Groups[1].Value) $($info.Groups[2].Value) obj`n$dict`nendobj`n"
  $xrefOff = $objOff - 1 + $obj.Length
  $upd = $obj + "xref`n0 1`n0000000000 65535 f `n$($info.Groups[1].Value) 1`n" + $objOff.ToString('0000000000') + ' ' +
    ([int]$info.Groups[2].Value).ToString('00000') + " n `ntrailer`n<</Size $size /Root $rootRef /Info $($info.Groups[1].Value) $($info.Groups[2].Value) R /Prev $prev>>`nstartxref`n$xrefOff`n%%EOF`n"
  $fs = [IO.File]::Open($pdf, 'Append'); $ub = $enc.GetBytes($upd); $fs.Write($ub, 0, $ub.Length); $fs.Close()
  "Wrote report/report.pdf (links to $repo at $ref)"
} finally {
  Remove-Item -Recurse -Force $tmp -ErrorAction SilentlyContinue
}
