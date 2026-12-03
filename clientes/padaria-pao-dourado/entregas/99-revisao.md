# 99 — Revisão de Qualidade
**Cliente:** Padaria Pão Dourado (Batel, Curitiba). *JOB DE TESTE, cliente fictício*
**Arquivos revisados:** `briefing.md`, `01-pesquisa.md`, `02-estrategia.md`, `03-copy.md`, `04-social.md`, `05-trafego.md`, `06-arte.md`
**Data da revisão:** 03/12/2026

**Status geral:** as entregas estão coerentes entre si em orçamento, metas, datas e assinatura. Os problemas encontrados foram de alinhamento entre peças (artes com textos provisórios, referências de arquivo, regra de prazo) e foram corrigidos nos arquivos. **Nenhuma peça marcada com [CONFIRMAR], (SC) ou colchetes pode ir ao ar antes das respostas do cliente** (lista no fim).

Gravidade: **alta** = risco legal/de promessa ou bloqueia veiculação; **média** = inconsistência visível ao cliente final ou entre peças; **baixa** = forma, estilo ou melhoria.

---

## 1. Pontos pedidos pelo Diretor

### 1.1 Textos provisórios nas artes (06) → alinhados à copy final (03)
| # | Grav. | Onde | Problema | Correção feita |
|---|---|---|---|---|
| 1 | Média | 06, premissas | Nota dizia que o 03 não existia e que os textos eram provisórios | Nota substituída: textos alinhados ao 03; marcas [CONFIRMAR X] seguem a tabela do 03; regra de prazo registrada |
| 2 | Alta | 06, 5.1 F1 | Manuscrito "desde 2018 no Batel": ano não confirmado e diferente da copy ("há 8 anos") | Trocado por "há 8 anos no Batel" **[CONFIRMAR C]**, com fallback "padaria aqui do bairro" |
| 3 | Média | 06, 5.1 F2 | "Bolo com gosto de casa." ≠ título T1 | "Bolo de festa com gosto de casa" |
| 4 | Média | 06, 5.1 F3 / 5.2 S2 | "Quantas pessoas na festa?" / "Festa de quantas pessoas?" e linhas fixas 15/25/40 pessoas (tamanhos inventados, ≠ copy) | Título M1 "Preço claro, sem surpresa" / "Serve quantos?"; linhas "Serve [N] pessoas · [R$ —]"; marcado **[CONFIRMAR D]** |
| 5 | Alta | 06, 5.1 F4 / 5.2 S3 | Promessa de mesmo dia sem a restrição ao cardápio fixo | Linha "Sabores do cardápio fixo · Batel e bairros vizinhos"; **[CONFIRMAR B e E]** |
| 6 | Média | 06, 5.1 F5 | Citação "até 12 palavras" ≠ copy (até 45 caracteres); sem título | Limite de 45 caracteres; título M2 "Aprovado pelas famílias do Batel"; **[CONFIRMAR G]** |
| 7 | Média | 06, 5.3 | Capa "Como pedir em 3 mensagens" ≠ "4 passos" (04, carrossel 06/01; saudação do 03 com 4 perguntas) | "Como pedir em 4 passos" (também corrigido em 05, conjunto 2A e teste T6) |
| 8 | Baixa | 06, 5.4 | Destaques (Tortas/A Padaria) ≠ destaques do 04 (Encomendas, Tabela, Entrega, Clientes, **Receitas**) | "Tortas" trocado por "Receitas"; prompt P-D ajustado (ícone de ficha de receita) |
| 9 | Média | 06, 5.5 | Cartão: 06 previa 10 x 7 cm com frase impressa na frente; 03 previa 9 x 5 cm manuscrito na frente; textos do verso diferentes | Mantido o formato do 06 (10 x 7 cm, mais espaço para ~220 caracteres). Verso usa as variações 2/3 do 03 e o texto impresso do 03 ("Gostou? Conta pra gente!"…). Seção 4 do 03 atualizada para o mesmo layout |
| 10 | Média | 06, 5.6 | Display: título, QR, linha de serviço e plaquinha diferentes da copy | Título/subtítulo, bloco "Serve quantos?" (Tamanho · Serve · Preço), chamada do QR e plaquinha de degustação trocados pelos textos do 03 |
| 11 | Alta | 06, 5.6 rodapé | Alérgenos impressos como fato ("Contém glúten, lactose e ovos. Pode conter castanhas") sem a lista real | Texto do 03 com marcador "[glúten, lactose, ovos]" **[CONFIRMAR F]** |
| 12 | Média | 06, 5.6 QR | Mensagem pré-preenchida "Vi o display no balcão…" ≠ copy ("Vi o cartaz na loja…") | Link wa.me reescrito com o texto do 03 |
| 13 | Baixa | 06, 7.5 | Sessão de fotos "até 20/12" depois da aprovação (18/12) e do prazo de 6 vídeos do 05 (18/12) | Ajustado para 18/12/2026 |
| 14 | Baixa | 06, seção 1 | "Consistência de padaria com 8 anos" (alegação pendente) | "Padaria estabelecida" |
| 15 | Baixa | 06, seção 1 | Conceito visual chama-se "Mesa de Família"; a estratégia pede conceito visual "Bolo de Família" | Sugestão: manter "Mesa de Família" só como nome interno da linguagem fotográfica, subordinado à big idea "Bolo de Família" (selo já usa "Bolo de Família"). Sem alteração |

### 1.2 Antecedência de 48 h x entrega no mesmo dia
O briefing traz as duas coisas sem regra de convivência. **Padronizado em todas as entregas** com a proposta do copywriter: **mesmo dia (pedido até 12 h, no raio) só para sabores do cardápio fixo, sem personalização; 48 h para bolos personalizados.** Registrado como **decisão pendente do cliente**.

| # | Grav. | Onde | Problema | Correção feita |
|---|---|---|---|---|
| 16 | Alta | 02, seções 1 e 9 | Mesmo dia apresentado sem ressalva; risco 2 não citava o conflito | Proposta de valor e item 9.2 atualizados com a regra e a pendência |
| 17 | Alta | 03, F1 | Anúncio promete "chega hoje" sem restrição (CDC art. 30/37: oferta vincula) | Descrição trocada para "Sabores do cardápio fixo" (24 caracteres). `/prazo` e item E já traziam a regra |
| 18 | Alta | 04, 06/01 (carrossel) | "Pedidos com no mínimo [48 h]" contradiz o mesmo dia de 19/01 | Texto com as duas regras |
| 19 | Média | 04, 19/01, 22/01, 29/01 (FAQ) | Mesmo dia sem restrição; torta com 48 h sem dizer se entra na regra | Regra explicitada; torta marcada "[confirmar se entra na regra do mesmo dia]" |
| 20 | Média | 05, 3A e seção 8 | Criativo "Pediu até meio-dia" e teste T2 sem a dependência da regra | Pendência incluída na seção 8 |
| 21 | Média | 06, F4, S3, display | Ver itens 5 e 10 | Corrigido |
| 22 | Baixa | 01, personas/oportunidades | Pesquisa trata o mesmo dia como diferencial geral | Aceitável (documento de diagnóstico). Sem alteração |

### 1.3 Nomes de arquivo
| # | Grav. | Onde | Problema | Correção feita |
|---|---|---|---|---|
| 23 | Média | 02, seção 8 | `04-calendario-editorial.md`, `05-trafego-pago.md`, `06-direcao-de-arte.md` | Trocados por `04-social.md`, `05-trafego.md`, `06-arte.md` (`07-seo-gmb.md` mantido: opcional, não acionado) |
| 24 | Baixa | 03 (cabeçalho), 04 (checklist), 05 (cabeçalho e seção 8) | Mesmas referências antigas; 05 dizia que 03 e 06 "ainda não foram entregues" | Corrigido. A nota histórica do 04 (linha 10) foi mantida porque explica a troca de nome |

### 1.4 Orçamento, metas, datas e assinatura (checagem cruzada)
| Item | Resultado |
|---|---|
| Orçamento | R$ 6.000 no trimestre em 02, 05 e briefing. Mês a mês 1.600 / 2.000 / 2.400 e etapas 1.620 (27%) / 1.080 (18%) / 3.300 (55%) iguais em 02 e 05; as contas diárias do 05 (jan, fev com Carnaval a 50%, mar com 3C) fecham. **Ok** |
| Metas | 50 / 65 / 80 encomendas em briefing, 01, 02 e 05; seguidores 3.600 / 4.050 / 4.500; conversas 100 / 130 / 150; gatilho "< 45 em 31/01" igual em 02 e 05. Origem de março (38+14+8+20 = 80), CPA, ROAS e folga de custo conferidos. **Ok** |
| Datas | 04/01/2027 é segunda; Carnaval terça 9/2 (feriado 06–10/02); Dia da Mulher segunda 8/3; Páscoa domingo 28/3; Curitiba 334 anos segunda 29/3; Páscoa antecipada a partir de 15/03 (S11) em 02, 04 e 05. Dias da semana do calendário de janeiro (04) conferem. **Ok** |
| Assinatura/big idea | "Bolo de Família" + "A receita da nossa família na festa da sua." + "Pediu até meio-dia, chega hoje." idênticas em 02, 03, 04, 05 e 06. **Ok** |

| # | Grav. | Onde | Problema | Correção / sugestão |
|---|---|---|---|---|
| 25 | Baixa | 02 x briefing | Briefing fala em R$ 2.000/mês; a estratégia redistribui (1.600 / 2.000 / 2.400), mantendo o total | Sugestão: o cliente aprovar a curva (pendência abaixo) |
| 26 | Baixa | 04, seção 4 | S5 listada como 01–07/02 e S6 como 06–10/02 (o Carnaval começa no sábado da S5) | Sugestão: rotular "S5–S6 (06–10/02)". Sem alteração |
| 27 | Baixa | 05 x briefing | Faixa etária 28–55 (05) x 28–50 (briefing) | Ampliação justificável para o algoritmo; registrar com o cliente |
| 28 | Média | 03 x 05 | Copy usava uma única mensagem pré-preenchida para todos os anúncios; o tráfego exige um código por anúncio e usava códigos `R` (o 03 usa `M`) e texto "Vim pela bio" | 03 passa a usar "(ref. [código])"; 05 adota o texto-base do 03, códigos T/M/F/P e o texto de bio do 03 |

### 1.5 Alegações pendentes e riscos regulatórios
| # | Grav. | Onde | Problema | Correção / sugestão |
|---|---|---|---|---|
| 29 | Alta | 02 (seção 1), 04 (20/01, SC), 03 (bio B) | "Sem conservantes" (CONAR art. 27 e ANVISA RDC 727/2022: alegação deve ser comprovável para todo produto anunciado) | Sinalizada corretamente (SC/[CONFIRMAR A]); nenhum anúncio a usa. Manter assim |
| 30 | Alta | 02 (pilar 3), 06 (F1), 03, 04 | "8 anos": se a padaria tem 8 anos em dez/2026, pode completar 9 durante 2027 | "Desde 2018" removido de 02 e 06; alerta incluído no 02, seção 9 |
| 31 | Alta | 03 (M1, `/tabela`, display), 04 (13/01), 05 (3A, 3C), 06 (F3, S2) | Preços: só placeholders, ok. Pelo CDC (arts. 6º III, 30 e 31), preço publicado vincula; "Preço claro, sem surpresa" exige mostrar também a taxa de entrega | Sugestão: só usar "sem surpresa" se a taxa de entrega estiver na tabela ou se for informado "taxa de entrega à parte" |
| 32 | Média | 03 (M2 "Aprovado pelas famílias do Batel"), 04 (UGC), 06 (F5) | Depoimentos e "aprovado" exigem falas reais e autorizadas (CONAR, arts. 27 e anexo de testemunhais) | Já sinalizado [CONFIRMAR G]. Guardar prints das autorizações |
| 33 | Média | 03 (Reels, cartão), 04 (séries) | "Receita da vó", "passa de geração em geração", "batida à mão" precisam ser verdadeiros (CONAR, veracidade) | Sugestão: validar a história de cada sabor com o cliente antes de gravar |
| 34 | Média | 02 (pilar 1), 01 (persona) | "Ingredientes de verdade" sugere que os concorrentes não usam; risco de comparação depreciativa (CONAR art. 32) | Sugestão: em peças públicas, preferir "ingredientes simples" |
| 35 | Média | 04 (aniversariantes da semana, UGC), 05 (lista de clientes, planilha de origem), 06 (fotos de crianças) | LGPD: nomes, telefones e imagens de clientes e crianças | Já há autorização e consentimento previstos. Sugestão: definir base legal, prazo de guarda da planilha e quem acessa; dados de crianças só com consentimento do responsável (LGPD art. 14) |
| 36 | Baixa | 04, seção 5 | Sorteios corretamente desaconselhados (Lei 5.768/1971) | Ok |
| 37 | Baixa | 04, seção 6 | Permutas com #publi (Guia CONAR de influenciadores) | Ok |
| 38 | Baixa | 04 (30/01), 03 (F3) | Escassez ("fins de semana enchem primeiro", "agenda limitada") | Já condicionada a ser verdade. Ok |
| 39 | Baixa | 06 (fonte "feito hoje" na manuscrita) | Exemplo de frase que vira alegação | Usar só se for verdade para o produto da foto |

---

## 2. Gramática, ortografia e tom
| # | Grav. | Onde | Problema | Correção |
|---|---|---|---|---|
| 40 | Baixa | 03, saudação | "alguém da nossa família responde você" (regência) | "Já já alguém da nossa família te responde." |
| 41 | Baixa | 04, 23/01 | "responde as mensagens" | "responde às mensagens" |
| 42 | Baixa | 03, F1 | "Esqueceu do bolo?" é coloquial (norma: "Esqueceu o bolo?") | Mantido por ser coerente com o tom de vizinha. Trocar se o cliente preferir norma-padrão |
| 43 | Baixa | 03 x 04 | Grafia "12h" (bio) x "12 h" (demais) | Sugestão: padronizar "12 h" ou "meio-dia" nas peças finais |
| 44 | Baixa | 04, hashtags | #BoloDeFamília e #PãoDourado com acento fragmentam a busca | Sugestão: usar também #bolodefamilia #paodourado |
| Tom | — | Todos | Acolhedor, caseiro e sem pressão de preço, coerente com o briefing e os 3 pilares. Sem alegações de saúde em nenhuma peça | Ok |

## 3. Limites de caracteres
| # | Grav. | Onde | Resultado |
|---|---|---|---|
| 45 | — | 03, Meta Ads | Textos principais ≤ 125 (amostra recontada: T1 ≈ 118, F2 ≈ 111); títulos ≤ 32; descrições ≤ 30 (nova descrição de F1: 24). Ok |
| 46 | — | 03, bio A/B/C (≤ 150) e nome (28/30) | Ok |
| 47 | Média | 04, bio antiga | A versão do 04 passava de 150 caracteres e divergia da copy | Substituída por referência às versões do 03 |
| 48 | Baixa | 03, ganchos de Reels | "O bolo que a [Vó Nome] fazia nos aniversários" e "A torta que não pode faltar no almoço de domingo" passam do limite de ~40 previsto no próprio 03 e das 5 palavras da capa no 06 | Sugestão: usar o gancho longo só como texto na tela; capa com até 5 palavras (ex.: "O bolo da Vó [Nome]") |
| 49 | Baixa | 01, fontes | Dado "47,5 mi vão à padaria" citado com fonte intitulada "50 milhões"; volta do comércio "5/1" atribuída à fonte [13] (Carnaval/Natal) | Sugestão ao pesquisador: conferir as fontes [13] e [14] |

---

## 4. Pendências do cliente (lista consolidada, sem duplicatas)
1. **Regra de prazo:** confirmar se a entrega no mesmo dia vale só para os sabores do cardápio fixo (sem personalização) e se os personalizados pedem 48 h; dizer se as tortas entram na regra do mesmo dia.
2. **Entrega:** horário de corte (12 h), bairros atendidos, taxa de entrega e horário de entrega.
3. **"Sem conservantes":** vale para todos os produtos anunciados? Sem confirmação, usar "ingredientes simples".
4. **Mês e ano de fundação**, para "8 anos no Batel" (em 2027 podem ser 9).
5. **Cardápio e tabela de preços:** sabores e nomes oficiais, tamanhos, "serve X pessoas = R$ Y", preço das tortas e da personalização.
6. **Alérgenos** por produto (glúten, lactose, ovos, castanhas, traços).
7. **Histórias reais das receitas** e nomes das pessoas da família/equipe, com autorização de imagem.
8. **Depoimentos e fotos de clientes** reais, com autorização por escrito (e do responsável, quando houver criança).
9. **Logotipo** em vetor ou PNG transparente e **cores atuais** da marca.
10. **Número do WhatsApp Business**, endereço exato da loja e **link de avaliação** do Google Meu Negócio.
11. **Responsável fixo pelo WhatsApp** (resposta em até 15 min) e por fotos/cartões.
12. **Capacidade de produção** semanal/mensal, inclusive para Páscoa (28/3) e 29/3 em dias seguidos, e se a agenda diária é de fato limitada.
13. **Funcionamento** no Carnaval (06–10/02) e na Páscoa.
14. **Margem de contribuição** do bolo (ROAS de equilíbrio).
15. **Lista de clientes com consentimento** para marketing (LGPD) e aceite do controle de origem (planilha/etiquetas) a partir de 04/01/2027.
16. **Aprovação da curva de verba** (R$ 1.600 / 2.000 / 2.400 em vez de R$ 2.000 fixos) e das metas 50/65/80, seguidores e conversas.
17. **Degustação de sábado** e **custos de impressão** (300 cartões 10 x 7 cm e display A5 com suporte).
18. **Aprovador** do lado do cliente e confirmação do prazo de aprovação (18/12/2026).
