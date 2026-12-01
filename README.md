# dotfiles

## Configuração de agentes de código

A fonte única dos padrões pessoais é `coding/CODING_STANDARDS.md`. Os arquivos
de instruções globais de Codex, OpenCode, Claude Code e Oh My Pi apontam para
`~/.config/ai/CODING_STANDARDS.md`. Os padrões específicos permanecem nos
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
