"""PKWARE DCL 'explode' (blast) decompressor - a direct port of zlib/contrib/blast/blast.c."""

MAXBITS = 13
MAXWIN = 4096

class _Huff:
    def __init__(self, rep):
        # rep: bytes, each = (length<<4)|count-1 ... as in blast.c construct()
        length = []
        for b in rep:
            left = (b >> 4) + 1
            length += [b & 15] * left
        n = len(length)
        self.count = [0] * (MAXBITS + 1)
        for s in length: self.count[s] += 1
        offs = [0] * (MAXBITS + 1)
        for l in range(1, MAXBITS): offs[l + 1] = offs[l] + self.count[l]
        self.symbol = [0] * n
        for sym in range(n):
            if length[sym] != 0:
                self.symbol[offs[length[sym]]] = sym
                offs[length[sym]] += 1

LITLEN = bytes([11, 124, 8, 7, 28, 7, 188, 13, 76, 4, 10, 8, 12, 10, 12, 10, 8, 23, 8, 9, 7, 6, 7, 8, 7, 6, 55, 8, 23, 24, 12, 11, 7, 9, 11, 12, 6, 7, 22, 5, 7, 24, 6, 11, 9, 6, 7, 22, 7, 11, 38, 7, 9, 8, 25, 11, 8, 11, 9, 12, 8, 12, 5, 38, 5, 38, 5, 11, 7, 5, 6, 21, 6, 10, 53, 8, 7, 24, 10, 27, 44, 253, 253, 253, 252, 252, 252, 13, 12, 45, 12, 45, 12, 61, 12, 45, 44, 173])
LENLEN = bytes([2, 35, 36, 53, 38, 23])
DISTLEN = bytes([2, 20, 53, 230, 247, 151, 248])
BASE = [3, 2, 4, 5, 6, 7, 8, 9, 10, 12, 16, 24, 40, 72, 136, 264]
EXTRA = [0, 0, 0, 0, 0, 0, 0, 0, 1, 2, 3, 4, 5, 6, 7, 8]

_lit, _len, _dist = _Huff(LITLEN), _Huff(LENLEN), _Huff(DISTLEN)


class BlastError(Exception):
    pass


def blast(data: bytes) -> bytes:
    pos = 0
    bitbuf = 0
    bitcnt = 0

    def bits(need):
        nonlocal pos, bitbuf, bitcnt
        val = bitbuf
        while bitcnt < need:
            if pos >= len(data): raise BlastError("out of input")
            val |= data[pos] << bitcnt
            pos += 1
            bitcnt += 8
        bitbuf = val >> need
        bitcnt -= need
        return val & ((1 << need) - 1)

    def decode(h):
        nonlocal pos, bitbuf, bitcnt
        code = first = index = 0
        bb, bc = bitbuf, bitcnt
        left = bc
        length = 1
        while True:
            if left == 0:
                if pos >= len(data): raise BlastError("out of input")
                bb = data[pos]; pos += 1
                left = 8
            # blast inverts bits: code |= bitbuf & 1 ^ 1
            code |= (bb & 1) ^ 1
            bb >>= 1; left -= 1
            count = h.count[length]
            if code < first + count:
                bitbuf = bb; bitcnt = left
                return h.symbol[index + (code - first)]
            index += count
            first += count
            first <<= 1
            code <<= 1
            length += 1
            if length > MAXBITS: raise BlastError("bad code")

    lit = bits(8)
    if lit > 1: raise BlastError("bad literal flag")
    dict_ = bits(8)
    if dict_ < 4 or dict_ > 6: raise BlastError("bad dict")
    out = bytearray()
    while True:
        if bits(1):
            sym = decode(_len)
            length = BASE[sym] + bits(EXTRA[sym])
            if length == 519: break
            sym = 2 if length == 2 else dict_
            dist = decode(_dist) << sym
            dist += bits(sym)
            dist += 1
            if dist > len(out): raise BlastError("distance too far")
            for _ in range(length):
                out.append(out[-dist])
        else:
            if lit:
                sym = decode(_lit)
            else:
                sym = bits(8)
            out.append(sym)
    return bytes(out)
