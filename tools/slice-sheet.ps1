# Cuts a 3x3 card-art sheet into nine images under art/.
# Usage: powershell -File tools\slice-sheet.ps1 -Image <path> -Sheet <1-7>
# Sheets 6 and 7 hold three takes of each earth icon: pick one and rename it (boulder_2.png -> boulder.png).
param(
  [Parameter(Mandatory)][string]$Image,
  [Parameter(Mandatory)][ValidateRange(1,7)][int]$Sheet,
  [int]$OutW = 256, [int]$OutH = 256
)
Add-Type -AssemblyName System.Drawing

$sheets = @{
  1 = 'fireball','pillar','flamewave','brand','meteor','sealfire','icespear','frostwave','icewall'
  2 = 'blizzard','iceage','sealfrost','chain','thunder','orb','overcharge','judgement','sealbolt'
  3 = 'curse','plague','harvest','shadow','lich','sealdark','gem','manastone','resonance'
  4 = 'power','haste','area','duration','split','crit','tome','luck','barrier'
  5 = 'gust','tornado','gale','tailwind','tempest','sealwind','stone','quake','spikes'
  6 = 'boulder','cataclysm','sealearth','boulder_2','cataclysm_2','sealearth_2','boulder_3','cataclysm_3','sealearth_3'
  7 = 'exec','echo','frail','exec_2','echo_2','frail_2','exec_3','echo_3','frail_3'
}
$ratio = $OutW / $OutH
$ids = $sheets[$Sheet]
$root = Split-Path $PSScriptRoot -Parent
$out = Join-Path $root 'art'
New-Item -ItemType Directory -Force $out | Out-Null

$src = [System.Drawing.Bitmap]::FromFile((Resolve-Path $Image))
$W = $src.Width; $H = $src.Height

# brightness profiles on a small copy
$sw = 360; $sh = [int]($H * $sw / $W)
$small = New-Object System.Drawing.Bitmap $sw, $sh
$g = [System.Drawing.Graphics]::FromImage($small)
$g.InterpolationMode = 'HighQualityBilinear'; $g.DrawImage($src, 0, 0, $sw, $sh); $g.Dispose()
$col = New-Object double[] $sw; $row = New-Object double[] $sh
for ($y = 0; $y -lt $sh; $y++) { for ($x = 0; $x -lt $sw; $x++) {
  $p = $small.GetPixel($x, $y); $b = ($p.R + $p.G + $p.B) / 3
  $col[$x] += $b / $sh; $row[$y] += $b / $sw } }
$small.Dispose()

function Find-Gutter([double[]]$prof, [double]$center) {
  $n = $prof.Length; $lo = [int]($n * ($center - .08)); $hi = [int]($n * ($center + .08))
  $mi = $lo; for ($i = $lo; $i -le $hi; $i++) { if ($prof[$i] -lt $prof[$mi]) { $mi = $i } }
  $sorted = $prof | Sort-Object; $med = $sorted[[int]($n / 2)]
  $th = $prof[$mi] + .35 * ($med - $prof[$mi])
  $a = $mi; while ($a -gt $lo -and $prof[$a - 1] -lt $th) { $a-- }
  $b = $mi; while ($b -lt $hi -and $prof[$b + 1] -lt $th) { $b++ }
  return @(($a / $n), (($b + 1) / $n))
}
function Find-Edge([double[]]$prof, [bool]$fromEnd) {
  $n = $prof.Length; $sorted = $prof | Sort-Object; $med = $sorted[[int]($n / 2)]
  $th = .35 * $med; $lim = [int]($n * .06); $k = 0
  while ($k -lt $lim) { $i = if ($fromEnd) { $n - 1 - $k } else { $k }; if ($prof[$i] -ge $th) { break }; $k++ }
  if ($fromEnd) { return 1 - $k / $n } else { return $k / $n }
}

$cx = @((Find-Edge $col $false)) + (Find-Gutter $col (1/3)) + (Find-Gutter $col (2/3)) + @((Find-Edge $col $true))
$cy = @((Find-Edge $row $false)) + (Find-Gutter $row (1/3)) + (Find-Gutter $row (2/3)) + @((Find-Edge $row $true))
# cx = left, g1a, g1b, g2a, g2b, right  -> cells [left,g1a] [g1b,g2a] [g2b,right]
$xs = @(@($cx[0], $cx[1]), @($cx[2], $cx[3]), @($cx[4], $cx[5]))
$ys = @(@($cy[0], $cy[1]), @($cy[2], $cy[3]), @($cy[4], $cy[5]))

$i = 0
foreach ($r in 0..2) { foreach ($c in 0..2) {
  $x0 = $xs[$c][0]; $x1 = $xs[$c][1]; $y0 = $ys[$r][0]; $y1 = $ys[$r][1]
  $ix = ($x1 - $x0) * .012; $iy = ($y1 - $y0) * .012   # small inset to drop gutter fringe
  $rect = New-Object System.Drawing.Rectangle ([int](($x0 + $ix) * $W)), ([int](($y0 + $iy) * $H)), ([int](($x1 - $x0 - 2 * $ix) * $W)), ([int](($y1 - $y0 - 2 * $iy) * $H))
  # crop to the output ratio around the centre
  $want = $rect.Height * $ratio
  if ($rect.Width -gt $want) { $d = [int](($rect.Width - $want) / 2); $rect.X += $d; $rect.Width = [int]$want }
  else { $wantH = $rect.Width / $ratio; $d = [int](($rect.Height - $wantH) / 2); $rect.Y += $d; $rect.Height = [int]$wantH }
  $dst = New-Object System.Drawing.Bitmap $OutW, $OutH
  $g = [System.Drawing.Graphics]::FromImage($dst)
  $g.InterpolationMode = 'NearestNeighbor'; $g.PixelOffsetMode = 'Half'
  $g.DrawImage($src, (New-Object System.Drawing.Rectangle 0, 0, $OutW, $OutH), $rect, 'Pixel'); $g.Dispose()
  $file = Join-Path $out ($ids[$i] + '.png'); $dst.Save($file, [System.Drawing.Imaging.ImageFormat]::Png); $dst.Dispose()
  "{0} <- x {1:N0}-{2:N0}, y {3:N0}-{4:N0}" -f $ids[$i], $rect.X, ($rect.X + $rect.Width), $rect.Y, ($rect.Y + $rect.Height)
  $i++
} }
$src.Dispose()
