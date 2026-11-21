import re, sys
def load(p):
    L=open(p).read().split('\n'); i=[k for k,l in enumerate(L) if 'DoDraw loop' in l][0]; return L[:i], L[i+1:]
def norm(lines):
    out=[]
    for l in lines:
        if not l.strip(): continue
        m=re.match(r'\s*(\d+) STATICRECT id=(\d+) \((-?\d+),(-?\d+),',l)
        if m: out.append(f"STATIC id={m.group(2)} at ({m.group(3)},{m.group(4)})"); continue
        m=re.match(r'\s*(\d+) STATIC id=(\d+) at \((-?\d+),(-?\d+)\)',l)
        if m: out.append(f"STATIC id={m.group(2)} at ({m.group(3)},{m.group(4)})"); continue
        if 'BEGIN' in l or 'Initialize' in l: continue
        out.append(re.sub(r'^\s*(\d+) ',lambda mm:mm.group(1).rjust(8)+' ',l))
    return out
ri,rr=load(sys.argv[1]); ji,jr=load(sys.argv[2])
a,b=norm(ri),norm(ji); ok1=(a==b)
ra,rb=norm(rr),norm(jr); ok2=(ra==rb)
print(sys.argv[1],'init',ok1,len(a),'run',ok2,len(ra),len(rb))
if not ok1:
    for k,(x,y) in enumerate(zip(a,b)):
        if x!=y: print(' init diff',k,x,'|',y); break
if not ok2:
    for k,(x,y) in enumerate(zip(ra,rb)):
        if x!=y: print(' run diff',k,x,'|',y); break
