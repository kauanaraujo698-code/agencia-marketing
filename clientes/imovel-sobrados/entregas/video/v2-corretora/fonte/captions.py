# gera legendas ASS com destaque palavra a palavra a partir dos timestamps do ElevenLabs
intro=[("Oi!",.88,1.4),("Vem",1.6,1.76),("comigo",1.84,2.08),("|",0,0),("conhecer",2.16,2.56),("esse",2.68,2.8),("sobrado",2.853,3.28),("novinho.",3.36,4.267),("|",0,0),("São",4.293,4.56),("dois",4.64,4.8),("pavimentos,",4.88,5.56),("|",0,0),("com",5.6,5.76),("porcelanato",5.84,6.48),("em",6.6,6.72),("toda",6.76,6.96),("a",7.12,7.173),("casa.",7.227,7.8),("|",0,0),("Bora",7.84,8.0),("lá?",8.08,8.48)]
vo=[("Na",.222,.24),("frente,",.28,.88),("varanda",1.04,1.36),("coberta",1.44,2.08),("|",0,0),("e",2.16,2.24),("piso",2.32,2.56),("intertravado.",2.64,3.76),("|",0,0),("A",4.053,4.08),("sala",4.16,4.4),("recebe",4.48,4.88),("bastante",5.08,5.52),("luz",5.6,5.76),("natural,",6.0,6.4),("|",0,0),("e",6.48,6.56),("tem",6.6,6.64),("lavabo",6.8,7.12),("aqui",7.2,7.28),("no",7.36,7.44),("térreo.",7.48,8.24),("|",0,0),("A",8.3,8.32),("cozinha",8.4,8.8),("já",8.88,9.04),("tem",9.12,9.2),("área",9.24,9.44),("de",9.52,9.6),("serviço",9.76,10.24),("|",0,0),("e",10.32,10.4),("saída",10.52,10.88),("para",10.92,10.96),("o",11.0,11.04),("quintal.",11.12,11.92),("|",0,0),("Subindo",12.0,12.32),("a",12.347,12.373),("escada,",12.4,12.96),("|",0,0),("fica",13.04,13.2),("a",13.24,13.28),("parte",13.4,13.68),("íntima",13.76,14.16),("da",14.24,14.32),("casa.",14.4,15.04),("|",0,0),("O",15.12,15.2),("quarto",15.24,15.52),("é",15.6,15.68),("claro,",15.88,16.24),("|",0,0),("com",16.32,16.4),("janela",16.48,16.8),("grande.",16.96,17.76),("|",0,0),("E",17.82,17.84),("o",17.88,17.92),("banheiro",18.0,18.4),("já",18.48,18.56),("vem",18.64,18.8),("|",0,0),("com",18.84,18.88),("gabinete",18.96,19.6),("e",19.68,19.72),("espelheira.",19.76,20.64)]
outro=[("Gostou?",.267,.76),("|",0,0),("Me",.96,1.04),("chama",1.12,1.28),("no",1.36,1.4),("WhatsApp",1.44,1.92),("|",0,0),("que",2.0,2.04),("está",2.08,2.293),("aqui",2.347,2.56),("na",2.64,2.72),("tela",2.8,3.2),("|",0,0),("e",3.24,3.28),("agenda",3.36,3.76),("a",3.8,3.84),("sua",3.92,4.08),("visita.",4.2,4.72),("|",0,0),("Te",4.88,4.96),("espero",5.12,5.36),("lá!",5.48,5.92)]
import sys
OFF={'intro':float(sys.argv[1]),'vo':float(sys.argv[2]),'outro':float(sys.argv[3])}
def ts(t):
    h=int(t//3600);m=int(t%3600//60);s=t%60;return f"{h}:{m:02d}:{s:05.2f}"
lines=[]
for name,words in (('intro',intro),('vo',vo),('outro',outro)):
    chunks=[[]]
    for w in words:
        if w[0]=='|': chunks.append([])
        else: chunks[-1].append(w)
    chunks=[c for c in chunks if c]
    for i,c in enumerate(chunks):
        st=c[0][1]-0.08; en=(chunks[i+1][0][1]-0.08) if i+1<len(chunks) and chunks[i+1][0][1]-c[-1][2]<0.6 else c[-1][2]+0.35
        txt=""; cur=st
        for w,a,b in c:
            gap=max(a-cur,0); txt+=("{\\k%d}"%round(gap*100) if gap>0.005 else "")+"{\\kf%d}%s "%(max(round((b-a)*100),8),w); cur=b
        o=OFF[name]; lines.append(f"Dialogue: 0,{ts(st+o)},{ts(en+o)},Cap,,0,0,0,,{{\\fad(80,80)}}{txt.strip()}")
hdr="""[Script Info]
ScriptType: v4.00+
PlayResX: 1080
PlayResY: 1920
WrapStyle: 0

[V4+ Styles]
Format: Name, Fontname, Fontsize, PrimaryColour, SecondaryColour, OutlineColour, BackColour, Bold, Italic, Underline, StrikeOut, ScaleX, ScaleY, Spacing, Angle, BorderStyle, Outline, Shadow, Alignment, MarginL, MarginR, MarginV, Encoding
Style: Cap,Inter ExtraBold,66,&H00A8D3E9,&H00FFFFFF,&H64000000,&H96000000,0,0,0,0,100,100,0,0,1,3,4,2,90,90,500,1

[Events]
Format: Layer, Start, End, Style, Name, MarginL, MarginR, MarginV, Effect, Text
"""
open('captions.ass','w').write(hdr+"\n".join(lines)+"\n")
print(len(lines),"linhas")
