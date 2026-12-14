# Pulls the monsters out of the Gemini sheets in art/monsters (dark background, 4x4 layout with labels) and turns
# each one into a small palette grid for index.html (MONS block). All sprites are mirrored to face right.
# Per sprite: model the background row by row from the cell edges, flood it in from the border (the soft drop shadow is
# close to the background and goes with it, the crisp dark outline stops the flood), shrink by picking the dominant
# colour of each block (glowing colours win if there are enough of them), share a 12-colour palette between the A and B
# frames, then drop the outer dark ring because the game draws its own outline.
# Usage: powershell -File tools\monster-extract.ps1 [-Preview out.png] [-Js out.js] [-Only rat,imp]
param([string]$Preview = '', [string]$Js = '', [string[]]$Only = @(), [int]$Zoom = 6)
$dir = Join-Path (Split-Path $PSScriptRoot -Parent) 'art\monsters'
# key, sheet, slot (1-8: row-major pairs; slot n = row (n-1)/2, left or right pair), game height in pixels
$spec = @(
 'imp,113-120,1,15','plague,113-120,2,17','skeleton,113-120,3,16','orc,113-120,4,18',
 'gargoyle,113-120,5,16','werewolf,113-120,6,18','wraith,113-120,7,16','shaman,113-120,8,16',
 'cultist,121-128,1,16','mummy,121-128,2,16','minotaur,121-128,3,42','dknight,121-128,4,18',
 'fishman,121-128,5,17','ogre,121-128,6,20','bknight,121-128,7,17','spider,121-128,8,13',
 'firedemon,129-136,1,17','crystal,129-136,2,19','frog,129-136,3,16','assassin,129-136,4,16',
 'mushroom,129-136,5,15','rat,129-136,6,15','harpy,129-136,7,16','stonegolem,129-136,8,19',
 'vampire,137-144,1,17','medusa,137-144,2,42','anubis,137-144,3,42','lizard,137-144,4,17',
 'frostgolem,137-144,5,19','satyr,137-144,6,17','centaur,137-144,7,18','manticore,137-144,8,39','shroom,129-136,5,9','spiderling,121-128,8,8',
 # sheets named sheet2_* have 8 columns (pairs side by side); a 5th field 'ab' keeps frame B too (dragon wings)
 'dragon,2_121-136,3,39,ab','drake,2_121-136,3,17'
)
Add-Type -ReferencedAssemblies System.Drawing -TypeDefinition @'
using System; using System.Drawing; using System.Drawing.Imaging; using System.Collections.Generic; using System.Linq;
public class MonX {
  byte[] buf; int st, W, H;
  public MonX(string f) { var b = new Bitmap(f); W = b.Width; H = b.Height;
    var d = b.LockBits(new Rectangle(0, 0, W, H), ImageLockMode.ReadOnly, PixelFormat.Format24bppRgb); st = d.Stride;
    buf = new byte[st * H]; System.Runtime.InteropServices.Marshal.Copy(d.Scan0, buf, 0, buf.Length); b.UnlockBits(d); b.Dispose(); }
  int R(int x, int y) { return buf[y * st + x * 3 + 2]; } int G(int x, int y) { return buf[y * st + x * 3 + 1]; } int B(int x, int y) { return buf[y * st + x * 3]; }
  // returns the sprite as ARGB grid (0 = empty, alpha 254 = glow), already mirrored
  public int[,] Cut(int cx, int y0, int y1, double targetH, int hw) {
    int x0 = cx - hw, x1 = cx + hw, w = x1 - x0, h = y1 - y0;
    // background colour per row from 22px strips at both cell edges, smoothed over 9 rows
    var bg = new double[h, 3];
    for (int y = 0; y < h; y++) { var rs = new List<int>(); var gs = new List<int>(); var bs = new List<int>();
      for (int x = 0; x < 22; x++) foreach (int xx in new[] { x0 + x, x1 - 1 - x }) { rs.Add(R(xx, y0 + y)); gs.Add(G(xx, y0 + y)); bs.Add(B(xx, y0 + y)); }
      rs.Sort(); gs.Sort(); bs.Sort(); bg[y, 0] = rs[rs.Count / 2]; bg[y, 1] = gs[gs.Count / 2]; bg[y, 2] = bs[bs.Count / 2]; }
    var bgs = new double[h, 3];
    for (int y = 0; y < h; y++) for (int c = 0; c < 3; c++) { double s = 0; int n = 0; for (int k = -4; k <= 4; k++) { int yy = y + k; if (yy < 0 || yy >= h) continue; s += bg[yy, c]; n++; } bgs[y, c] = s / n; }
    Func<int, int, double> dist = (x, y) => Math.Max(Math.Abs(R(x0 + x, y0 + y) - bgs[y, 0]), Math.Max(Math.Abs(G(x0 + x, y0 + y) - bgs[y, 1]), Math.Abs(B(x0 + x, y0 + y) - bgs[y, 2])));
    var near = new bool[h, w]; for (int y = 0; y < h; y++) for (int x = 0; x < w; x++) near[y, x] = dist(x, y) < 11;
    // flood the background in from the border
    var bgm = new bool[h, w]; var q = new Queue<int>();
    for (int x = 0; x < w; x++) { foreach (int y in new[] { 0, h - 1 }) if (near[y, x] && !bgm[y, x]) { bgm[y, x] = true; q.Enqueue(y * w + x); } }
    for (int y = 0; y < h; y++) { foreach (int x in new[] { 0, w - 1 }) if (near[y, x] && !bgm[y, x]) { bgm[y, x] = true; q.Enqueue(y * w + x); } }
    while (q.Count > 0) { int p = q.Dequeue(), px = p % w, py = p / w;
      foreach (var d in new[] { new[] { 1, 0 }, new[] { -1, 0 }, new[] { 0, 1 }, new[] { 0, -1 } }) { int nx = px + d[0], ny = py + d[1];
        if (nx < 0 || ny < 0 || nx >= w || ny >= h || bgm[ny, nx] || !near[ny, nx]) continue; bgm[ny, nx] = true; q.Enqueue(ny * w + nx); } }
    // enclosed holes that are clearly background (gaps between legs) also count as background
    var seen = new bool[h, w];
    for (int y = 0; y < h; y++) for (int x = 0; x < w; x++) { if (bgm[y, x] || seen[y, x] || !near[y, x]) continue;
      var comp = new List<int>(); double sd = 0; q.Enqueue(y * w + x); seen[y, x] = true;
      while (q.Count > 0) { int p = q.Dequeue(), px = p % w, py = p / w; comp.Add(p); sd += dist(px, py);
        foreach (var d in new[] { new[] { 1, 0 }, new[] { -1, 0 }, new[] { 0, 1 }, new[] { 0, -1 } }) { int nx = px + d[0], ny = py + d[1];
          if (nx < 0 || ny < 0 || nx >= w || ny >= h || seen[ny, nx] || bgm[ny, nx] || !near[ny, nx]) continue; seen[ny, nx] = true; q.Enqueue(ny * w + nx); } }
      if (comp.Count >= 110 && sd / comp.Count < 6.5) foreach (int p in comp) bgm[p / w, p % w] = true; }
    // drop specks
    var fg = new bool[h, w]; for (int y = 0; y < h; y++) for (int x = 0; x < w; x++) fg[y, x] = !bgm[y, x];
    var lab = new bool[h, w];
    for (int y = 0; y < h; y++) for (int x = 0; x < w; x++) { if (!fg[y, x] || lab[y, x]) continue; var comp = new List<int>(); q.Enqueue(y * w + x); lab[y, x] = true;
      while (q.Count > 0) { int p = q.Dequeue(), px = p % w, py = p / w; comp.Add(p);
        foreach (var d in new[] { new[] { 1, 0 }, new[] { -1, 0 }, new[] { 0, 1 }, new[] { 0, -1 } }) { int nx = px + d[0], ny = py + d[1];
          if (nx < 0 || ny < 0 || nx >= w || ny >= h || lab[ny, nx] || !fg[ny, nx]) continue; lab[ny, nx] = true; q.Enqueue(ny * w + nx); } }
      if (comp.Count < 60) foreach (int p in comp) fg[p / w, p % w] = false; }
    int mnx = w, mxx = -1, mny = h, mxy = -1;
    for (int y = 0; y < h; y++) for (int x = 0; x < w; x++) if (fg[y, x]) { mnx = Math.Min(mnx, x); mxx = Math.Max(mxx, x); mny = Math.Min(mny, y); mxy = Math.Max(mxy, y); }
    if (mxx < 0) return new int[0, 0];
    double blk = (mxy - mny + 1) / targetH; int th = (int)Math.Round(targetH), tw = (int)Math.Ceiling((mxx - mnx + 1) / blk);
    double left = (mnx + mxx + 1) / 2.0 - tw * blk / 2, top = mxy + 1 - th * blk;
    var o = new int[th, tw];
    for (int ty = 0; ty < th; ty++) for (int tx = 0; tx < tw; tx++) {
      int ax = (int)Math.Floor(left + tx * blk), bx = (int)Math.Floor(left + (tx + 1) * blk), ay = (int)Math.Floor(top + ty * blk), by = (int)Math.Floor(top + (ty + 1) * blk);
      var bk = new Dictionary<int, List<int>>(); int tot = 0, nf = 0; long gr = 0, gg = 0, gb = 0; int gn = 0;
      for (int y = ay; y < by; y++) for (int x = ax; x < bx; x++) { tot++; if (x < 0 || y < 0 || x >= w || y >= h || !fg[y, x]) continue; nf++;
        int r = R(x0 + x, y0 + y), g = G(x0 + x, y0 + y), b = B(x0 + x, y0 + y);
        int key = (r >> 4) << 8 | (g >> 4) << 4 | (b >> 4); if (!bk.ContainsKey(key)) bk[key] = new List<int>(); bk[key].Add(r << 16 | g << 8 | b);
        int mx = Math.Max(r, Math.Max(g, b)), mn = Math.Min(r, Math.Min(g, b)); if (mx > 175 && mx - mn > 95) { gr += r; gg += g; gb += b; gn++; } }
      if (tot == 0 || nf < tot * 0.45) continue;
      if (gn >= Math.Max(2, tot * 0.12)) { o[ty, tx] = (254 << 24) | (int)(gr / gn) << 16 | (int)(gg / gn) << 8 | (int)(gb / gn); continue; }
      // dominant colour: biggest bucket together with its neighbouring buckets
      int bestK = 0, bestN = -1;
      foreach (var kv in bk) { int n = 0; foreach (var kv2 in bk) { int a = kv.Key, c = kv2.Key;
          if (Math.Abs((a >> 8) - (c >> 8)) <= 1 && Math.Abs(((a >> 4) & 15) - ((c >> 4) & 15)) <= 1 && Math.Abs((a & 15) - (c & 15)) <= 1) n += kv2.Value.Count; }
        if (n > bestN) { bestN = n; bestK = kv.Key; } }
      long sr = 0, sg = 0, sb = 0; int sn = 0;
      foreach (var kv2 in bk) { int a = bestK, c = kv2.Key;
        if (Math.Abs((a >> 8) - (c >> 8)) <= 1 && Math.Abs(((a >> 4) & 15) - ((c >> 4) & 15)) <= 1 && Math.Abs((a & 15) - (c & 15)) <= 1)
          foreach (int v in kv2.Value) { sr += v >> 16; sg += (v >> 8) & 255; sb += v & 255; sn++; } }
      o[ty, tx] = (255 << 24) | (int)(sr / sn) << 16 | (int)(sg / sn) << 8 | (int)(sb / sn);
    }
    // mirror so the monster faces right
    var m = new int[th, tw]; for (int y = 0; y < th; y++) for (int x = 0; x < tw; x++) m[y, x] = o[y, tw - 1 - x];
    return m;
  }
  public static void Quant(int[,] a, int[,] b, int K) {
    var pts = new List<int>(); foreach (var m in new[] { a, b }) foreach (int c in m) if (c != 0 && ((c >> 24) & 255) == 255) pts.Add(c & 0xFFFFFF);
    if (pts.Count == 0) return; pts.Sort((p, r) => Lum(p).CompareTo(Lum(r)));
    int k = Math.Min(K, pts.Count); var cen = new double[k, 3];
    for (int i = 0; i < k; i++) { int c = pts[(int)((i + .5) * pts.Count / k)]; cen[i, 0] = c >> 16; cen[i, 1] = (c >> 8) & 255; cen[i, 2] = c & 255; }
    for (int it = 0; it < 15; it++) { var s = new double[k, 4];
      foreach (int c in pts) { int bi = Near(cen, c); s[bi, 0] += c >> 16; s[bi, 1] += (c >> 8) & 255; s[bi, 2] += c & 255; s[bi, 3]++; }
      for (int i = 0; i < k; i++) if (s[i, 3] > 0) for (int j = 0; j < 3; j++) cen[i, j] = s[i, j] / s[i, 3]; }
    // dark monsters vanish on the track: lift their tones (gamma) when the whole sprite is dim
    double ml = 0; foreach (int c in pts) ml += Lum(c); ml /= pts.Count;
    if (ml < 78) { double gm = ml < 55 ? .72 : .84; for (int i = 0; i < k; i++) for (int j = 0; j < 3; j++) cen[i, j] = 255 * Math.Pow(cen[i, j] / 255, gm); }
    var gp = new List<int>(); foreach (var m in new[] { a, b }) foreach (int c in m) if (c != 0 && ((c >> 24) & 255) == 254) gp.Add(c & 0xFFFFFF);
    var gc = new double[Math.Max(1, Math.Min(4, gp.Count)), 3];
    if (gp.Count > 0) { gp.Sort((p, r) => Lum(p).CompareTo(Lum(r))); int gk = gc.GetLength(0);
      for (int i = 0; i < gk; i++) { int c = gp[(int)((i + .5) * gp.Count / gk)]; gc[i, 0] = c >> 16; gc[i, 1] = (c >> 8) & 255; gc[i, 2] = c & 255; }
      for (int it = 0; it < 10; it++) { var s = new double[gk, 4]; foreach (int c in gp) { int bi = Near(gc, c); s[bi, 0] += c >> 16; s[bi, 1] += (c >> 8) & 255; s[bi, 2] += c & 255; s[bi, 3]++; }
        for (int i = 0; i < gk; i++) if (s[i, 3] > 0) for (int j = 0; j < 3; j++) gc[i, j] = s[i, j] / s[i, 3]; } }
    foreach (var m in new[] { a, b }) for (int y = 0; y < m.GetLength(0); y++) for (int x = 0; x < m.GetLength(1); x++) { int c = m[y, x];
      if (c == 0) continue; if (((c >> 24) & 255) == 254) { int gi = Near(gc, c & 0xFFFFFF); m[y, x] = unchecked((int)0xFF000000) | (int)gc[gi, 0] << 16 | (int)gc[gi, 1] << 8 | (int)gc[gi, 2]; continue; }
      int bi = Near(cen, c & 0xFFFFFF); m[y, x] = unchecked((int)0xFF000000) | (int)cen[bi, 0] << 16 | (int)cen[bi, 1] << 8 | (int)cen[bi, 2]; }
  }
  static double Lum(int c) { return .3 * (c >> 16) + .59 * ((c >> 8) & 255) + .11 * (c & 255); }
  static int Near(double[,] cen, int c) { double r = c >> 16, g = (c >> 8) & 255, b = c & 255, best = 1e18; int bi = 0;
    for (int i = 0; i < cen.GetLength(0); i++) { double d = (r - cen[i, 0]) * (r - cen[i, 0]) * .3 + (g - cen[i, 1]) * (g - cen[i, 1]) * .59 + (b - cen[i, 2]) * (b - cen[i, 2]) * .11; if (d < best) { best = d; bi = i; } } return bi; }
  // the game adds its own outline, so peel dark pixels off the outer edge once
  public static void Peel(int[,] m) { int h = m.GetLength(0), w = m.GetLength(1); var kill = new List<int[]>();
    Func<int, int, bool> on = (x, y) => x >= 0 && y >= 0 && x < w && y < h && m[y, x] != 0;
    for (int y = 0; y < h; y++) for (int x = 0; x < w; x++) { if (!on(x, y)) continue; int c = m[y, x];
      if (Lum(c & 0xFFFFFF) < 34 && (!on(x - 1, y) || !on(x + 1, y) || !on(x, y - 1) || !on(x, y + 1))) kill.Add(new[] { x, y }); }
    foreach (var p in kill) m[p[1], p[0]] = 0; }
  public static string ToJs(string key, int[,] a, int[,] b) {
    const string CH = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789";
    var pal = new List<int>(); var sb = new System.Text.StringBuilder();
    Func<int[,], string> grid = m => { var rows = new List<string>(); for (int y = 0; y < m.GetLength(0); y++) { var r = new System.Text.StringBuilder();
        for (int x = 0; x < m.GetLength(1); x++) { int c = m[y, x] & 0xFFFFFF; if (m[y, x] == 0) { r.Append('.'); continue; } int i = pal.IndexOf(c); if (i < 0) { pal.Add(c); i = pal.Count - 1; } r.Append(CH[i]); }
        rows.Add("'" + r.ToString().TrimEnd('.') + "'"); }
      while (rows.Count > 0 && rows[0] == "''") rows.RemoveAt(0); return "[" + string.Join(",", rows) + "]"; };
    string ga = grid(a), gb = b == null ? null : grid(b);
    sb.Append(" " + key + ":{p:'" + string.Join(",", pal.Select(c => c.ToString("x6"))) + "',a:" + ga);
    if (gb != null && gb != ga) sb.Append(",b:" + gb);
    sb.Append("},"); return sb.ToString();
  }
  public static Bitmap Draw(List<int[,]> ms, int cols, int z) {
    int cw = 0, ch = 0; foreach (var m in ms) { cw = Math.Max(cw, m.GetLength(1)); ch = Math.Max(ch, m.GetLength(0)); }
    cw = (cw + 4) * z; ch = (ch + 4) * z; int rows = (ms.Count + cols - 1) / cols;
    var bm = new Bitmap(cols * cw, rows * ch); var g = Graphics.FromImage(bm); g.Clear(Color.FromArgb(52, 74, 44));
    for (int i = 0; i < ms.Count; i++) { var m = ms[i]; int h = m.GetLength(0), w = m.GetLength(1), ox = (i % cols) * cw + (cw - w * z) / 2, oy = (i / cols) * ch + ch - (h + 2) * z;
      Func<int, int, bool> on = (x, y) => x >= 0 && y >= 0 && x < w && y < h && m[y, x] != 0;
      for (int y = -1; y <= h; y++) for (int x = -1; x <= w; x++) { Color c;
        if (on(x, y)) c = Color.FromArgb(m[y, x] | unchecked((int)0xFF000000)); else if (on(x - 1, y) || on(x + 1, y) || on(x, y - 1) || on(x, y + 1)) c = Color.FromArgb(27, 20, 36); else continue;
        using (var br = new SolidBrush(c)) g.FillRectangle(br, ox + x * z, oy + y * z, z, z); } }
    g.Dispose(); return bm; }
}
'@
$rowsY = @(@(70, 298), @(330, 540), @(575, 786), @(818, 1024)); $colX = @(418, 805, 1190, 1578); $colX8 = @(210, 418, 668, 876, 1123, 1331, 1578, 1786)
$sheets = @{}; $out = @(); $sbJs = New-Object System.Text.StringBuilder
foreach ($line in $spec) { $k, $sh, $slot, $ht, $keepB = $line.Split(','); if ($Only.Count -and $Only -notcontains $k) { continue }
  if (-not $sheets[$sh]) { $sheets[$sh] = New-Object MonX (Join-Path $dir $(if ($sh.StartsWith('2_')) { "sheet$sh.jpg" } else { "sheet_$sh.jpg" })) }
  $s = [int]$slot - 1
  if ($sh.StartsWith('2_')) { $cx = $colX8; $r = [Math]::Floor($s / 4); $c = ($s % 4) * 2; $hw = 108 } else { $cx = $colX; $r = [Math]::Floor($s / 2); $c = ($s % 2) * 2; $hw = 185 }
  $a = $sheets[$sh].Cut($cx[$c], $rowsY[$r][0], $rowsY[$r][1], [double]$ht, $hw)
  $b = $sheets[$sh].Cut($cx[$c + 1], $rowsY[$r][0], $rowsY[$r][1], [double]$ht, $hw)
  [MonX]::Quant($a, $b, 12); [MonX]::Peel($a); [MonX]::Peel($b)
  $out += , $a; $out += , $b
  if ($keepB -eq 'ab') { [void]$sbJs.AppendLine([MonX]::ToJs($k, $a, $b)) } else { [void]$sbJs.AppendLine([MonX]::ToJs($k, $a, $null)) }
  "{0}: {1}x{2}" -f $k, $a.GetLength(1), $a.GetLength(0) }
if ($Preview) { $l = New-Object 'System.Collections.Generic.List[int[,]]'; foreach ($m in $out) { $l.Add($m) }; $bm = [MonX]::Draw($l, 8, $Zoom); $bm.Save($Preview); $bm.Dispose(); "preview -> $Preview" }
if ($Js) { [IO.File]::WriteAllText($Js, $sbJs.ToString(), (New-Object Text.UTF8Encoding $false)); "js -> $Js" }
