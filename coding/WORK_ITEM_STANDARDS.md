# Work Item Standards

Padrão para cards, issues, tickets e outras unidades de trabalho, independente
da ferramenta. Use o idioma e as convenções do projeto, quando definidos.

## Princípios

- Uma unidade de trabalho representa um resultado verificável. Divida quando
  houver resultados independentes ou quando o trabalho não puder ser validado
  como uma unidade.
- Título curto, específico e orientado ao resultado.
- Descreva o problema e a necessidade antes da solução. Não imponha arquitetura
  ou implementação sem uma decisão já tomada.
- Use informações confirmadas. Separe hipóteses, dúvidas e decisões pendentes.
- Não invente responsáveis, prioridades, datas, estimativas, evidências ou
  critérios de aceite; use os campos do tracker quando disponíveis.
- Evite duplicatas: procure unidades relacionadas e referencie-as.

## Estrutura padrão

```markdown
## Contexto

Por que este trabalho existe e o impacto atual.

## Objetivo

Resultado esperado, incluindo limites de escopo apenas quando relevantes.

## Critérios de aceite

- [ ] Resultado ou comportamento verificável.
- [ ] Falha ou restrição relevante, quando aplicável.

## Referências

- Link de evidência, design, PRD, ADR, PR ou unidade relacionada, se houver.
```

Omita seções opcionais vazias. Para tarefas simples, poucos parágrafos e um
critério de aceite são suficientes. Não repita informações entre seções.

## Adequação ao tipo

- **Bug:** comportamento observado, comportamento esperado, ambiente afetado,
  evidência e passos de reprodução conhecidos. Identifique hipóteses como tais.
- **Funcionalidade:** necessidade do usuário, resultado esperado e limites
  relevantes. Critérios descrevem comportamento, não uma lista de arquivos.
- **Tarefa técnica:** motivação, estado final verificável e restrições necessárias.
- **Investigação:** pergunta a responder, evidências esperadas e decisão que
  o resultado deve permitir. Não prometa uma correção ainda não compreendida.

## Validação

- Critérios devem ser objetivos, observáveis e proporcionais ao trabalho.
- Inclua testes ou verificações relevantes, não uma suíte de testes inventada.
- Só marque um critério após verificar evidência de que foi atendido.
- Diferencie implementação concluída de validação e publicação.
