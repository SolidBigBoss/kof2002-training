[Português](README.md) · [English](README.en.md) · [Español](README.es.md)

# KOF 2002 Training

Entrena sin conexión en Fightcade FBNeo para Windows. Pulsa **Insert** durante el combate, elige uno de los 44 luchadores de P1 y confirma con **Enter**. El combate se reinicia en el mismo escenario contra Iori sin pasar por la selección original.

Empiezas con Kyo. Iori se queda quieto, el reloj se mantiene en 60 y P1 dispone de tres barras de poder. La vida se recupera tras una pausa en el combo o cuando queda poca. Un golpe fuerte aún puede provocar un KO. Pulsa **R** para reiniciar.

## Instalación

1. Usa Fightcade 2 con tu propia ROM de The King of Fighters 2002 (NGM-2650) y la BIOS de Neo Geo. Abre el juego sin conexión una vez, configura P1 y cierra el emulador.
2. [Descarga el ZIP](https://github.com/SolidBigBoss/kof2002-training/archive/refs/heads/main.zip) y extráelo en una carpeta con permisos de escritura fuera de Fightcade.
3. Abre **Instalar.cmd**. Primero busca en `D:\Fightcade2`. Si te lo pide, escribe sin comillas la ruta de la carpeta que contiene `emulator`. Para elegir otra instalación manualmente, ejecuta `powershell.exe -NoProfile -ExecutionPolicy Bypass -File .\instalar.ps1 -Fightcade "C:\Fightcade2"` desde la carpeta extraída.
4. Cuando termine, abre **Iniciar.cmd**. Mantén activa la ventana del juego y espera sin pulsar botones. En adelante solo necesitas **Iniciar.cmd**. Fightcade puede permanecer cerrado.

El instalador copia FBNeo, las DLL, la ROM, la BIOS, la configuración del juego y el estado inicial a Offline. La instalación original queda intacta. El sonido empieza desactivado. Para activarlo, elige una frecuencia de muestreo en el menú de sonido de la copia local.

## Controles

| Tecla | Acción |
|---|---|
| Insert o I | Abrir o cerrar el menú de luchadores |
| Flechas | Recorrer la lista o cambiar de columna |
| Enter | Reiniciar con el luchador elegido |
| R | Reiniciar con el luchador actual |
| Controles de P1 | Moverse y atacar |

**O.** indica la versión Orochi. El menú bloquea los controles de P1 mientras el juego sigue en marcha. Cambiar de luchador restablece las posiciones y cancela los golpes y combos en curso. El script usa la ranura de guardado 9 de la copia local.

## Solución de problemas

- **Falta un archivo** — Comprueba que `kof2002.zip` y `neogeo.zip` estén en `emulator\fbneo\ROMs`. Fightcade también debe generar los archivos de configuración y estado que figuran en `instalar.ps1`.
- **El menú no se abre** — Usa Iniciar.cmd para cargar Lua. Una vez terminada la preparación, haz clic en la ventana del juego y pulsa Insert o I.
- **El control no responde** — Configura P1 en Map Game Inputs en la copia local. Evita asignar los atajos de entrenamiento a los ataques.
- **Falla la preparación** — Los tiempos dependen de la BIOS y la configuración. Se probó con Fightcade FBNeo v0.2.97.44-55. Otras versiones, clones o BIOS modificadas pueden alterar la secuencia. Cierra el juego, cambia el nombre de Offline para conservar la copia y vuelve a instalar desde un juego que funcione.
- **Actualización** — Cierra el emulador, sustituye los archivos del proyecto, conserva Offline y abre Iniciar.cmd. El lanzador actualiza el script en cada inicio.

## Desarrollo

Edita `treino.lua` en la raíz del proyecto. El script inicia una partida de dos jugadores, guarda el estado antes de inicializar a los luchadores y actualiza el equipo de P1 en la memoria emulada al restaurarlo. Cambia de Kyo a Iori, comprueba los dos colores y selecciona a O. Chris. Verifica la recuperación de vida y el reinicio con R.

Proyecto independiente para uso sin conexión. La licencia MIT cubre el código de este proyecto. No se distribuyen ROM, BIOS, emulador ni archivos de terceros. Excluye Offline, los estados guardados y los archivos locales de tus contribuciones.
