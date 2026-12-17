[Português](README.md) · [English](README.en.md) · [Español](README.es.md)

# KOF 2002 Training

Mod Lua para treinar offline no Fightcade FBNeo para Windows. Pressione **Insert** durante a luta, escolha um dos 44 lutadores de P1 e confirme com **Enter**. A luta recomeça no mesmo cenário contra Iori, sem precisar navegar pela seleção original.

O treino começa com Kyo. O adversário fica parado, o relógio fica em 60 e P1 tem três barras de energia. A vida é recuperada após uma pausa no combo ou quando fica baixa. Um golpe muito forte ainda pode causar nocaute. Use **R** para reiniciar.

## Como instalar

1. Tenha o Fightcade 2 com sua própria ROM de The King of Fighters 2002 (NGM-2650) e a BIOS Neo Geo. Abra o jogo offline uma vez, configure os controles de P1 e feche o emulador.
2. [Baixe o projeto em ZIP](https://github.com/SolidBigBoss/kof2002-training/archive/refs/heads/main.zip) e extraia a pasta em um local com permissão de escrita, fora da instalação do Fightcade.
3. Abra **Instalar.cmd**. Ele procura a instalação em `D:\Fightcade2`. Se necessário, informe a pasta que contém a subpasta `emulator`, sem aspas. Para escolher outra instalação manualmente, execute `powershell.exe -NoProfile -ExecutionPolicy Bypass -File .\instalar.ps1 -Fightcade "C:\Fightcade2"` na pasta extraída.
4. Aguarde a mensagem de conclusão e abra **Iniciar.cmd**. Deixe a janela em foco e aguarde a preparação automática sem apertar botões. Nas próximas vezes basta abrir **Iniciar.cmd**. O Fightcade pode ficar fechado.

O instalador copia o FBNeo, DLLs, ROM, BIOS, configurações do jogo e estado inicial para a pasta local Offline. O áudio começa desligado. Para ativá-lo, escolha uma frequência de áudio no menu de som da cópia do FBNeo. A instalação original permanece intacta.

## Controles

| Tecla | Função |
| --- | --- |
| Insert ou I | Abrir ou fechar o menu sem trocar |
| Setas do teclado | Percorrer a lista ou mudar de coluna |
| Enter | Confirmar e reiniciar a luta com o personagem escolhido |
| R | Reiniciar a luta com o personagem atual |
| Controle de P1 | Movimentar e atacar durante o treino |

O prefixo **O.** indica a versão Orochi. O menu bloqueia os comandos de P1 enquanto está aberto. O jogo continua rodando por baixo. A troca restaura o começo da luta, então posições, golpes em andamento e combos são descartados. O script usa o slot 9 da cópia local.

## Solução de problemas

- **Arquivo ausente** — Confira em `emulator\fbneo\ROMs` se existem `kof2002.zip` e `neogeo.zip`. O instalador também precisa dos arquivos de configuração e estado criados pela versão do Fightcade. Veja a lista em `instalar.ps1`.
- **O menu não abre** — Clique na janela do jogo e pressione Insert ou I após a preparação. Abra pelo Iniciar.cmd para carregar o Lua automaticamente.
- **Controle não responde** — Configure P1 em Map Game Inputs na cópia do emulador. Evite mapear os atalhos do treino para golpes.
- **Preparação falhou** — A sequência depende da BIOS, dos ajustes e dos tempos da versão testada, Fightcade FBNeo v0.2.97.44-55. Outras versões, clones, BIOS modificadas ou configurações diferentes podem mudar a sequência. Feche o jogo, renomeie Offline para guardar a cópia anterior e refaça a instalação a partir de um jogo funcional.
- **Atualização** — Feche o emulador, substitua os arquivos do projeto preservando Offline e abra Iniciar.cmd. Ele atualiza o script a cada execução.

## Desenvolvimento

Edite `treino.lua` na raiz. O script automatiza a entrada de dois jogadores, salva um estado antes da inicialização dos lutadores e altera a equipe de P1 na memória emulada ao restaurá-lo. Para testar, troque de Kyo para Iori, confira as duas cores e depois escolha O. Chris. Verifique a recuperação da vida e o reinício com R.

Projeto independente para uso offline. A licença MIT cobre o código deste projeto. ROMs, BIOS, emulador e arquivos de terceiros não são distribuídos. Não envie a pasta Offline, estados de jogo ou outros arquivos locais em contribuições.
