param(
  [string]$XmlDir = 'E:\i-bus\work\apktool\res\xml',
  [string]$Strings = 'E:\i-bus\work\apktool\res\values\strings.xml',
  [string]$StringsRu = 'E:\i-bus\work\apktool\res\values-ru\strings.xml',
  [string]$Out = 'E:\i-bus\work\tools\prefs.tsv',
  [string[]]$Files = @('preferences.xml','preferences_interface.xml','preferences_sport_mode.xml','preferences_mfl.xml','preferences_widget.xml')
)

function Load-Strings([string]$p) {
  $m = @{}
  if (-not (Test-Path $p)) { return $m }
  foreach ($l in Get-Content -LiteralPath $p -Encoding UTF8) {
    if ($l -match '<string name="([^"]+)"[^>]*>(.*)</string>') { $m[$matches[1]] = $matches[2] }
  }
  return $m
}

$en = Load-Strings $Strings
$ru = Load-Strings $StringsRu

function Res([string]$v, $map) {
  if ($null -eq $v) { return '' }
  if ($v -match '^@string/(.+)$') { $n = $matches[1]; if ($map.ContainsKey($n)) { return $map[$n] } else { return "<MISSING:$n>" } }
  return $v
}

$rows = New-Object System.Collections.Generic.List[string]
$rows.Add("file`tscreen`ttype`tkey_ref`tkey`ttitle_ref`ttitle_en`ttitle_ru`tdefault")

foreach ($f in $Files) {
  $p = Join-Path $XmlDir $f
  if (-not (Test-Path $p)) { continue }
  $stack = New-Object System.Collections.Generic.List[object]
  foreach ($line in Get-Content -LiteralPath $p -Encoding UTF8) {
    if ($line -match '^\s*<\?xml') { continue }
    # closing tags
    if ($line -match '^\s*</(PreferenceScreen|PreferenceCategory)>') {
      if ($stack.Count -gt 0) { $stack.RemoveAt($stack.Count - 1) }
      continue
    }
    $m = [regex]::Match($line, '^\s*<([A-Za-z0-9_.]+)\s(.*?)/?>\s*$')
    if (-not $m.Success) { continue }
    $tag = $m.Groups[1].Value
    $attrs = $m.Groups[2].Value
    $selfClosing = $m.Groups[2].Value -match '/\s*$' -or $line -match '/>\s*$'
    $short = ($tag -split '\.')[-1]
    if ($short -in @('PreferenceScreen','PreferenceCategory')) {
      $t = ''
      $tm = [regex]::Match($attrs, 'android:title="([^"]*)"')
      if ($tm.Success) { $t = Res $tm.Groups[1].Value $en }
      if (-not $selfClosing) { $stack.Add([pscustomobject]@{ Tag = $short; Title = $t }) }
      continue
    }
    $kt = [regex]::Match($attrs, 'android:key="([^"]*)"')
    $tt = [regex]::Match($attrs, 'android:title="([^"]*)"')
    $dv = [regex]::Match($attrs, 'android:defaultValue="([^"]*)"')
    $keyRef = if ($kt.Success) { $kt.Groups[1].Value } else { '' }
    $titleRef = if ($tt.Success) { $tt.Groups[1].Value } else { '' }
    $screenPath = (@($stack | ForEach-Object { $_.Title }) -join ' > ')
    $titleEn = Res $titleRef $en
    $titleRu = Res $titleRef $ru
    $default = if ($dv.Success) { Res $dv.Groups[1].Value $en } else { '' }
    $keyVal = Res $keyRef $en
    $rows.Add(($f, $screenPath, $short, $keyRef, $keyVal, $titleRef, $titleEn, $titleRu, $default) -join "`t")
  }
}

$rows | Set-Content -LiteralPath $Out -Encoding UTF8
"rows=" + ($rows.Count - 1)
