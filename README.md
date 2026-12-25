# dotfiles

## Configuração de agentes de código

A fonte central de instruções é `coding/AGENTS.md`, instalada em
`~/.config/ai/AGENTS.md`. Os arquivos de entrada de Codex, OpenCode, Claude Code
e Oh My Pi apenas referenciam esse arquivo. O Claude usa o import nativo
`@~/.config/ai/AGENTS.md`. O AGENTS.md, por sua vez, aponta para os guias
`CODING_STANDARDS.md` e `WORK_ITEM_STANDARDS.md` na mesma pasta. Os padrões
específicos permanecem nos repositórios dos projetos.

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

## Janelas no macOS

Hammerspoon muda o foco; Rectangle move e redimensiona a janela atual. Não requer
AeroSpace, skhd, yabai nem mudanças no SIP.

| Atalho | Ação |
| --- | --- |
| `Option esquerdo` + `h` / `j` / `k` / `l` | Focar à esquerda / abaixo / acima / à direita |
| `Option esquerdo+Shift` + `h` / `j` / `k` / `l` | Posicionar a janela nas metades correspondentes |
| `Option esquerdo+Return` | Maximizar sem entrar em tela cheia |
| `Option esquerdo+Tab` | Alternar entre as janelas da tela no Space atual |
| `Option esquerdo+Shift+Tab` | Alternar na ordem inversa |
| `Ctrl+Option+Cmd` + `h` / `j` / `k` / `l` | Foco (atalhos anteriores preservados) |
| `Ctrl+Option` + `←` / `↓` / `↑` / `→` | Ocupar a metade correspondente da tela |
| `Ctrl+Option` + `Return` | Maximizar sem entrar em tela cheia |
| `Ctrl+Option` + `-` / `=` | Diminuir / aumentar |
| `Ctrl+Option` + `Delete` (`⌫`) | Restaurar tamanho e posição |
| `Ctrl+Option+Cmd` + `←` / `→` | Mover para o monitor anterior / seguinte |

O foco segue a disposição das telas e considera as janelas dos Spaces em exibição.
O foco direcional considera janelas encobertas. Se as janelas estiverem
sobrepostas, mantenha o Option esquerdo pressionado e aperte Tab repetidamente
para percorrer a lista estável de janelas, ou Shift+Tab para voltar. Soltar Option
reinicia o ciclo. Nenhuma janela é redimensionada, e não há troca de Space.
Sem janela na direção pedida, o foco direcional não muda. Para trocar de Space,
use o Mission Control.

### Instalação no Air ou mini

1. Instale os apps ausentes (`brew install --cask rectangle hammerspoon` em um Mac novo).
   Encerre o Rectangle; se usar outro gerenciador global de janelas, encerre-o também.
2. Na raiz deste checkout permanente, execute `bash scripts/setup-windows.sh`.
   Ele vincula o `init.lua` e prepara a importação de **apenas** dez atalhos do Rectangle.
   O caminho do backup das preferências anteriores e do `init.lua` substituído é impresso.
3. Abra os dois apps, permita **Ajustes do Sistema → Privacidade e Segurança →
   Acessibilidade** para ambos e habilite a abertura no login nas preferências dos apps.
   Se o Hammerspoon já estava aberto, use **Reload Config**. Atualizações de Lua pedem
   apenas um reload; para atualizar o perfil do Rectangle, repita os passos 2 e 3 com ele fechado.

Para conferir: coloque duas janelas em metades opostas e alterne o foco com `h` e `l`.
Com duas telas, mova uma janela para a outra tela e repita. Com dois Spaces, deixe
uma janela apenas no Space inativo e confira que o foco não muda para ele.

### Atalhos do macOS

![Atalhos de janela, terminal e painéis](docs/hotkeys-macbook-air.png)

O Option direito permanece reservado ao comportamento normal do teclado. No
Ghostty, as sequências de `Alt+setas` são enviadas explicitamente para o Zellij
(ele navega entre panes no modo normal). Recarregue o Ghostty com
`Cmd+Shift+,`; não é preciso encerrar as sessões.
