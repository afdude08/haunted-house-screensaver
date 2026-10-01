"""Converts the two screenshots made by bake.ps1 (transparent PNGs, 3866x2260 window) into 3840x2160 WebP layers."""
import sys, os
from PIL import Image
src, out = sys.argv[1], sys.argv[2]
for n in ('house', 'fg'):
    im = Image.open(os.path.join(src, n + '.png')).convert('RGBA').crop((0, 0, 3840, 2160))
    im.save(os.path.join(out, n + '.webp'), 'WEBP', quality=96, alpha_quality=100, method=6)
    print(n, os.path.getsize(os.path.join(out, n + '.webp')))
