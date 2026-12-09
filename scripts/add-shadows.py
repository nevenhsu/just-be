#!/usr/bin/env python3
"""在圖上本機畫逆光夕陽的長影子（不用 AI）。

用法：
  python3 -I scripts/add-shadows.py <底圖.jpg> <輸出.jpg> --sun X,Y "x1,x2,y,長度[,身寬]; ..." [--alpha 0.35] [--blur 10]

--sun：太陽正下方、地平線上那一點（底圖像素座標）。逆光時影子從這點經過物體著地處、
       往鏡頭方向延伸。透視下每條影子方向不同（往鏡頭放射開），但在地面上彼此平行，這才對。
每個影子：x1～x2 是著地處（腳、木樁底）的寬，y 是著地高度，長度是影子在畫面上的長，
          身寬是影子中段（身體）的寬，預設等於著地寬。形狀：腳細 → 身體寬 → 頭收窄。
--shape simple：簡單長條（不分腳、身、頭），使用者 2026-12-09 選定的樣式。
--alpha：腳邊最深的壓暗比例，往遠處漸淡到約三分之一。--blur：邊緣柔化。
--flatten "x,y,w,h;..."：先把這些框內沙地的明暗攤平（去掉舊影子、保留沙粒），再畫新影子。
       「-x,y,w,h」是保護框（人物、鞋、鷗、木樁），從攤平範圍扣掉；離物體留 30px，不然邊會亮一圈。
       只提亮不壓暗，所以貝殼不用保護；有暗角的畫面框要離邊框 80px 以上。AI 擦影子擦不乾淨，殘影＋新影子
       會變成多重影子，所以一律先攤平（見 PITFALLS.md 第 2 節）。
"""
import math, os, subprocess, sys, tempfile

def main():
    args = sys.argv[1:]
    opts = {"--alpha": "0.35", "--blur": "10", "--sun": "", "--flatten": "", "--shape": "body"}
    pos = []
    i = 0
    while i < len(args):
        if args[i] in opts:
            opts[args[i]] = args[i + 1]; i += 2
        else:
            pos.append(args[i]); i += 1
    if len(pos) != 3 or not opts["--sun"]:
        print(__doc__, file=sys.stderr); sys.exit(1)
    src, out, spec = pos
    sx, sy = map(float, opts["--sun"].split(","))
    w, h = map(int, subprocess.check_output(
        ["ffprobe", "-v", "error", "-select_streams", "v:0", "-show_entries",
         "stream=width,height", "-of", "csv=p=0", src], text=True).strip().split(","))
    buf = bytearray(w * h)
    for item in spec.split(";"):
        v = [float(t) for t in item.split(",") if t.strip()]
        if not v:
            continue
        x1, x2, y, length = v[:4]
        foot = (x2 - x1) / 2
        body = (v[4] / 2) if len(v) > 4 else foot
        cx = (x1 + x2) / 2
        dx, dy = cx - sx, y - sy
        n = math.hypot(dx, dy); dx, dy = dx / n, dy / n   # 影子方向：太陽下方 → 著地處 → 鏡頭
        px, py = -dy, dx                                   # 垂直方向（量寬度）
        simple = opts["--shape"] == "simple"
        def half_width(t):                                 # 腳細、身體寬、頭收窄
            if simple:                                     # 簡單長條：腳邊稍細，其餘等寬，尾端收一點
                return foot + (body - foot) * min(1, t / 0.15) if t < 0.7 else body * (1 - 0.4 * (t - 0.7) / 0.3)
            if t < 0.12: return foot
            if t < 0.35: return foot + (body - foot) * (t - 0.12) / 0.23
            if t < 0.8:  return body
            return body * (1 - 0.55 * (t - 0.8) / 0.2)
        # 只掃影子的外接框
        ex, ey = cx + dx * length, y + dy * length
        bx0 = int(max(0, min(cx, ex) - body - 2)); bx1 = int(min(w - 1, max(cx, ex) + body + 2))
        by0 = int(max(0, min(y, ey) - body - 2));  by1 = int(min(h - 1, max(y, ey) + body + 2))
        for yy in range(by0, by1 + 1):
            row = yy * w
            for xx in range(bx0, bx1 + 1):
                rx, ry = xx - cx, yy - y
                along = rx * dx + ry * dy
                if along < 0 or along > length:
                    continue
                t = along / length
                if abs(rx * px + ry * py) > half_width(t):
                    continue
                val = int(255 * (1 - (0.5 if simple else 0.65) * t))   # 腳邊最深，往遠處漸淡
                if val > buf[row + xx]:
                    buf[row + xx] = val
    with tempfile.TemporaryDirectory() as d:
        if opts["--flatten"]:
            src = flatten(src, opts["--flatten"], w, h, d)
        m = write_pgm(os.path.join(d, "m.pgm"), w, h, buf)
        k = float(opts["--alpha"])
        subprocess.run(["ffmpeg", "-loglevel", "error", "-y", "-i", src, "-i", m, "-filter_complex",
            f"[1]gblur=sigma={opts['--blur']},format=gbrp[m];[0]format=gbrp[i];"
            f"[i][m]blend=all_expr='A*(1-{k}*B/255)',format=yuvj444p",
            "-q:v", "2", out], check=True)

def write_pgm(path, w, h, data):
    with open(path, "wb") as f:
        f.write(b"P5 %d %d 255\n" % (w, h)); f.write(bytes(data))
    return path

def flatten(src, boxes, w, h, d):
    """框內把沙地提亮到附近「沒被遮的沙」的亮度：影子（大片的暗）消失、沙粒留著；只提亮不壓暗。"""
    mbuf = bytearray(w * h)
    items = [b.strip() for b in boxes.split(";") if b.strip()]
    for b in sorted(items, key=lambda t: t.startswith("-")):  # 先加框，再扣掉「-」開頭的保護框
        neg = b.startswith("-")
        x, y, bw, bh = [int(float(t)) for t in b.lstrip("-").split(",")]
        x0, x1 = max(0, x), min(w, x + bw)
        for yy in range(max(0, y), min(h, y + bh)):
            mbuf[yy * w + x0: yy * w + x1] = (b"\x00" if neg else b"\xff") * (x1 - x0)
    m = write_pgm(os.path.join(d, "flat.pgm"), w, h, mbuf)
    # 1) 小圖：模糊後的亮度 L、遮罩 M（200×200）
    N, G = 200, 20
    def raw(args, n):
        return subprocess.run(["ffmpeg", "-loglevel", "error"] + args + ["-f", "rawvideo", "-pix_fmt", "gray", "-"],
                              check=True, capture_output=True).stdout[:n]
    L = raw(["-i", src, "-vf", "format=gray,gblur=sigma=20,scale=%d:%d" % (N, N)], N * N)
    M = raw(["-i", m, "-vf", "scale=%d:%d" % (N, N)], N * N)
    # 2) 每格估「沒被遮的沙」亮度 U：附近遮罩內亮度的第 85 百分位（影子是暗的，不會被選到）
    c = N // G; U = bytearray(G * G); R = 3
    for gy in range(G):
        for gx in range(G):
            v = []
            for yy in range(max(0, (gy - R) * c), min(N, (gy + R + 1) * c)):
                row = yy * N
                for xx in range(max(0, (gx - R) * c), min(N, (gx + R + 1) * c)):
                    if M[row + xx] > 128:
                        v.append(L[row + xx])
            if not v:
                v = [L[(gy * c + c // 2) * N + gx * c + c // 2]]
            v.sort(); U[gy * G + gx] = v[int(len(v) * 0.85)]
    u = write_pgm(os.path.join(d, "u.pgm"), G, G, U)
    # 3) 遮罩內：原圖 × min(max(U／L, 1), 2.2)，只提亮、不壓暗
    out = os.path.join(d, "flat.png")
    subprocess.run(["ffmpeg", "-loglevel", "error", "-y", "-i", src, "-i", u, "-i", m, "-filter_complex",
        "[0]split=3[o][a][l];[a]format=gbrpf32le[af];"
        "[l]format=gray,gblur=sigma=20,format=gbrpf32le[lf];"
        "[1]scale=%d:%d:flags=bicubic,gblur=sigma=40,format=gbrpf32le[uf];"
        "[uf][lf]blend=all_expr='min(max(A/max(B\\,0.02)\\,1)\\,2.2)'[g];"
        "[af][g]blend=all_expr='A*B',format=rgb24[flat];"
        "[2]gblur=sigma=18,format=gray[mk];[flat][mk]alphamerge[fa];"
        "[o]format=rgb24[ob];[ob][fa]overlay=format=rgb" % (w, h),
        out], check=True)
    return out

main()
