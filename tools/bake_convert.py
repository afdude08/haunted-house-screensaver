"""Converts the screenshots made by bake.ps1 (transparent PNGs from a 3866x2260 window) into the WebP layers the screensaver loads."""
import sys, os
from PIL import Image
src, out = sys.argv[1], sys.argv[2]
for name, box in (('house', (0, 0, 3840, 2160)), ('fg', (0, 0, 3840, 2160)), ('moon', (0, 0, 1400, 1400)), ('clouds', (0, 0, 900, 2400))):
    im = Image.open(os.path.join(src, name + '.png')).convert('RGBA').crop(box)
    im.save(os.path.join(out, name + '.webp'), 'WEBP', quality=96, alpha_quality=100, method=6)
    print(name, os.path.getsize(os.path.join(out, name + '.webp')))
