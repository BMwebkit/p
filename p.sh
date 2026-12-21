#!/usr/bin/env bash
set -e

echo "=== 1. Comprobando binarios ==="
for bin in bspwm sxhkd; do
    if ! command -v "$bin" >/dev/null 2>&1; then
        echo "Falta $bin. Instalando..."
        sudo apt update && sudo apt install -y bspwm sxhkd
        break
    fi
done

echo "=== 2. Preparando ~/.config/bspwm y ~/.config/sxhkd ==="
mkdir -p ~/.config/bspwm ~/.config/sxhkd

if [ ! -f ~/.config/bspwm/bspwmrc ]; then
    cp /usr/share/doc/bspwm/examples/bspwmrc ~/.config/bspwm/
fi
if [ ! -f ~/.config/sxhkd/sxhkdrc ]; then
    cp /usr/share/doc/bspwm/examples/sxhkdrc ~/.config/sxhkd/
fi

chmod +x ~/.config/bspwm/bspwmrc

# Asegurar que bspwmrc lanza sxhkd si no está ya añadido
if ! grep -q "sxhkd" ~/.config/bspwm/bspwmrc; then
    echo -e "\npgrep -x sxhkd > /dev/null || sxhkd &" >> ~/.config/bspwm/bspwmrc
fi

echo "=== 3. Configurando ~/.xinitrc ==="
if [ -f ~/.xinitrc ]; then
    cp ~/.xinitrc ~/.xinitrc.bak
fi
cat > ~/.xinitrc << 'EOF'
#!/bin/sh
pgrep -x sxhkd > /dev/null || sxhkd &
exec bspwm
EOF
chmod +x ~/.xinitrc

echo "=== 4. Verificando sesión gráfica en /usr/share/xsessions ==="
if [ ! -f /usr/share/xsessions/bspwm.desktop ]; then
    sudo tee /usr/share/xsessions/bspwm.desktop > /dev/null << 'EOF'
[Desktop Entry]
Name=bspwm
Comment=Binary space partitioning window manager
Exec=bspwm
Type=Application
EOF
fi

echo "=== Listo ==="
echo "Si entras por consola: ejecuta 'startx'"
echo "Si usas pantalla de login gráfica: cierra sesión y elige 'bspwm'"
