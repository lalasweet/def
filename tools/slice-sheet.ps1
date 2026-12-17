# Cuts a 3x3 card-art sheet into nine images under art/.
# Usage: powershell -File tools\slice-sheet.ps1 -Image <path> -Sheet <1-26>
# Sheet 26: ultimate spells (art/u_*.png); slot 9 is a second take of the lightning one (u_bolt_2).
# Sheet 25: wave events (art/ev_*.png).
# Sheets 21-24: binding spells (art/k_*.png); slots 2-9 of sheet 24 are second takes (k_magma_2 etc).
# Sheets 18-20: the fifth spell of each element and its awakenings; slot 9 is a second take (titan_2, frostcore_2, prism_2).
# Sheets 13-17: nature/light spells, unlock passives, boss relics (r_*), nature/light awakenings; slot 9 of 16-17 is a second take of a seal.
# Sheets 7-12: awakening branches (<spell>_a/_b); slot 9 of sheets 10-12 is a second take of a new passive (exec_2 etc). Sheet 6 holds three takes of each earth icon: pick one and rename it (boulder_2.png -> boulder.png).
param(
  [Parameter(Mandatory)][string]$Image,
  [Parameter(Mandatory)][ValidateRange(1,26)][int]$Sheet,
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
  7 = 'fireball_a','fireball_b','pillar_a','pillar_b','flamewave_a','flamewave_b','brand_a','brand_b','exec'
  8 = 'icespear_a','icespear_b','frostwave_a','frostwave_b','icewall_a','icewall_b','blizzard_a','blizzard_b','echo'
  9 = 'chain_a','chain_b','thunder_a','thunder_b','orb_a','orb_b','overcharge_a','overcharge_b','frail'
  10 = 'curse_a','curse_b','plague_a','plague_b','harvest_a','harvest_b','shadow_a','shadow_b','exec_2'
  11 = 'gust_a','gust_b','tornado_a','tornado_b','gale_a','gale_b','tailwind_a','tailwind_b','echo_2'
  12 = 'stone_a','stone_b','quake_a','quake_b','spikes_a','spikes_b','boulder_a','boulder_b','frail_2'
  13 = 'thorn','vines','bloom','grove','ray','halo','smite','sanct','sealnature'
  14 = 'seallight','hunter','greed','catalyst','r_ember','r_hourglass','r_crown','r_lens','r_boots'
  15 = 'r_tome','r_heart','r_mirror','r_skull','r_wall','r_star','r_prism','r_root','r_fang'
  16 = 'thorn_a','thorn_b','vines_a','vines_b','bloom_a','bloom_b','grove_a','grove_b','seallight_2'
  17 = 'ray_a','ray_b','halo_a','halo_b','smite_a','smite_b','sanct_a','sanct_b','sealnature_2'
  18 = 'beacon','frostcore','mark','terror','vacuum','titan','flytrap','prism','titan_2'
  19 = 'beacon_a','beacon_b','frostcore_a','frostcore_b','mark_a','mark_b','terror_a','terror_b','frostcore_2'
  20 = 'vacuum_a','vacuum_b','titan_a','titan_b','flytrap_a','flytrap_b','prism_a','prism_b','prism_2'
  21 = 'k_magma','k_steam','k_plasma','k_hellfire','k_firestorm','k_wildfire','k_solar','k_hail','k_soulfrost'
  22 = 'k_whiteout','k_permafrost','k_frostbloom','k_diamond','k_blackbolt','k_thunderbird','k_rod','k_thundertree','k_hammer'
  23 = 'k_blackhole','k_specter','k_rot','k_eclipse','k_sandstorm','k_petals','k_feather','k_comet','k_rootquake'
  24 = 'k_photosyn','k_magma_2','k_hail_2','k_blackhole_2','k_comet_2','k_plasma_2','k_eclipse_2','k_thunderbird_2','k_steam_2'
  25 = 'ev_blood','ev_horde','ev_haste','ev_elite','ev_fog','ev_gold','ev_surge','ev_meteor','ev_bless'
  26 = 'u_fire','u_frost','u_bolt','u_dark','u_wind','u_earth','u_nature','u_light','u_bolt_2'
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
# some sheets come back with white gutters: if the outer edge is brighter than the middle, flip the profiles so gutters read dark
$edgeB = ($col[0] + $col[1] + $col[$sw - 1] + $col[$sw - 2]) / 4; $midB = ($col | Sort-Object)[[int]($sw / 2)]
if ($edgeB -gt $midB) { for ($i = 0; $i -lt $sw; $i++) { $col[$i] = 255 - $col[$i] }; for ($i = 0; $i -lt $sh; $i++) { $row[$i] = 255 - $row[$i] }; 'light gutters' }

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
