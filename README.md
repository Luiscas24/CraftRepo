Craft-repo

Craft-repo es un repositorio automatizado de distribución de paquetes multiplataforma para NoteCraft (y futuras aplicaciones del ecosistema abierto Craft).
El objetivo de este proyecto es ofrecer paquetes listos para instalar y firmados criptográficamente para APT (.deb), DNF/YUM (.rpm), Homebrew (macOS) y F-Droid (Android), cerrando la brecha entre las compilaciones oficiales del proyecto y los gestores de paquetes nativos de cada sistema.

¿Por qué existe este repositorio?

Aunque NoteCraft está desarrollado en Rust puro para ofrecer un rendimiento alto y bajo consumo de memoria, sus binarios oficiales vienen compilados exclusivamente con APIs gráficas modernas (wgpu sobre Metal o Vulkan). En equipos con hardware antiguo o de recursos moderados—como Macs Intel de generaciones anteriores, placas ARM (por ejemplo, Amlogic S905X con GPU Mali-450) o tablets Android con GPUs PowerVR—esto provoca fallos al iniciar la aplicación (DeviceLost o errores al crear la superficie gráfica).
CraftRepo resuelve este problema compilando y distribuyendo dos variantes en paralelo:
1. Estándar (notecraft): Configuración original (wgpu) pensada para GPUs modernas.
2. OpenGL / GLES (notecraft-glow): Variante parcheada para usar el backend glow de eframe, habilitando aceleración nativa por hardware en gráficas Intel antiguas, Mali y PowerVR.

Estado actual y hoja de ruta

Este repositorio se encuentra actualmente en fase de estructuración y despliegue inicial:
• [x] Prueba de concepto local: Validación exitosa de los parches de renderizado OpenGL/GLES (glow) en macOS (x86_64 Intel) y Android (aarch64 PowerVR).
• [x] Flujo de sincronización multiplataforma: Comprobación funcional de libretas locales sincronizadas entre escritorio y móvil.
• [ ] Matriz de compilación CI/CD: Automatización de compilaciones multi-arquitectura (amd64 y arm64) mediante GitHub Actions.
• [ ] Firma y despliegue de repositorios: Publicación de repositorios firmados con GPG para APT, DNF, Tap de Homebrew e índice F-Droid en GitHub Pages.
• [ ] Expansión a la suite: Extender el empaquetado automatizado a otras aplicaciones hermanas en Rust (como PubCraft y WordCraft).

Métodos de instalación previstos (Próximamente)

Una vez desplegado el pipeline inicial de CI/CD, los paquetes podrán instalarse directamente desde los gestores nativos de cada sistema:
• Debian / Ubuntu / Linux Mint (APT): sudo apt install notecraft o sudo apt install notecraft-glow
• Fedora / RHEL (DNF): sudo dnf install notecraft o sudo dnf install notecraft-glow
• macOS (Homebrew): brew tap <tu-usuario>/craftrepo && brew install notecraft-glow
• Android (F-Droid): Actualizaciones directas del APK mediante un repositorio F-Droid autohospedado.

Aviso legal

Este es un proyecto comunitario e independiente de empaquetado y distribución; no está afiliado, patrocinado ni respaldado oficialmente por AlienTech Software. ni por ArtCraft Todo el código fuente original pertenece a sus respectivos autores bajo las licencias MIT / Apache-2.0.
