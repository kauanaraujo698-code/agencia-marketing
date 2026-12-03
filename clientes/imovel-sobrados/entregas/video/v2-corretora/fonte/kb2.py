import sys, subprocess
from PIL import Image
src,out,dur,x0,y0,w0,x1,y1,w1 = sys.argv[1],sys.argv[2],*map(float,sys.argv[3:10])
im=Image.open(src).convert('RGB'); W,H=1080,1920; N=round(dur*30)
p=subprocess.Popen(['ffmpeg','-y','-loglevel','error','-f','rawvideo','-pix_fmt','rgb24','-s',f'{W}x{H}','-r','30','-i','-','-c:v','libx264','-crf','16','-pix_fmt','yuv420p',out],stdin=subprocess.PIPE)
e=lambda t:t*t*(3-2*t)
for i in range(N):
    t=e(i/max(N-1,1)); x=x0+(x1-x0)*t; y=y0+(y1-y0)*t; w=w0+(w1-w0)*t
    p.stdin.write(im.transform((W,H),Image.EXTENT,(x,y,x+w,y+w*16/9),Image.BICUBIC).tobytes())
p.stdin.close(); p.wait()
