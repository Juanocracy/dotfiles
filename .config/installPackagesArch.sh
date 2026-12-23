#!/bin/bash
#
# Instala las apps y servicios de mi Arch.
#
#   ./installPackagesArch.sh           instala todo
#   ./installPackagesArch.sh --check   solo muestra qué falta, no cambia nada
#
# CÓMO FUNCIONA
#   1. Activa multilib y actualiza el sistema.
#   2. Instala yay si falta.
#   3. Instala los paquetes, grupo por grupo.
#   4. Configura npm, zsh y Neovim.
#   5. Activa los servicios.
#   6. Muestra un resumen con lo que falló.
#
# Se puede ejecutar varias veces: salta lo que ya está instalado.
# Si un paquete falla, sigue con los demás y lo lista al final.
# No desinstala nada.
#
# CÓMO EDITARLO
#   Agregar una app:   escribe su nombre en una línea dentro de un grupo.
#   Dejar de usarla:   ponle # al inicio de la línea.
#   Volver a usarla:   quítale el #.
#
# EN UNA INSTALACIÓN NUEVA
#   Arch ya debe estar instalado, arrancando y con internet.
#   Clona primero tus dotfiles y después ejecuta este script; al revés,
#   LazyVim crea ~/.config/nvim y puede chocar con tu configuración.

# -u: error si se usa una variable que no existe.
# pipefail: un comando con | falla si falla cualquiera de sus partes.
# No uso -e porque detendría el script en el primer error.
set -uo pipefail

# ------------------------------------------------------------------ Paquetes
# No importa si vienen de los repos oficiales o de AUR: yay resuelve ambos.

# Va primero para que pacman no elija otros proveedores por su cuenta
# (por ejemplo, el driver de NVIDIA al instalar Steam).
base=(
  linux-headers       # Cabeceras del kernel; las necesita VirtualBox (DKMS)
  amd-ucode           # Correcciones de seguridad y estabilidad del procesador AMD
  linux-firmware      # Firmware para Wi-Fi, Bluetooth, gráfica y más
  sof-firmware        # Audio y micrófono integrados en muchos portátiles
  vulkan-radeon       # Driver Vulkan para gráficas AMD
  lib32-vulkan-radeon # Lo mismo en 32 bits, para Steam
  nodejs-lts-krypton  # Node.js 24, versión de soporte largo
  jdk-openjdk         # Java: compilar y ejecutar programas

  # Sin usar
  #rtw89-dkms-git # Driver Wi-Fi Realtek; ya no lo tienes instalado
)

sistema=(
  networkmanager         # Maneja la red; incluye nmtui y nmcli
  network-manager-applet # Ícono de red en la barra
  networkmanager-openvpn # Conexiones OpenVPN en NetworkManager
  wireless_tools         # Herramientas Wi-Fi antiguas (iwconfig)
  bluez                  # Servicio de Bluetooth
  bluez-tools            # Herramientas extra de Bluetooth para la terminal
  bluez-utils            # bluetoothctl, para manejar Bluetooth en la terminal
  blueman                # Interfaz gráfica de Bluetooth
  pipewire               # Servidor de audio y video
  pipewire-alsa          # Audio de apps que usan ALSA
  pipewire-pulse         # Audio de apps que usan PulseAudio
  gst-plugin-pipewire    # Conecta GStreamer con PipeWire
  gst-plugins-good       # Formatos de audio y video para GStreamer
  wireplumber            # Decide qué dispositivos de audio usa PipeWire
  pavucontrol            # Control de volumen por app y dispositivo
  brightnessctl          # Cambiar el brillo de la pantalla
  geoclue                # Geolocalización, por ejemplo para Zen Browser
  ly                     # Pantalla de inicio de sesión
  tlp                    # Ahorro de batería
  tlp-rdw                # Apaga o enciende Wi-Fi y Bluetooth según la conexión
  thinkfan               # Ventilador del ThinkPad; configura antes /etc/thinkfan.yaml
  powertop               # Ver qué consume batería
  acpi_call              # Funciones de batería en algunos ThinkPad
  zram-generator         # Memoria de intercambio comprimida en la RAM
  os-prober              # Detecta otros sistemas para el menú de GRUB
  ntfs-3g                # Leer y escribir particiones de Windows
  dosfstools             # Formatear y reparar FAT (USB y partición EFI)
  udftools               # Discos y memorias en formato UDF
  gvfs-gphoto2           # Ver las fotos de una cámara conectada por USB
  downgrade              # Volver a una versión anterior de un paquete
  reflector              # Elige los servidores más rápidos para pacman
  pacman-contrib         # Ver actualizaciones (checkupdates) y limpiar caché (paccache)
  openmouse-desktop-bin  # Configurar mouse y teclados de varias marcas
  ethtool                # Ver y ajustar la red por cable
  libinput-tools         # Diagnosticar touchpad, mouse y teclado
  clinfo                 # Ver si OpenCL funciona
  mesa-utils             # Probar OpenGL (glxinfo, glxgears)
  vulkan-tools           # Probar Vulkan (vulkaninfo, vkcube)

  # Sin usar
  #impala                # Wi-Fi en la terminal; necesita iwd
  #iwd                   # Choca con NetworkManager, que es el que usas
  #dhcpcd                # NetworkManager ya obtiene la IP
  #auto-cpufreq          # Choca con TLP
  #power-profiles-daemon # Choca con TLP
  #piavpn-bin            # VPN de PIA; si la activas, activa también su servicio abajo
  #sddm                  # Usas Ly
  #kmscon                # Consola de texto (tty) con mejores fuentes y colores
  #gvfs-mtp              # Ver los archivos de un celular Android conectado por USB
  #piper                 # Configurar mouse Logitech y otros; no figura tu Redragon
)

escritorio=(
  # Hyprland
  hyprland                    # Compositor: maneja ventanas y espacios de trabajo
  grimblast-git               # Capturas de pantalla; lo usa el plugin de Dux
  xdg-desktop-portal-hyprland # Compartir pantalla
  xdg-desktop-portal-gtk      # Ventanas de abrir y guardar archivos
  uwsm                        # Inicia Hyprland con systemd

  # Dux Modular Shell
  dux-shell   # Barra, lanzador, notificaciones, bloqueo y ajustes
  dux-icons   # Íconos de Dux
  dsearch-bin # Búsqueda rápida de archivos para Dux
  matugen     # Genera los colores del tema a partir del fondo

  # Utilidades
  luciole      # Explorador de archivos
  cliphist     # Historial del portapapeles
  wl-clipboard # Copiar y pegar desde la terminal (wl-copy, wl-paste)
  emote        # Selector de emojis

  # Temas y cursores
  candy-icons-git     # Íconos de colores
  arc-gtk-theme       # Tema para apps GTK
  materia-gtk-theme   # Tema Material para apps GTK
  bibata-cursor-theme # Cursor Bibata
  apple_cursor        # Cursor estilo macOS

  # Sin usar
  #ags-hyprpanel-git        # Lo reemplaza Dux
  #waybar                   # Lo reemplaza Dux
  #swaync                   # Lo reemplaza Dux
  #wlogout                  # Lo reemplaza Dux
  #swaylock                 # Pantalla de bloqueo; Dux ya la trae
  #wlsunset                 # Luz cálida de noche; Dux ya la trae. wlsunset -s 18:00 -S 8:30 -t 2500 -T 4000
  #thunar                   # Lo reemplaza Luciole
  #nautilus                 # Lo reemplaza Luciole
  #dolphin                  # Lo reemplaza Luciole
  #xdg-desktop-portal-wlr   # Hyprland ya usa su propio portal
  #hyprpaper                # Fondo de pantalla; Dux ya lo hace
  #hypridle                 # Bloquea o suspende por inactividad; Dux ya lo hace
  #hyprlock                 # Pantalla de bloqueo; Dux ya la trae
  #hyprsunset               # Luz cálida de noche; Dux ya la trae
  #hyprshot                 # Capturas de pantalla; tienes grimblast
  #awww                     # Fondos de pantalla animados (antes swww); Dux pone los fondos
  #wofi                     # Lanzador de apps; Dux trae el suyo
  #wev                      # Muestra el nombre de cada tecla; útil al crear binds
  #niri                     # Otro compositor, alternativa a Hyprland
  #fuzzel                   # Lanzador de apps que usabas en niri
  #xdg-desktop-portal-gnome # Capturas y compartir pantalla en niri
  #xwayland-satellite       # Apps de X11 en niri; Hyprland ya las maneja
)

fuentes=(
  noto-fonts              # Fuente base; cubre muchos idiomas
  noto-fonts-cjk          # Chino, japonés y coreano
  noto-fonts-emoji        # Emojis a color
  noto-fonts-extra        # Más grosores y variantes de Noto
  ttf-cascadia-code       # Fuente para programar, de Microsoft
  ttf-jetbrains-mono-nerd # Fuente para programar, con íconos
  ttf-ms-fonts            # Arial, Times New Roman y otras de Microsoft
  ttf-caladea             # Reemplazo libre de Cambria
  woff2-font-awesome      # Íconos Font Awesome (antes ttf-font-awesome)
  awesome-terminal-fonts  # Íconos para la terminal
  otf-san-francisco       # Fuente San Francisco, de Apple

  # Sin usar
  #otf-apple-fonts # Ya no la tienes instalada
  #nerd-fonts-git  # Son todas las Nerd Fonts; pesa mucho
)

terminal=(
  kitty       # Emulador de terminal
  zsh         # Shell
  starship    # Prompt con información de git, Node, hora, etc.
  zellij      # Paneles, pestañas y sesiones en la terminal
  tmux        # Lo mismo que Zellij, más clásico
  neovim      # Editor de texto
  lazygit     # Interfaz de git en la terminal
  fzf         # Buscador interactivo
  fd          # Buscar archivos por nombre
  lf          # Explorador de archivos en la terminal
  less        # Leer textos largos por páginas
  man-db      # Manuales de los comandos (man)
  pkgtop      # Ver paquetes instalados y su tamaño
  ripgrep     # Buscar texto dentro de archivos (rg)
  btop        # Monitor de CPU, memoria y procesos
  fastfetch   # Muestra información del sistema
  tealdeer    # Ejemplos cortos de comandos (tldr)
  rsync       # Copiar y sincronizar archivos
  unzip       # Descomprimir .zip
  unrar       # Descomprimir .rar
  nmap        # Escanear equipos y puertos de la red
  cava        # Visualizador de audio
  cmatrix-git # Efecto Matrix; esta versión permite transparencia
  lavat-git   # Lámpara de lava
  pipes.sh    # Tuberías animadas
)

desarrollo=(
  git                            # Control de versiones
  npm                            # Paquetes de Node.js
  pnpm                           # Como npm, más rápido y ocupa menos disco
  nvm                            # Cambiar entre versiones de Node.js
  go                             # Lenguaje Go
  dotnet-sdk                     # Desarrollo en C# y .NET
  doxygen                        # Genera documentación a partir del código
  docker                         # Contenedores
  ollama                         # Modelos de IA en tu equipo
  visual-studio-code-bin         # Editor VS Code
  intellij-idea-ultimate-edition # IDE para Java y Kotlin
  webstorm                       # IDE para JavaScript y TypeScript
  rider                          # IDE para C# y .NET
  virtualbox-host-dkms           # Módulos del kernel para VirtualBox
  virtualbox                     # Máquinas virtuales
  vmware-workstation             # Máquinas virtuales de VMware

  # Sin usar
  #php           # Lenguaje PHP
  #apache        # Servidor web
  #php-apache    # Ejecutar PHP en Apache
  #rust          # Lenguaje Rust
  #cmake         # Preparar la compilación de proyectos en C y C++
  #python-poetry # Dependencias de proyectos en Python
  #python2       # Python 2, sin soporte
)

apps=(
  zen-browser-bin             # Navegador basado en Firefox
  thunderbird                 # Correo
  discord                     # Chat y voz
  teams-for-linux             # Microsoft Teams (cliente no oficial)
  obsidian                    # Notas en Markdown
  notion-app-electron         # Notion como app de escritorio
  onlyoffice-bin              # Oficina, muy compatible con Word y Excel
  libreoffice-fresh           # Oficina libre
  calibre-bin                 # Biblioteca y conversor de libros electrónicos
  gwenview                    # Visor de imágenes
  ark                         # Abrir y crear archivos comprimidos
  filelight                   # Ver qué ocupa espacio en el disco
  qbittorrent                 # Descargar torrents
  nicotine-plus-cigorette-git # Compartir música en la red Soulseek

  # Sin usar
  #vesktop                   # Usas discord
  #microsoft-edge-stable-bin # Usas Zen
  #epy-ereader-gt            # Leer epub en la terminal
  #tor                       # Red anónima Tor
  #torsocks                  # Pasar otros programas por Tor
  #parsec-bin                # Escritorio remoto, pensado para jugar a distancia
)

multimedia=(
  vlc                 # Reproductor de video
  mpv                 # Reproductor de video ligero
  stremio-linux-shell # Ver películas y series
  spotify-adblock     # Bloquea anuncios de Spotify; instala también Spotify
  pear-desktop        # YouTube Music como app de escritorio
  obs-studio          # Grabar y transmitir la pantalla
  gimp                # Editar imágenes
  krita               # Dibujo digital
  darktable           # Revelar y editar fotos RAW
  kdenlive            # Editor de video
  davinci-resolve     # Editor de video y color profesional
  opencl-mesa         # OpenCL con Mesa: cálculo en la gráfica
  rocm-opencl-runtime # OpenCL de AMD, para DaVinci Resolve
  audacity            # Grabar y editar audio
  spek                # Ver el espectro de un audio (calidad real)
  lmms                # Crear música
  ardour              # Grabar y mezclar música (DAW)

  # Sin usar
  #tracktion-waveform # Ya no lo tienes instalado
)

juegos=(
  steam                     # Tienda y lanzador de juegos
  gamescope                 # Mejora la ventana de los juegos; ejemplo en las notas del final
  proton-ge-custom-bin      # Proton modificado, para más juegos de Windows
  heroic-games-launcher-git # Juegos de Epic, GOG y Amazon
  modrinth-app              # Minecraft con mods
  eden                      # Emulador de Nintendo Switch
)

# LaTeX, también para verlo dentro de Neovim
latex=(
  imagemagick              # Convertir imágenes; muestra imágenes en Neovim
  texlive-basic            # Base de TeX Live
  texlive-bibtexextra      # Estilos de bibliografía
  texlive-binextra         # Herramientas extra, como latexmk
  texlive-context          # Formato ConTeXt
  texlive-fontsextra       # Muchas fuentes adicionales
  texlive-fontsrecommended # Fuentes recomendadas
  texlive-fontutils        # Herramientas para fuentes
  texlive-formatsextra     # Formatos TeX adicionales
  texlive-games            # Ajedrez, crucigramas y otros juegos
  texlive-humanities       # Humanidades: lingüística, teatro, etc.
  texlive-latex            # LaTeX básico
  texlive-latexextra       # Muchos paquetes adicionales de LaTeX
  texlive-latexrecommended # Paquetes recomendados de LaTeX
  texlive-luatex           # Motor LuaTeX
  texlive-mathscience      # Matemáticas y ciencias
  texlive-metapost         # Dibujos con MetaPost
  texlive-music            # Partituras
  texlive-pictures         # Gráficos y diagramas (TikZ)
  texlive-plaingeneric     # Paquetes para TeX simple
  texlive-pstricks         # Dibujos con PostScript
  texlive-publishers       # Plantillas de revistas y universidades
  texlive-xetex            # Motor XeTeX, usa las fuentes del sistema
)

# Orden en que se instalan. Si creas un grupo nuevo, agrega su nombre aquí.
# Para saltarte un grupo entero, quita su nombre de esta línea.
grupos=(base sistema escritorio fuentes terminal desarrollo apps multimedia juegos latex)

# ----------------------------------------------------------------- Funciones

# Aquí se va guardando lo que falla, para el resumen final.
fallos=()

# Mensajes de color: azul para cada etapa, amarillo para avisos.
titulo() { printf '\n\033[1;34m==> %s\033[0m\n' "$*"; }
aviso() { printf '\033[1;33m[!] %s\033[0m\n' "$*"; }

# Ejecuta un comando y, si falla, lo anota sin detener el script.
intentar() {
  local nombre=$1
  shift
  "$@" || {
    aviso "Falló: $nombre"
    fallos+=("$nombre")
  }
}

# Instala un grupo. Recibe su nombre, por ejemplo: instalar_grupo juegos
instalar_grupo() {
  local -n paquetes=$1 # "paquetes" pasa a ser la lista con ese nombre
  local faltan pkg
  # pacman -T devuelve solo los paquetes que no están instalados.
  mapfile -t faltan < <(pacman -T "${paquetes[@]}")

  titulo "$1: faltan ${#faltan[@]} de ${#paquetes[@]}"
  ((${#faltan[@]})) || return 0

  if ((solo_revisar)); then
    printf '  %s\n' "${faltan[@]}"
    return 0
  fi

  # Primero todos juntos (rápido). Si algo falla, uno por uno.
  #   --needed     no reinstala lo que ya está
  #   --noconfirm  no pregunta
  #   --sudoloop   mantiene activo sudo en compilaciones largas
  yay -S --needed --noconfirm --sudoloop "${faltan[@]}" && return 0
  aviso "El grupo $1 falló; probando paquete por paquete"
  for pkg in "${faltan[@]}"; do
    intentar "$pkg" yay -S --needed --noconfirm --sudoloop "$pkg"
  done
}

# Clona un repositorio solo si la carpeta no existe.
clonar() {
  [[ -d $2 ]] || intentar "clonar $1" git clone --depth 1 "$1" "$2"
}

# ----------------------------------------------------------------- Ejecución

# Lee la opción con la que se llamó al script.
solo_revisar=0
case ${1:-} in
"") ;;
--check) solo_revisar=1 ;;
*)
  echo "Uso: $0 [--check]"
  exit 1
  ;;
esac

# yay no debe ejecutarse como root; el script pide sudo cuando lo necesita.
if ((EUID == 0)); then
  echo "Ejecútalo con tu usuario normal, sin sudo."
  exit 1
fi

# Con --check muestra lo que falta y termina aquí.
if ((solo_revisar)); then
  for g in "${grupos[@]}"; do instalar_grupo "$g"; done
  exit 0
fi

titulo "Activando multilib (necesario para Steam)"
# Quita el # de la sección [multilib] en pacman.conf.
if ! grep -q '^\[multilib\]' /etc/pacman.conf; then
  sudo sed -i '/^#\[multilib\]/,/^#Include/ s/^#//' /etc/pacman.conf
fi

titulo "Actualizando el sistema"
sudo pacman -Syu --noconfirm || exit 1
sudo pacman -S --needed --noconfirm base-devel git || exit 1

if ! command -v yay >/dev/null; then
  titulo "Instalando yay"
  tmp=$(mktemp -d)
  git clone https://aur.archlinux.org/yay.git "$tmp/yay" &&
    (cd "$tmp/yay" && makepkg -si --noconfirm) || exit 1
  rm -rf "$tmp"
fi

for g in "${grupos[@]}"; do instalar_grupo "$g"; done

titulo "Herramientas de npm para Neovim"
# Para ver LaTeX y diagramas Mermaid. Después, dentro de nvim: :TSInstall latex
intentar "tree-sitter-cli y mermaid-cli" \
  sudo npm install -g tree-sitter-cli @mermaid-js/mermaid-cli

titulo "Zsh"
# Conserva tu .zshrc y no abre una shell nueva a mitad del script.
# Al clonar los dotfiles, git deja esta carpeta vacía; así no se instalaría.
rmdir ~/.oh-my-zsh 2>/dev/null
if [[ ! -d ~/.oh-my-zsh ]]; then
  if instalador=$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh); then
    intentar "oh-my-zsh" env RUNZSH=no CHSH=no KEEP_ZSHRC=yes sh -c "$instalador"
  else
    aviso "No se pudo descargar oh-my-zsh"
    fallos+=("oh-my-zsh")
  fi
fi
if [[ -d ~/.oh-my-zsh ]]; then
  clonar https://github.com/zsh-users/zsh-autosuggestions ~/.oh-my-zsh/custom/plugins/zsh-autosuggestions
  clonar https://github.com/zsh-users/zsh-syntax-highlighting ~/.oh-my-zsh/custom/plugins/zsh-syntax-highlighting
fi
if command -v zsh >/dev/null && [[ $(getent passwd "$USER" | cut -d: -f7) != */zsh ]]; then
  intentar "cambiar la shell a zsh" sudo chsh -s "$(command -v zsh)" "$USER"
fi

titulo "Neovim"
# Instala LazyVim solo si no tienes ya una configuración.
if [[ -e ~/.config/nvim ]]; then
  echo "Ya tienes configuración en ~/.config/nvim; no la toco."
elif git clone https://github.com/LazyVim/starter ~/.config/nvim; then
  rm -rf ~/.config/nvim/.git
else
  fallos+=("LazyVim")
fi

titulo "Servicios"
# enable: arranca con el sistema. --now: también arranca ahora mismo.
for s in NetworkManager bluetooth docker tlp; do
  intentar "servicio $s" sudo systemctl enable --now "$s.service"
done
# Si vuelves a usar la VPN de PIA:
# sudo systemctl enable --now piavpn.service

# Ly solo se activa si no hay otro display manager. Arranca al reiniciar.
if [[ ! -e /etc/systemd/system/display-manager.service ]] &&
  ! grep -q '^ly' < <(systemctl list-unit-files --state=enabled 2>/dev/null); then
  intentar "servicio ly" sudo systemctl enable ly@tty2.service
  intentar "desactivar getty@tty2" sudo systemctl disable getty@tty2.service
fi

titulo "Resumen"
if ((${#fallos[@]})); then
  aviso "Terminó con ${#fallos[@]} fallo(s):"
  printf '  - %s\n' "${fallos[@]}"
  exit 1
fi
echo "Todo listo. Reinicia para aplicar los cambios."

# ------------------------------------------------------------ Notas manuales
# El script no hace nada de esto; son recordatorios.
#
# Tema, íconos y cursor, en /etc/environment:
#   GTK_THEME=Arc-Dark
#   ICON_THEME=candy-icons
#   XCURSOR_THEME=Bibata-Modern-Classic
#   XCURSOR_SIZE=16
# El cursor global se cambia en "Inherits", en uno de estos archivos:
#   /usr/share/icons/default/index.theme
#   ~/.icons/default/index.theme
#
# Que GRUB detecte Windows u otros sistemas, en /etc/default/grub:
#   GRUB_DISABLE_OS_PROBER=false
# y después:
#   sudo grub-mkconfig -o /boot/grub/grub.cfg
#
# Mover archivos con rsync, borrando los originales al terminar:
#   rsync -av --remove-source-files /ruta/origen/ /ruta/destino/
#
# Abrir un juego de Steam con gamescope, en sus opciones de lanzamiento:
#   gamescope -W 1920 -H 1080 -r 60 --expose-wayland -- %command%
