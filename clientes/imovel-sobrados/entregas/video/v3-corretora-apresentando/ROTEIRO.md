# V3: corretora apresentando a casa (falando e se movimentando)

Uma cena por ambiente. Cada foto-base mostra a corretora virtual dentro do ambiente real e vira um
vídeo de cerca de 7 s. Nesse vídeo ela fala com a boca sincronizada, gesticula e a câmera acompanha.
Modelo: MiniMax H3 Max (image-to-video com `target_audio_url` para a fala).

| # | Cena | Fala |
|---|---|---|
| 1 | Área frontal | "Oi! Vem comigo conhecer esse sobrado novinho. Aqui na frente, varanda coberta e piso intertravado." |
| 2 | Sala | "A sala é super clara, olha essa luz natural. E tem lavabo aqui no térreo." |
| 3 | Cozinha | "Na cozinha, já tem área de serviço e saída para o quintal." |
| 4 | Escada | "Vamos subir? Aqui em cima fica a parte íntima da casa." |
| 5 | Quarto | "O quarto é claro, com janela grande e porcelanato." |
| 6 | Banheiro | "E o banheiro já vem com gabinete e espelheira. Gostou? Me chama no WhatsApp e agenda sua visita!" |

Custo estimado no fal: 6 cenas × 7 s = 42 s de vídeo.
- 768P: cerca de US$ 2,10.
- 1080P: cerca de US$ 6,70.
- Reserve o dobro para refazer as cenas que saírem com defeito.

Observações:
- Na cena do quarto, a IA tirou a TV velha que estava no chão. É um objeto solto, não faz parte do imóvel.
- Cada cena gerada será conferida contra a foto real: se a IA alterar o imóvel, a cena é refeita.
