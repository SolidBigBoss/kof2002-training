[Português](README.md) · [English](README.en.md) · [Español](README.es.md)

# KOF 2002 Training

Practice offline in Fightcade FBNeo on Windows. Press **Insert** during a fight, pick one of 44 P1 fighters and press **Enter**. The round restarts on the same stage against Iori without going through character select.

You start as Kyo. Iori stands still, the timer stays at 60 and P1 has three power stocks. Health refills after a break in the combo or when it gets low. A powerful hit can still cause a knockout. Press **R** to restart.

## Installation

1. Use Fightcade 2 with your own The King of Fighters 2002 (NGM-2650) ROM and Neo Geo BIOS. Launch the game offline once, configure P1 and close the emulator.
2. [Download the ZIP](https://github.com/SolidBigBoss/kof2002-training/archive/refs/heads/main.zip) and extract it to a writable folder outside Fightcade.
3. Run **Instalar.cmd**. It checks `D:\Fightcade2` first. If prompted, enter the folder containing `emulator` without quotes. To choose a different installation manually, run `powershell.exe -NoProfile -ExecutionPolicy Bypass -File .\instalar.ps1 -Fightcade "C:\Fightcade2"` from the extracted folder.
4. When installation finishes, run **Iniciar.cmd**. Keep the game window focused and wait without pressing buttons. From now on, just use **Iniciar.cmd**. Fightcade can stay closed.

The installer copies FBNeo, DLLs, the ROM, BIOS, game settings and initial state to Offline. The original installation stays intact. Sound starts muted. To enable it, choose a sample rate in the local emulator’s sound menu.

## Controls

| Key | Action |
|---|---|
| Insert or I | Open or dismiss the fighter menu |
| Arrow keys | Move through the list or switch columns |
| Enter | Restart with the selected fighter |
| R | Restart with the current fighter |
| P1 controls | Move and attack |

**O.** stands for Orochi. The fighter menu blocks P1 inputs while the game runs underneath. Switching fighters resets positions, moves and combos. The script uses save slot 9 in the local copy.

## Troubleshooting

- **Missing file** — Check for `kof2002.zip` and `neogeo.zip` in `emulator\fbneo\ROMs`. Fightcade must also generate the settings and state files listed in `instalar.ps1`.
- **Menu stays closed** — Launch through Iniciar.cmd to load Lua. Click the game window after setup and press Insert or I.
- **No input** — Configure P1 under Map Game Inputs in the local emulator. Keep training shortcuts separate from attack buttons.
- **Setup fails** — Timing depends on the BIOS and settings. Testing used Fightcade FBNeo v0.2.97.44-55. Other versions, clones and modified BIOS files may behave differently. Close the game, rename Offline to keep a backup and reinstall from a working game.
- **Updating** — Close the emulator, replace the project files, keep Offline and run Iniciar.cmd. The launcher refreshes the script on every start.

## Development

Edit `treino.lua` in the project root. It starts a two-player match, saves before fighter initialization and updates P1’s team in emulated memory upon restore. Try switching from Kyo to Iori, check the two colors and select O. Chris. Check health recovery and restart with R.

Independent offline project. The MIT license covers this project's code. ROMs, BIOS files, the emulator and third-party files are excluded. Keep Offline, save states and local files out of contributions.
