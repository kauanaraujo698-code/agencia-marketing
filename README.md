# Agência de Marketing com Agentes (Claude Code)

## Como usar
1. Abra o Claude Code dentro desta pasta (`agencia-marketing`).
2. Digite `/agents` para ver a equipe.
3. Peça um job ao Diretor, por exemplo:

   > Novo cliente: "Padaria Pão Dourado", em Curitiba. Quer aumentar as encomendas de bolos
   > pelo Instagram e WhatsApp. Orçamento de R$ 2.000/mês. Monte a campanha completa.

   O Diretor chama `atendimento` → `pesquisador` → `estrategista` → especialistas → `revisor`.
4. Você também pode chamar um agente direto: "use o copywriter para criar 5 anúncios...".

As entregas ficam em `clientes/<cliente>/entregas/`.

## Adicionar um agente
Crie `.claude/agents/<nome>.md` com o cabeçalho `name`, `description` e `tools`,
e descreva a função. Ex.: `videomaker`, `email-marketing`, `influencer-marketing`.
