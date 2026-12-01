# Coding Standards

Guia pessoal de engenharia, independente de linguagem e framework. Siga os padrões
e ADRs do projeto para os detalhes específicos. Aplique estas orientações com
proporcionalidade ao problema.

## Princípios

- Escreva código explícito, linear e fácil de ler.
- Resolva o problema atual; evite abstrações e extensibilidade especulativas.
- Prefira recursos da linguagem e do framework a infraestrutura própria sem necessidade.

## Arquitetura

- Organize por domínio ou funcionalidade.
- Separe domínio, casos de uso e adaptadores quando houver responsabilidades distintas.
- Entidades, value objects e funções puras de domínio não dependem de HTTP, banco de dados, framework ou estado de interface.
- Casos de uso orquestram o fluxo; adaptadores traduzem contratos externos.
- Use repositórios e mappers nas fronteiras de persistência quando necessário.
- Crie interfaces para representar contratos reais. Não crie camadas que apenas repassam chamadas.

## Código

- Identificadores (funções, classes, módulos, diretórios e variáveis) em inglês; comentários e ADRs em português.
- Nomes devem expressar intenção: `findManyByOwner` é melhor que `findAll` quando existe filtro por dono.
- Prefira guard clauses a condicionais aninhadas; preserve tratamento explícito de erros e tipos.
- Extraia funções com responsabilidade própria, não apenas para reduzir linhas.
- Comente o motivo de uma decisão, não o que o código já diz.
- Centralize constantes quando representam contratos realmente compartilhados.
- Não introduza código morto, logs de dados sensíveis ou tratamentos que silenciam erros.

## Testes

- Teste comportamentos e regras de negócio, não detalhes de implementação.
- Use repositórios em memória para isolar casos de uso quando adequado.
- Cubra o fluxo principal, falhas relevantes e regressões conhecidas.
- Mantenha a suíte enxuta. Use E2E para validar jornadas completas e integrações críticas.
- Não crie testes ou mocks redundantes apenas para elevar cobertura.

## Mudanças

- Faça alterações focadas e commits pequenos.
- Preserve padrões existentes e contratos públicos.
- Não refatore código alheio à tarefa sem necessidade.
- Documente decisões arquiteturais relevantes em ADRs; mantenha AGENTS.md enxuto, com referências.

## Regra de decisão

Antes de introduzir uma classe, interface ou camada, pergunte:
**qual responsabilidade real ela separa?** Se não houver resposta concreta,
não a crie.
