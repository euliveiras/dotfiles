# dotfiles

## Configuração de agentes de código

As fontes únicas dos padrões pessoais são `coding/CODING_STANDARDS.md`
e `coding/WORK_ITEM_STANDARDS.md` (cards, issues e tickets). Os arquivos
de instruções globais de Codex, OpenCode, Claude Code e Oh My Pi apontam para
os guias em `~/.config/ai/`. O Claude Code importa o AGENTS.md global por `@~/.config/ai/AGENTS.md`, sem duplicar regras. Os padrões específicos permanecem nos
repositórios dos projetos.

Em macOS ou Linux, clone o repositório em um caminho permanente, por exemplo:

```sh
git clone https://github.com/euliveiras/dotfiles.git ~/dotfiles
cd ~/dotfiles
bash scripts/setup-agents.sh
```

Se já tiver o checkout, execute apenas o script depois de atualizar o Git.
O instalador cria symlinks para os arquivos de instruções, preservando eventuais
arquivos ou links anteriores em `~/.local/share/dotfiles-backups/`. Caso tenha
instruções locais específicas, revise os backups antes de descartar qualquer
conteúdo. O script não instala ferramentas nem altera configurações de
autenticação, modelos, MCPs, sessões ou históricos.

Para sincronizar alterações, faça commit e push de um dispositivo e `git pull`
nos demais. Os symlinks passam a apontar para o conteúdo atualizado.
