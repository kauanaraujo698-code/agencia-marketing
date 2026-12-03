# Vídeo de tour — Sobrados novos (teste)

**Entrega:** `tour-vertical-1080x1920.mp4`: 28 s, vertical (Reels, Stories e TikTok), sem áudio.

## Como foi feito
| # | Ambiente | Origem do movimento |
|---|---|---|
| 1 | Fachada | IA (MiniMax H3 Max, image-to-video, 768P) |
| 2 | Área frontal | Pan/zoom sobre a foto real (o trecho de IA foi descartado: inventou quintal que não existe) |
| 3 | Sala | Pan/zoom sobre a foto real (a cota gratuita da IA acabou) |
| 4 | Cozinha | IA |
| 5 | Escada | IA, só os primeiros 2,6 s (depois os degraus deformavam) |
| 6 | Quarto | IA |
| 7 | Banheiro | Pan/zoom sobre a foto real (a cota gratuita da IA acabou) |

Cada trecho de IA foi conferido quadro a quadro contra a foto original. O vídeo tem um aviso de que o
movimento foi gerado por IA e de que os ambientes não foram alterados.

## Pendências antes de publicar
- [ ] Trocar o WhatsApp de exemplo `(00) 00000-0000`: `bash fonte/build.sh "(19) 9xxxx-xxxx"` (rodar dentro de `fonte/`, com os trechos e as fotos ao lado).
- [ ] Confirmar os textos: dois pavimentos, lavabo no térreo, área de serviço, varanda coberta.
- [ ] Adicionar preço, metragem e número de quartos, se o cliente quiser.
- [ ] Música: adicionar pela biblioteca do Instagram ou TikTok (já licenciada) ou gerar uma trilha.
- [ ] O vídeo é 1080x1920, mas os trechos de IA saem em 768P (versão gratuita). Para nitidez total, gerar em 1080P com créditos no fal.
