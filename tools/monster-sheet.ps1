# Turns a Gemini monster sheet (flat magenta background, NxN cells) into small game-size pixel sprites.
# Per cell: find the sprite on the magenta, shrink it by block averaging (anchored at the feet so frames A/B line up),
# push the colours darker and less saturated, reduce each frame pair to one shared K-colour palette, outline it.
# Usage:
#   powershell -File tools\monster-sheet.ps1 -Image art\monsters1.png -Preview out.png            (look first)
#   powershell -File tools\monster-sheet.ps1 -Image art\monsters1.png -OutDir art\mon -Names goblin_a,goblin_b,...
param(
  [Parameter(Mandatory)][string]$Image,
  [int]$Grid = 4,
  [double]$Scale = 0.04,     # sheet pixels -> game pixels (0.04: a 330px goblin becomes 13px)
  [int]$K = 9,               # colours per frame pair
  [double]$Sat = 0.82,       # saturation multiplier (lower = moodier)
  [double]$Gamma = 1.18,     # >1 darkens the mid tones
  [string]$Preview = '',     # write a zoomed preview sheet here
  [int]$Zoom = 8,
  [string]$OutDir = '',      # write each sprite at 1x here
  [string[]]$Names = @()
)
Add-Type -ReferencedAssemblies System.Drawing -TypeDefinition @'
using System; using System.Drawing; using System.Drawing.Imaging; using System.Collections.Generic;
public static class MonSheet {
  public static List<int[,]> Run(string src, int grid, double scale, int K, double sat, double gam) {
    var b = new Bitmap(src); int W = b.Width, H = b.Height;
    var d = b.LockBits(new Rectangle(0, 0, W, H), ImageLockMode.ReadOnly, PixelFormat.Format24bppRgb);
    int st = d.Stride; var buf = new byte[st * H];
    System.Runtime.InteropServices.Marshal.Copy(d.Scan0, buf, 0, buf.Length); b.UnlockBits(d); b.Dispose();
    Func<int, int, bool> bg = (x, y) => { int i = y * st + x * 3; int B = buf[i], G = buf[i + 1], R = buf[i + 2];
      return R > 140 && B > 140 && G < 130 && Math.Abs(R - B) < 100 && (R - G) > 70; };
    int cw = W / grid, ch = H / grid, blk = (int)Math.Round(1 / scale);
    var outs = new List<int[,]>(); var cols = new List<List<int[]>>();
    for (int gy = 0; gy < grid; gy++) for (int gx = 0; gx < grid; gx++) {
      int x0 = gx * cw, y0 = gy * ch, minx = int.MaxValue, maxx = -1, miny = int.MaxValue, maxy = -1;
      for (int y = y0 + 6; y < y0 + ch - 6; y++) for (int x = x0 + 6; x < x0 + cw - 6; x++)
        if (!bg(x, y)) { if (x < minx) minx = x; if (x > maxx) maxx = x; if (y < miny) miny = y; if (y > maxy) maxy = y; }
      if (maxx < 0) { outs.Add(new int[0, 0]); continue; }
      // anchor the block grid at the bottom centre so two frames of one walk cycle share their feet line
      int cx = (minx + maxx) / 2, tw = (int)Math.Ceiling((maxx - minx + 1) / (double)blk) + 1, th = (int)Math.Ceiling((maxy - miny + 1) / (double)blk);
      int left = cx - tw * blk / 2, top = maxy + 1 - th * blk;
      var px = new int[th, tw];
      for (int ty = 0; ty < th; ty++) for (int tx = 0; tx < tw; tx++) {
        long r = 0, g = 0, bb = 0, gr = 0, gg = 0, gb = 0; int n = 0, tot = 0, gn = 0;
        for (int y = top + ty * blk; y < top + (ty + 1) * blk; y++) for (int x = left + tx * blk; x < left + (tx + 1) * blk; x++) {
          if (x < x0 || x >= x0 + cw || y < y0 || y >= y0 + ch) continue; tot++;
          if (bg(x, y)) continue; int i = y * st + x * 3; int B0 = buf[i], G0 = buf[i + 1], R0 = buf[i + 2];
          bb += B0; g += G0; r += R0; n++;
          int mx = Math.Max(R0, Math.Max(G0, B0)), mn = Math.Min(R0, Math.Min(G0, B0));
          if (mx > 190 && mx - mn > 110) { gr += R0; gg += G0; gb += B0; gn++; } }
        if (tot == 0 || n < tot * 0.42) { px[ty, tx] = 0; continue; }
        // glowing bits (eyes, orbs, gems) would vanish in the average: keep them as-is, flagged by alpha 254 so the palette pass leaves them alone
        if (gn >= Math.Max(2, tot * 0.1)) { px[ty, tx] = (254 << 24) | ((int)(gr / gn) << 16) | ((int)(gg / gn) << 8) | (int)(gb / gn); continue; }
        double R = r / (double)n, G = g / (double)n, B = bb / (double)n, L = 0.3 * R + 0.59 * G + 0.11 * B;
        R = L + (R - L) * sat; G = L + (G - L) * sat; B = L + (B - L) * sat;
        Func<double, int> f = v => (int)Math.Max(0, Math.Min(255, 255 * Math.Pow(Math.Max(0, v) / 255, gam)));
        px[ty, tx] = (255 << 24) | (f(R) << 16) | (f(G) << 8) | f(B);
      }
      outs.Add(px);
    }
    // frame pairs (cells 0-1, 2-3 of each row) share one palette so A and B never flicker in colour
    for (int p = 0; p < outs.Count; p += 2) Quant(outs, p, Math.Min(p + 2, outs.Count), K);
    return outs;
  }
  static void Quant(List<int[,]> outs, int a, int z, int K) {
    var pts = new List<int>();
    for (int s = a; s < z; s++) foreach (int c in outs[s]) if (c != 0 && ((c >> 24) & 255) == 255) pts.Add(c);
    if (pts.Count == 0) return;
    var cen = new double[Math.Min(K, pts.Count), 3]; var rnd = new Random(7);
    for (int k = 0; k < cen.GetLength(0); k++) { int c = pts[(int)((k + .5) * pts.Count / cen.GetLength(0))]; cen[k, 0] = (c >> 16) & 255; cen[k, 1] = (c >> 8) & 255; cen[k, 2] = c & 255; }
    var lab = new int[pts.Count];
    for (int it = 0; it < 12; it++) {
      var sum = new double[cen.GetLength(0), 4];
      for (int i = 0; i < pts.Count; i++) { int c = pts[i]; double r = (c >> 16) & 255, g = (c >> 8) & 255, b = c & 255, best = 1e18; int bi = 0;
        for (int k = 0; k < cen.GetLength(0); k++) { double dd = (r - cen[k, 0]) * (r - cen[k, 0]) * .3 + (g - cen[k, 1]) * (g - cen[k, 1]) * .59 + (b - cen[k, 2]) * (b - cen[k, 2]) * .11; if (dd < best) { best = dd; bi = k; } }
        lab[i] = bi; sum[bi, 0] += r; sum[bi, 1] += g; sum[bi, 2] += b; sum[bi, 3]++; }
      for (int k = 0; k < cen.GetLength(0); k++) if (sum[k, 3] > 0) for (int j = 0; j < 3; j++) cen[k, j] = sum[k, j] / sum[k, 3];
    }
    int q = 0;
    for (int s = a; s < z; s++) { var m = outs[s];
      for (int y = 0; y < m.GetLength(0); y++) for (int x = 0; x < m.GetLength(1); x++) if (m[y, x] != 0) { if (((m[y, x] >> 24) & 255) == 254) { m[y, x] |= unchecked((int)0xFF000000); continue; } int k = lab[q++];
        m[y, x] = (255 << 24) | ((int)cen[k, 0] << 16) | ((int)cen[k, 1] << 8) | (int)cen[k, 2]; } }
  }
  // 1px dark outline around the sprite, drawn into a canvas one pixel larger on every side
  public static int[,] Outline(int[,] m) {
    int h = m.GetLength(0), w = m.GetLength(1); var o = new int[h + 2, w + 2]; int OL = unchecked((int)0xFF1B1424);
    Func<int, int, bool> on = (x, y) => x >= 0 && y >= 0 && x < w && y < h && m[y, x] != 0;
    for (int y = -1; y <= h; y++) for (int x = -1; x <= w; x++) {
      if (on(x, y)) o[y + 1, x + 1] = m[y, x];
      else if (on(x - 1, y) || on(x + 1, y) || on(x, y - 1) || on(x, y + 1)) o[y + 1, x + 1] = OL; }
    return o;
  }
  public static Bitmap ToBmp(int[,] m, int z) {
    int h = m.GetLength(0), w = m.GetLength(1); var bm = new Bitmap(Math.Max(1, w * z), Math.Max(1, h * z), PixelFormat.Format32bppArgb);
    for (int y = 0; y < h * z; y++) for (int x = 0; x < w * z; x++) bm.SetPixel(x, y, Color.FromArgb(m[y / z, x / z]));
    return bm;
  }
  // outline all, then write a zoomed preview and/or 1x pngs; returns one size line per cell
  public static string Finish(List<int[,]> sp, int grid, int zoom, string preview, string outDir, string[] names) {
    var ol = new List<int[,]>(); foreach (var m in sp) ol.Add(m.Length > 0 ? Outline(m) : m);
    var log = new System.Text.StringBuilder();
    if (preview != "") {
      int cell = 0; foreach (var m in ol) if (m.Length > 0) cell = Math.Max(cell, Math.Max(m.GetLength(0), m.GetLength(1)));
      int c = (cell + 4) * zoom; var pv = new Bitmap(grid * c, grid * c); var g = Graphics.FromImage(pv);
      g.Clear(Color.FromArgb(34, 32, 42)); var sh = new SolidBrush(Color.FromArgb(90, 10, 4, 16));
      for (int i = 0; i < ol.Count; i++) { var m = ol[i]; if (m.Length == 0) continue;
        int w = m.GetLength(1) * zoom, h = m.GetLength(0) * zoom, x = (i % grid) * c + (c - w) / 2, y = (i / grid) * c + c - h - 2 * zoom;
        g.FillEllipse(sh, x + w * .12f, y + h - zoom, w * .76f, zoom * 2);
        using (var bm = ToBmp(m, zoom)) g.DrawImageUnscaled(bm, x, y); }
      pv.Save(preview, ImageFormat.Png); g.Dispose(); pv.Dispose(); log.AppendLine("preview -> " + preview);
    }
    if (outDir != "") { System.IO.Directory.CreateDirectory(outDir);
      for (int i = 0; i < ol.Count && i < names.Length; i++) { if (ol[i].Length == 0 || names[i] == "") continue;
        using (var bm = ToBmp(ol[i], 1)) bm.Save(System.IO.Path.Combine(outDir, names[i] + ".png"), ImageFormat.Png); } }
    for (int i = 0; i < ol.Count; i++) if (ol[i].Length > 0) log.AppendLine("cell " + (i + 1) + ": " + ol[i].GetLength(1) + "x" + ol[i].GetLength(0));
    return log.ToString();
  }
}
'@
$sp = [MonSheet]::Run((Resolve-Path $Image).Path, $Grid, $Scale, $K, $Sat, $Gamma)
[MonSheet]::Finish($sp, $Grid, $Zoom, $Preview, $OutDir, [string[]]$Names)
