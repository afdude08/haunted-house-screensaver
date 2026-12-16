"""Turns the original 8-bit magenta-keyed bitmaps into clean high-resolution RGBA PNGs.

Pipeline per bitmap:
  1. read BMP -> RGB, build the colour-key mask (255,0,255)
  2. bleed nearby real colours into the keyed area (so scaling never pulls in pink)
  3. gentle de-dither at source resolution (bilateral filter keeps edges)
  4. upscale by F with Lanczos, then unsharp-mask to restore crispness
  5. rebuild a smooth alpha channel from the mask (upscaled, softened at the edge)
"""
import sys, os, cv2, numpy as np
from PIL import Image

F = int(os.environ.get('UPSCALE', '6'))


def load(path):
    im = Image.open(path).convert('RGB')
    a = np.array(im)
    mask = (a[..., 0] == 255) & (a[..., 1] == 0) & (a[..., 2] == 255)
    return a, mask


def bleed(a, mask, iters=8):
    """Fill masked pixels with the average of nearby unmasked neighbours (repeated dilation)."""
    a = a.astype(np.float32).copy(); known = ~mask
    kern = np.ones((3, 3), np.float32)
    for _ in range(iters):
        if known.all(): break
        w = cv2.filter2D(known.astype(np.float32), -1, kern, borderType=cv2.BORDER_REPLICATE)
        s = np.stack([cv2.filter2D(a[..., c] * known, -1, kern, borderType=cv2.BORDER_REPLICATE) for c in range(3)], -1)
        newly = (~known) & (w > 0)
        a[newly] = s[newly] / w[newly][:, None]
        known = known | newly
    if not known.all():
        a[~known] = a[known].mean(axis=0) if known.any() else 0
    return a.astype(np.uint8)


def process(path, out, f=F, denoise=True, sharpen=True):
    a, mask = load(path)
    clean = bleed(a, mask)
    if denoise:
        # smooth palette dithering but keep real edges
        clean = cv2.bilateralFilter(clean, d=5, sigmaColor=28, sigmaSpace=2.0)
    h, w = clean.shape[:2]
    up = cv2.resize(clean, (w * f, h * f), interpolation=cv2.INTER_LANCZOS4)
    if sharpen:
        blur = cv2.GaussianBlur(up, (0, 0), f * 0.55)
        up = cv2.addWeighted(up, 1.55, blur, -0.55, 0)
    alpha = (~mask).astype(np.float32)
    if mask.any():
        al = cv2.resize(alpha, (w * f, h * f), interpolation=cv2.INTER_CUBIC)
        al = cv2.GaussianBlur(al, (0, 0), f * 0.35)
        al = np.clip((al - 0.5) * 2.2 + 0.5, 0, 1)   # re-sharpen the soft edge
    else:
        al = np.ones((h * f, w * f), np.float32)
    rgba = np.dstack([np.clip(up, 0, 255).astype(np.uint8), (al * 255).astype(np.uint8)])
    Image.fromarray(rgba, 'RGBA').save(out, optimize=True)
    return (w, h)


if __name__ == '__main__':
    src, dst = sys.argv[1], sys.argv[2]
    os.makedirs(dst, exist_ok=True)
    ids = [int(x) for x in sys.argv[3:]] or sorted(int(f[:-4]) for f in os.listdir(src) if f.endswith('.bmp'))
    for i in ids:
        if i == 1113: continue          # thumbnail of the whole scene (Screen Saver Settings preview), not used
        size = process(os.path.join(src, f'{i}.bmp'), os.path.join(dst, f'{i}.png'))
        print(i, size, '->', size[0] * F, 'x', size[1] * F)
