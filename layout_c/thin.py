# Compact "thin" 6T cell for SKY130: vertical diffusion strips, horizontal polys,
# right half rotated 180 deg, rows mirrored vertically (shared boundary contacts),
# BL/BLB/VDD/GND on metal2 (vertical), WL on poly + metal1 strap.
import sys, os
VAR=os.environ.get('VARIANT','c')   # c = normal cell, r = replica (stores 0, WL to left rail), d = dummy (WL to right rail)
R=[]
def r(l,x0,y0,x1,y1): R.append((l,round(x0,3),round(y0,3),round(x1,3),round(y1,3)))
H=0.94                      # cell height (boundary contacts centred on y=0 and y=H)
M=0.49                      # left margin (room for WL pad)
yc0=(-0.085,0.085); yp1=(0.14,0.29); ycm=(0.345,0.515); yp2=(0.615,0.765); ycH=(H-0.085,H+0.085)
# ---------------- left half (not rotated): bottom GND, poly1 = gate QB (N1,P1), mid = Q, poly2 = WL_L (N3), top BL
xN=M; nL=(xN,xN+1.0); n3=(xN,xN+0.5)              # N1 width 1.0, N3 width 0.5 (outer side)
r('ndiff',nL[0],-0.15,nL[1],0.54); r('ndiff',n3[0],0.335,n3[1],H+0.15)
xP1=nL[1]+0.52; p1=(xP1,xP1+0.42)
r('pdiff',p1[0],-0.15,p1[1],0.575)
r('poly',nL[0]-0.13,yp1[0],p1[1]+0.13,yp1[1])      # gate QB (N1+P1)
r('poly',n3[0]-0.13,yp2[0],n3[1]+0.13,yp2[1])      # WL left (N3)
cGL=(nL[1]-0.27,nL[1]-0.10)                         # GND contact x (inner part of N1)
cQ=(n3[0]+0.165,n3[0]+0.335)                        # Q / BL contact x (on N3 part)
cP1=(p1[0]+0.125,p1[0]+0.295)
for x in (cGL,): r('ndiffc',x[0],yc0[0],x[1],yc0[1])
r('ndiffc',cQ[0],ycm[0],cQ[1],ycm[1]); r('ndiffc',cQ[0],ycH[0],cQ[1],ycH[1])
r('pdiffc',cP1[0],yc0[0],cP1[1],yc0[1]); r('pdiffc',cP1[0],ycm[0],cP1[1],ycm[1])
# ---------------- middle: cross-coupling
xa=p1[1]+0.24                                       # Q polycont x (on right gate poly2)
xb=xa+0.50                                          # QB polycont x (on left gate poly1)
xP2=xb+0.33+0.08; p2=(xP2,xP2+0.42)
r('pdiff',p2[0],0.285,p2[1],H+0.15)
xN2=p2[1]+0.52; nR=(xN2,xN2+1.0); n4=(xN2+0.5,xN2+1.0)
r('ndiff',nR[0],0.365,nR[1],H+0.15); r('ndiff',n4[0],-0.15,n4[1],0.575)
r('poly',p2[0]-0.13,yp2[0],nR[1]+0.13,yp2[1])      # gate Q (P2+N2)
r('poly',n4[0]-0.13,yp1[0],n4[1]+0.13,yp1[1])      # WL right (N4)
cGR=(nR[0]+0.10,nR[0]+0.27); cQB=(n4[1]-0.335,n4[1]-0.165); cP2=(p2[0]+0.125,p2[0]+0.295)
r('ndiffc',cGR[0],ycH[0],cGR[1],ycH[1]); r('ndiffc',cQB[0],ycm[0],cQB[1],ycm[1]); r('ndiffc',cQB[0],yc0[0],cQB[1],yc0[1])
r('pdiffc',cP2[0],ycH[0],cP2[1],ycH[1]); r('pdiffc',cP2[0],ycm[0],cP2[1],ycm[1])
# Q: li from Q contact -> P1 drain -> up to polycont on gate-Q poly extension
r('poly',xa-0.08,0.555,xa+0.25,0.825); r('poly',xa,yp2[0],p2[0]+0.01,yp2[1])
r('polycont',xa,0.605,xa+0.17,0.775)
r('locali',cQ[0]-0.08,ycm[0],xa,ycm[1]); r('locali',xa-0.08,ycm[0],xa+0.25,0.775)
# QB: li from QB contact -> P2 drain -> down to polycont on gate-QB poly extension
r('poly',p1[1],yp1[0],xb+0.25,yp1[1]); r('poly',xb-0.08,0.105,xb+0.25,0.375)
r('polycont',xb,0.155,xb+0.17,0.325)
r('locali',xb+0.17,ycm[0],cQB[1]+0.08,ycm[1]); r('locali',xb-0.08,0.155,xb+0.25,ycm[1])
# ---------------- boundary contacts -> li -> mcon -> met1 -> via1 -> met2 columns
def stack(cx, yc, col_x):
    x0,x1=cx; r('locali',x0-0.08,yc-0.085,x1+0.08,yc+0.085)
    r('mcon',x0,yc-0.085,x1,yc+0.085)
    r('metal1',min(x0,col_x[0])-0.06,yc-0.13,max(x1,col_x[1])+0.06,yc+0.13)
    vx=(col_x[0]+col_x[1])/2; r('via1',vx-0.13,yc-0.13,vx+0.13,yc+0.13)
W_M2=0.30
colBL=(cQ[0]-0.065,cQ[0]-0.065+W_M2); colGL=(cGL[0]-0.065,cGL[0]-0.065+W_M2)
colVL=(cP1[0]-0.065,cP1[0]-0.065+W_M2); colVR=(cP2[0]-0.065,cP2[0]-0.065+W_M2)
colGR=(cGR[0]-0.065,cGR[0]-0.065+W_M2); colBLB=(cQB[0]-0.065,cQB[0]-0.065+W_M2)
stack(cGL,0,colGL); stack(cP1,0,colVL); stack(cQB,0,colBLB)
stack(cQ,H,colBL); stack(cP2,H,colVR); stack(cGR,H,colGR)
for c in (colBL,colGL,colVL,colVR,colGR,colBLB): r('metal2',c[0],-0.19,c[1],H+0.19)
# ---------------- WL strap: polyconts at both WL ends + metal1 band
WC=nR[1]+M                                           # cell width
r('poly',0.02,0.555,0.35,0.825);  r('poly',0.02,yp2[0],n3[0],yp2[1])       # WL_L pad (left edge)
r('polycont',0.10,0.605,0.27,0.775); r('locali',0.02,0.605,0.35,0.775); r('mcon',0.10,0.605,0.27,0.775)
r('poly',WC-0.35,0.105,WC-0.02,0.375); r('poly',n4[1],yp1[0],WC-0.02,yp1[1])            # WL_R pad (right edge)
r('polycont',WC-0.27,0.155,WC-0.10,0.325); r('locali',WC-0.35,0.155,WC-0.02,0.325); r('mcon',WC-0.27,0.155,WC-0.10,0.325)
if VAR=='c':
    r('metal1',0.0,0.40,WC,0.56); r('metal1',0.0,0.40,0.30,0.835); r('metal1',WC-0.30,0.095,WC,0.56)
elif VAR=='r':   # WL band reaches the left (RWL) rail only; QB strapped to VDD so the cell always stores 0
    r('metal1',-0.10,0.40,WC-0.07,0.56); r('metal1',-0.10,0.40,0.30,0.835); r('metal1',WC-0.30,0.095,WC-0.07,0.56)
    r('locali',cP2[0],ycm[0],cP2[1],H+0.085)
else:            # dummy: WL band reaches the right (GND) rail only -> access transistors always off
    r('metal1',0.07,0.40,WC+0.10,0.56); r('metal1',0.07,0.40,0.30,0.835); r('metal1',WC-0.30,0.095,WC+0.10,0.56)
r('poly',0.0,0.105,0.15,0.825); r('poly',WC-0.15,0.105,WC,0.825)   # WL poly bridges at both cell edges (join neighbours)
# n-well stripe over the PMOS region (full height, continuous between rows)
r('nwell',p1[0]-0.18,-0.33,p2[1]+0.18,H+0.33)
import json
if VAR=='c': json.dump(dict(WC=WC,H=H,cols=dict(BL=colBL,GL=colGL,VL=colVL,VR=colVR,GR=colGR,BLB=colBLB),nw=(p1[0]-0.18,p2[1]+0.18)),open("cellgeo.json","w"))
print(f"cell {WC:.3f} x {H} um = {WC*H:.2f} um2", file=sys.stderr)
ports=[('BL','metal2',colBL),('GND','metal2',colGL),('VDD','metal2',colVL),('VDD','metal2',colVR),('GND','metal2',colGR),('BLB','metal2',colBLB)]
CN='sram6t_'+VAR
L=[f'load {CN} -force','snap internal']
for l,x0,y0,x1,y1 in R: L+= [f'box {x0}um {y0}um {x1}um {y1}um', f'paint {l}']
n=1
for name,l,c in ports:
    L+= [f'box {c[0]}um 0.40um {c[1]}um 0.50um', f'label {name} c {l}', f'port make {n}']; n+=1
L+= ['box 0.10um 0.64um 0.27um 0.74um','label WL c metal1',f'port make {n}']
L+= [f'box {xa}um 0.40um {xa+0.1}um 0.50um','label Q c locali', f'box {xb}um 0.2um {xb+0.1}um 0.3um','label QB c locali']
L+= [f'property FIXED_BBOX "0 0 {round(WC*200)} {round(H*200)}"','select top cell','drc check','drc catchup',
     'puts "DRC_COUNT [drc list count total]"','puts [drc listall why]',f'save {CN}','extract all','ext2spice lvs','ext2spice','quit -noprompt']
open(f'build_{VAR}.tcl','w').write('\n'.join(L)+'\n')
