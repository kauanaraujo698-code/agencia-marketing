set -e
CONTACT="${1:-(00) 00000-0000}"
node ov.js "$CONTACT"
E="-c:v libx264 -crf 17 -preset medium -pix_fmt yuv420p -r 30 -an"
FILL="scale=-2:1920:flags=lanczos,crop=1080:1920,fps=30,setsar=1"
OVF="format=rgba,fade=in:st=0.35:d=0.5:alpha=1"
seg(){ # $1 src  $2 start  $3 dur  $4 overlay  $5 out  $6 prefilter
 ffmpeg -loglevel error -y -ss $2 -t $3 -i $1 -loop 1 -t $3 -i $4 -filter_complex "[0:v]$6[v];[1:v]$OVF[o];[v][o]overlay=0:0:format=auto,format=yuv420p" $E $5; }
# 1 intro: fachada em faixa central sobre fundo desfocado
ffmpeg -loglevel error -y -t 4.2 -i ai_fachada.mp4 -loop 1 -t 4.2 -i ov_intro.png -filter_complex "[0:v]fps=30,split[a][b];[a]scale=-2:1920,crop=1080:1920,boxblur=30:3,eq=brightness=-0.22:saturation=0.8[bg];[b]scale=1080:-2:flags=lanczos,crop=1080:780:0:0[fg];[bg][fg]overlay=0:630[v];[1:v]format=rgba,fade=in:st=0.2:d=0.6:alpha=1[o];[v][o]overlay=0:0,setsar=1,format=yuv420p" $E p1.mp4
seg kb_frente.mp4 0 3.6 ov_s02.png p2.mp4 "fps=30,setsar=1"
seg kb_sala.mp4 0 4.2 ov_s03.png p3.mp4 "fps=30,setsar=1"
seg ai_cozinha.mp4 0.3 4.4 ov_s04.png p4.mp4 "$FILL"
seg ai_escada.mp4 0 2.6 ov_s05.png p5.mp4 "$FILL"
seg ai_quarto.mp4 0.3 4.4 ov_s06.png p6.mp4 "$FILL"
seg kb_banheiro.mp4 0.6 3.8 ov_s07.png p7.mp4 "fps=30,setsar=1"
ffmpeg -loglevel error -y -loop 1 -t 4 -i ov_end.png -vf "fps=30,format=yuv420p,fade=in:st=0:d=0.4" $E p8.mp4
# crossfades
X=0.45; inputs=""; fc=""; prev="0:v"; off=0
for i in 1 2 3 4 5 6 7 8; do inputs="$inputs -i p$i.mp4"; done
durs=(); for i in 1 2 3 4 5 6 7 8; do durs+=($(ffprobe -v error -show_entries format=duration -of csv=p=0 p$i.mp4)); done
acc=${durs[0]}
for i in 1 2 3 4 5 6 7; do off=$(python3 -c "print(round($acc-$X*$i,3))"); fc="$fc[$prev][$i:v]xfade=transition=fade:duration=$X:offset=$off[x$i];"; prev="x$i"; acc=$(python3 -c "print($acc+${durs[$i]})"); done
ffmpeg -loglevel error -y $inputs -filter_complex "${fc%;}" -map "[x7]" -c:v libx264 -crf 18 -preset slow -pix_fmt yuv420p -movflags +faststart tour.mp4
ffprobe -v error -show_entries format=duration -of csv=p=0 tour.mp4
