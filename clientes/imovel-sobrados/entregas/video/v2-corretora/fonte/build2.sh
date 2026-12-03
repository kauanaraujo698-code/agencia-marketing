set -e
CONTACT="${1:-(00) 00000-0000}"; V=../video
node ov2.js "$CONTACT"
E="-c:v libx264 -crf 17 -preset medium -pix_fmt yuv420p -r 30 -an"
FILL="scale=-2:1920:flags=lanczos,crop=1080:1920,fps=30,setsar=1"
# seg: src start dur overlay out prefilter
seg(){ ffmpeg -loglevel error -y -ss $2 -t $3 -i $1 -loop 1 -t $3 -i $4 -filter_complex "[0:v]$6,trim=duration=$3,setpts=PTS-STARTPTS[v];[1:v]format=rgba,fade=in:st=0.15:d=0.4:alpha=1[o];[v][o]overlay=0:0,format=yuv420p" $E $5; }
dip(){ ffmpeg -loglevel error -y -i $1 -vf "fade=in:st=0:d=0.25,fade=out:st=$(python3 -c "print($2-0.25)"):d=0.25" $E $1.tmp.mp4 && mv $1.tmp.mp4 $1; }
A=8.9; B=3.0; C=21.2; D=6.4; Ed=3.6
seg kb_c_intro.mp4 0 $A o_c_intro.png sA.mp4 "fps=30,setsar=1"; dip sA.mp4 $A
ffmpeg -loglevel error -y -t $B -i $V/ai_fachada.mp4 -loop 1 -t $B -i o_fach.png -filter_complex "[0:v]fps=30,split[a][b];[a]scale=-2:1920,crop=1080:1920,boxblur=30:3,eq=brightness=-0.22:saturation=0.8[bg];[b]scale=1080:-2:flags=lanczos,crop=1080:780:0:0[fg];[bg][fg]overlay=0:630[v];[1:v]format=rgba[o];[v][o]overlay=0:0,setsar=1,format=yuv420p,fade=in:st=0:d=0.25,fade=out:st=2.75:d=0.25" $E sB.mp4
# tour: cortes alinhados às frases da narração
seg $V/kb_frente.mp4 0 4.0 o_r02.png t1.mp4 "fps=30,setsar=1"
seg $V/kb_sala.mp4 0.3 4.28 o_r03.png t2.mp4 "fps=30,setsar=1"
seg $V/ai_cozinha.mp4 0.2 3.68 o_r04.png t3.mp4 "$FILL"
seg $V/ai_escada.mp4 0 3.12 o_r05.png t4.mp4 "trim=0:2.6,setpts=1.2*(PTS-STARTPTS),$FILL"
seg $V/ai_quarto.mp4 1.5 2.72 o_r06.png t5.mp4 "$FILL"
seg $V/kb_banheiro.mp4 0.6 3.4 o_r07.png t6.mp4 "fps=30,setsar=1"
printf "file '%s'\n" t1.mp4 t2.mp4 t3.mp4 t4.mp4 t5.mp4 t6.mp4 > tl.txt
ffmpeg -loglevel error -y -f concat -safe 0 -i tl.txt $E sC.mp4; dip sC.mp4 $C
seg kb_c_outro.mp4 0 $D o_c_outro.png sD.mp4 "fps=30,setsar=1"; dip sD.mp4 $D
ffmpeg -loglevel error -y -loop 1 -t $Ed -i o_end.png -vf "fps=30,format=yuv420p,fade=in:st=0:d=0.3" $E sE.mp4
printf "file '%s'\n" sA.mp4 sB.mp4 sC.mp4 sD.mp4 sE.mp4 > all.txt
ffmpeg -loglevel error -y -f concat -safe 0 -i all.txt $E vid.mp4
TC=$(python3 -c "print($A+$B)"); TD=$(python3 -c "print($A+$B+$C+0.15)"); TOT=$(python3 -c "print($A+$B+$C+$D+$Ed)")
python3 -I captions.py 0.15 $TC $TD
# áudio: vozes + trilha com ducking
ffmpeg -loglevel error -y -i intro.mp3 -i vo.mp3 -i outro.mp3 -i musica.mp3 -filter_complex "\
[0:a]adelay=150|150[a0];[1:a]adelay=$(python3 -c "print(int($TC*1000))")|$(python3 -c "print(int($TC*1000))")[a1];[2:a]adelay=$(python3 -c "print(int($TD*1000))")|$(python3 -c "print(int($TD*1000))")[a2];\
[a0][a1][a2]amix=inputs=3:normalize=0,apad,atrim=0:$TOT,aformat=channel_layouts=stereo,asplit[voz][sc];\
[3:a]atrim=0:$TOT,volume=0.55,afade=in:d=0.6,afade=out:st=$(python3 -c "print($TOT-2.5)"):d=2.5,aformat=channel_layouts=stereo[m];\
[m][sc]sidechaincompress=threshold=0.02:ratio=8:attack=60:release=500[md];\
[voz][md]amix=inputs=2:normalize=0,loudnorm=I=-14:TP=-1.5:LRA=9[out]" -map "[out]" -c:a aac -b:a 192k -ar 48000 mix.m4a
ffmpeg -loglevel error -y -i vid.mp4 -i mix.m4a -vf "ass=captions.ass:fontsdir=/usr/share/fonts/opentype/inter" -c:v libx264 -crf 18 -preset slow -pix_fmt yuv420p -c:a copy -shortest -movflags +faststart tour-corretora.mp4
ffprobe -v error -show_entries format=duration -of csv=p=0 tour-corretora.mp4
