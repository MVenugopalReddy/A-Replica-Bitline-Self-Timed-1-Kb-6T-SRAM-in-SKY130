import re,sys,collections
def val(s):
    m=re.match(r'([\d.eE+-]+)([a-zA-Z]*)',s); v=float(m.group(1)); u=m.group(2).lower()
    return v*{'f':1e-15,'p':1e-12,'n':1e-9,'u':1e-6,'m':1e-3,'k':1e3,'':1}.get(u[:1],1)
f=sys.argv[1]; nets=sys.argv[2:]
C=collections.defaultdict(float); Rs=collections.defaultdict(float)
base=lambda n: re.split(r'[.]n\d+$|\.t\d+$',n)[0]
for l in open(f):
    p=l.split()
    if not p: continue
    if p[0][0]=='C': v=val(p[3]); C[base(p[1])]+=v; C[base(p[2])]+=v
    elif p[0][0]=='R':
        a,b=base(p[1]),base(p[2])
        if a==b: Rs[a]+=val(p[3])
for n in nets: print(f"{n:6s} C = {C[n]*1e15:7.2f} fF   R(sum of segments) = {Rs[n]:9.1f} ohm")
