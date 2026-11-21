"""Builds the web assets for the 'Classic Mystery (remastered)' scene into the screensaver's wwwroot/classic folder:
   img/<id>.png   remastered RGBA versions of every sprite bitmap (UPSCALE x the original resolution)
   snd/<n>.wav    the four sounds decoded to plain 16-bit PCM
   data.json      scene tables (sprites, sequences, actors, script records) + original bitmap sizes
"""
import os, struct, json, shutil, sys, wave
import upscale

OUT = sys.argv[1]
SRC_WAV = r'C:/Users/Admin/Desktop/New folder'
os.makedirs(os.path.join(OUT, 'img'), exist_ok=True)
os.makedirs(os.path.join(OUT, 'snd'), exist_ok=True)

# ---- images
sizes = {}
for f in sorted(os.listdir('bmp')):
    if not f.endswith('.bmp'): continue
    i = int(f[:-4])
    if i == 1113: continue
    sizes[i] = upscale.process(os.path.join('bmp', f), os.path.join(OUT, 'img', f'{i}.png'))
print('images:', len(sizes))

# ---- sounds
ADAPT = [230, 230, 230, 230, 307, 409, 512, 614, 768, 614, 512, 409, 307, 230, 230, 230]

def read_wav(path):
    d = open(path, 'rb').read(); pos = 12; info = {}
    while pos + 8 <= len(d):
        cid = d[pos:pos + 4]; sz = struct.unpack('<I', d[pos + 4:pos + 8])[0]
        body = d[pos + 8:pos + 8 + sz]
        if cid == b'fmt ':
            tag, ch, sr, br, ba, bits = struct.unpack('<HHIIHH', body[:16]); info.update(tag=tag, ch=ch, sr=sr, ba=ba, bits=bits)
            if tag == 2:
                spb, ncoef = struct.unpack('<HH', body[18:22]); info['spb'] = spb
                c = struct.unpack('<%dh' % (ncoef * 2), body[22:22 + ncoef * 4]); info['coefs'] = list(zip(c[0::2], c[1::2]))
        elif cid == b'fact': info['samples'] = struct.unpack('<I', body[:4])[0]
        elif cid == b'data': info['data'] = body
        pos += 8 + sz + (sz & 1)
    return info

def decode_msadpcm(info):
    data, ba, coefs = info['data'], info['ba'], info['coefs']; out = []
    for off in range(0, len(data), ba):
        blk = data[off:off + ba]
        if len(blk) < 7: break
        pred = blk[0]; delta, s1, s2 = struct.unpack('<hhh', blk[1:7]); c1, c2 = coefs[pred]
        out += [s2, s1]
        for byte in blk[7:]:
            for nib in (byte >> 4, byte & 15):
                sn = nib - 16 if nib >= 8 else nib
                p = ((s1 * c1 + s2 * c2) >> 8) + sn * delta
                p = max(-32768, min(32767, p)); out.append(p); s2, s1 = s1, p
                delta = max(16, (ADAPT[nib] * delta) >> 8)
    return out[:info.get('samples', len(out))]

for n in range(1, 5):
    info = read_wav(os.path.join(SRC_WAV, f'WAVE{n}.wav'))
    if info['tag'] == 1:
        raw = info['data']
        pcm = [(b - 128) << 8 for b in raw] if info['bits'] == 8 else list(struct.unpack('<%dh' % (len(raw) // 2), raw))
    else:
        pcm = decode_msadpcm(info)
    with wave.open(os.path.join(OUT, 'snd', f'{n}.wav'), 'wb') as w:
        w.setnchannels(1); w.setsampwidth(2); w.setframerate(info['sr']); w.writeframes(struct.pack('<%dh' % len(pcm), *pcm))
    print('sound', n, len(pcm) / info['sr'], 's')

# ---- data
d = json.load(open('mystery_data.json'))
d['bmpSize'] = {str(k): list(v) for k, v in sizes.items()}
d['upscale'] = upscale.F
d.pop('r260', None)
json.dump(d, open(os.path.join(OUT, 'data.json'), 'w'), separators=(',', ':'))
print('data.json', os.path.getsize(os.path.join(OUT, 'data.json')), 'bytes')
tot = sum(os.path.getsize(os.path.join(OUT, 'img', f)) for f in os.listdir(os.path.join(OUT, 'img')))
print('images total MB', tot / 1e6)
