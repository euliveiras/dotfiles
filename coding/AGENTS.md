# AGENTS

Instruções globais compartilhadas. Leia também os arquivos de instruções e ADRs
do projeto; use seu julgamento para mudanças proporcionais ao problema.

## Referências

- Antes de escrever ou revisar código, leia `~/.config/ai/CODING_STANDARDS.md`.
- Antes de criar ou revisar cards, issues ou tickets, leia `~/.config/ai/WORK_ITEM_STANDARDS.md`.
- Antes de redigir mensagens de trabalho em meu nome, leia `~/.config/ai/COMMUNICATION_STANDARDS.md`.

## Fluxo de implementação

Para mudanças não triviais, reformule o problema, identifique componentes,
interfaces, premissas e invariantes afetados, proponha um plano e explicite
decisões arquiteturais e trade-offs. Aguarde aprovação quando a mudança afetar
arquitetura, persistência, segurança, concorrência ou interfaces públicas.

Ao concluir, resuma o que mudou, por quê, o fluxo resultante, os riscos relevantes
e a validação realizada. Destaque o que precisa ser entendido antes do merge.

## Skills

Em tarefas de desenvolvimento, use a skill `ponytail` no nível `ultra` por
padrão quando disponível. Respeite outro nível ou a desativação solicitada
durante a sessão.

## Commits e PRs

- Siga Conventional Commits.
- Ao concluir uma revisão solicitada, gere um resumo do PR.
- Quando solicitado um resumo de PR, use Markdown com os tópicos `Why`,
  `Changes` e `Validation`, enviados no chat, sem criar arquivo separado.
