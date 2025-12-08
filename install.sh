#!/bin/bash

#Deteccion de errores: Parar si falla algo 
set -e

echo "INICIANDO DESPLIEGE DE ARCH LINUX NEBUR407"

# 1. Instalar dependencias basicas de compilacion 

echo "[+] Actualizando e instalando base-devel..."
sudo pacman -Syu --noconfirm base-devel git

# 2. Instalar YAY (Si noi existe) para bajar cosas de AUR
if !command -v yay &> /dev/null; then
echo "[+] Instalando YAY"
git clone https://aur.archlinux.org/yay.git
cd yay 
makepkg -si --noconfirm
cd ..
rm -rf yay
fi

# 3. Instalar paquetes oficiales 
echo "[+] Instalando herramientas de seguridad y sistema..."
sudo pacman -S --needed --noconfirm -< pkglist_nativelist.txt

# 4. Instalar paquetes AUR 
echo "[+] Instalar herramientas AUR..."
yay -S --needed --noconfirm -< pkglist_aurlist.txt

# 5. Instalar ZSH
echo "[+] Configurando ZSH... "
cp config/zsh/.zshrc ~/.zshrc

# 6. Restaurar Wallpapers
echo "[+] Copiando fondos de pantalla..."
mkdir -p ~/Pictures/Wallpapers
cp assets/* ~/Pictures/Wallpapers

# 7. Restaurar KDE 
echo "[+] REstaurando el entorno de kde..."
yay -S --noconfirm konsave 
# Importar perfil
konsave -i config/kde/my-profile.knsv
# Aplicar perfil
konsave -a my-profile

echo "Instalacion Completada
"
