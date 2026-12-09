# Offline Python model of ripcord.genexpr: renders the demo WAVs and checks for clicks.
# Usage: python3 tools/simulate.py demo
import math, wave, struct, sys
SR=44100; BPM=120; N=1048576
beat=int(SR*60/BPM); total=beat*20
src=[]
for n in range(total):
    t=n/SR; tb=(n%beat)/SR
    k=math.sin(2*math.pi*(50+120*math.exp(-tb*30))*tb)*math.exp(-tb*8)*0.6
    th=(n%(beat//2))/SR
    hat=(((n*1103515245+12345)>>16)%2000/1000-1)*math.exp(-th*60)*0.1
    note=[55,55,65.4,49][(n//(beat*4))%4]
    src.append(k+hat+math.sin(2*math.pi*note*t)*0.22+math.sin(2*math.pi*note*2*t)*0.07)
def cubic(buf,x):
    i=int(math.floor(x)); f=x-i
    y0,y1,y2,y3=(buf[(i+k)%N] for k in (-1,0,1,2))
    c0=y1; c1=0.5*(y2-y0); c2=y0-2.5*y1+2*y2-0.5*y3; c3=0.5*(y3-y0)+1.5*(y1-y2)
    return ((c3*f+c2)*f+c1)*f+c0
def run(sched, rate, uprate, spin, curve, wet=1, drive=0):
    tape=[0.0]*N; out=[]; spd=[]
    wpos=0; rpos=0.0; mode=0; prog=1; up=1; s0=0; was=False; hold=1.0; xf=0.0
    lp=0; dcx=dcy=0; mixS=wet; drvS=drive; maxLen=N*0.5-4096
    for n,x in enumerate(src):
        tape[wpos]=x; on=sched(n)
        k=4**curve
        if on and not was:
            lag=(wpos-rpos)%N
            if xf>0 and lag<N*0.4: prog=1-min(max(hold,0),1)**(1/k)
            else: rpos=float(wpos); prog=0
            xf=1; mode=1
        if (not on) and was:
            if spin:
                mode=2; up=0; s0=hold
                if s0<0.06: rpos=float(wpos); s0=0
                xf=1
            else: mode=0
        was=on
        spb=60/BPM*SR
        stopLen=min(max(8/2**rate*spb,64),maxLen); upLen=min(max(8/2**uprate*spb,64),maxLen)
        k=4**curve; speed=hold
        if mode==1:
            prog=min(prog+1/stopLen,1); speed=(1-prog)**k
        elif mode==2:
            up=min(up+1/upLen,1); speed=s0+(1-s0)*(1-(1-up)**k)
            if up>=1: mode=0; speed=1
        hold=speed
        t=cubic(tape,rpos); rpos=(rpos+speed)%N
        eg=min(max(speed/0.06,0),1); eg=eg*eg*(3-2*eg); t*=eg
        xf=max(xf-1/(0.015*SR),0) if mode==0 else 1
        sig=x+(t-x)*xf
        ts=1+(speed-1)*xf; cut=(250+19750*math.sqrt(ts))*(1-0.45*drvS)
        a=1-math.exp(-2*math.pi*min(cut,SR*0.45)/SR); lp+=(sig-lp)*a
        g=10**(drvS*24/20); bias=0.15*drvS
        sat=(math.tanh(lp*g+bias)-math.tanh(bias))*10**(-drvS*15/20)
        amt=min(drvS*4,1); w=lp+(sat-lp)*amt
        y=w-dcx+0.9995*dcy; dcx=w; dcy=y
        wpos=(wpos+1)%N
        out.append(x+(y-x)*mixS); spd.append(speed)
    return out,spd
def save(name,s):
    with wave.open(name,'wb') as w:
        w.setnchannels(1); w.setsampwidth(2); w.setframerate(SR)
        w.writeframes(b''.join(struct.pack('<h',int(max(-1,min(1,v))*32000)) for v in s))
def clicks(o, pts, win=4000):
    # worst output jump near each transition, relative to source's worst jump overall
    ref=max(abs(src[i]-src[i-1]) for i in range(1,len(src)))
    return round(max(abs(o[i]-o[i-1]) for p in pts for i in range(max(1,p-50),min(len(o),p+win)))/ref,2)
B=beat
# A: 1-bar stop, hold 1 beat after stop, spin up over 1/2; then 1/4 stop released halfway; then re-pull during spin-up
def schedA(n): return (4*B<=n<9*B) or (13*B<=n<int(13.25*B)) or (16*B<=n<17*B) or (int(17.3*B)<=n<18*B)
outdir=sys.argv[1]
for tag,curve in (('curve_mid',0),('curve_down',-1),('curve_up',1)):
    o,s=run(schedA,1,2,True,curve)
    nan=sum(v!=v for v in o)
    # speed checks: at 1/4 and 1/2 of the 1-bar stop
    q=[round(s[4*B+int(f*4*B)],3) for f in (0.25,0.5,0.75)]
    print(f'{tag:11s} nan={nan} peak={max(map(abs,o)):.2f} stop-speed@25/50/75%={q} '
          f'spinup-speed@50%={s[9*B+B]:.3f} worst-jump/src={clicks(o,[4*B,9*B,11*B,13*B,int(13.25*B),16*B,17*B,int(17.3*B),18*B])}')
    save(f'{outdir}/RipCord_spinup_{tag}.wav',o)
o,s=run(schedA,1,2,False,0); print('no-spin     worst-jump/src=',clicks(o,[4*B,9*B,13*B,int(13.25*B),16*B,17*B,int(17.3*B),18*B]))
save(f'{outdir}/RipCord_dry.wav',src)
