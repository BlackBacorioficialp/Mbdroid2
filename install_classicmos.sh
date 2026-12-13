#!/data/data/com.termux/files/usr/bin/bash

# Cores para o terminal
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
CYAN='\033[0;36m'
NC='\033[0m'

echo -e "${CYAN}=================================================${NC}"
echo -e "${CYAN}      CLASSIC MOS - INSTALADOR E LAUNCHER         ${NC}"
echo -e "${CYAN}=================================================${NC}"

# 1. Instalar todas as dependências (incluindo Termux:X11)
echo -e "${YELLOW}[1/4] Instalando dependências (Termux:X11, QEMU, etc)...${NC}"
pkg update -y && pkg upgrade -y
pkg install x11-repo -y
pkg install termux-x11-nightly xorg-server qemu-system-i386 qemu-utils wget tar -y

# 2. Baixar o pacote de assets do seu GitHub
echo -e "${YELLOW}[2/4] Baixando arquivos do Classic MOS do GitHub...${NC}"
URL="https://raw.githubusercontent.com/BlackBacorioficialp/Mbdroid2/main/classicmos_assets.tar.gz"
wget -q --show-progress "$URL" -O /tmp/classicmos_assets.tar.gz

# 3. Extrair e configurar permissões
echo -e "${YELLOW}[3/4] Extraindo e configurando...${NC}"
tar -xzf /tmp/classicmos_assets.tar.gz -C $HOME/
chmod +x $HOME/ClassicMOS_Project/scripts/launcher.sh
chmod +x $HOME/ClassicMOS_Project/assets_86/dosbox-x
chmod +x $HOME/ClassicMOS_Project/assets_68/qemu-system-i386

# 4. Iniciar o Classic MOS automaticamente
echo -e "${YELLOW}[4/4] Iniciando Classic MOS...${NC}"
echo -e "${GREEN}Lembre-se: instale o APK do Termux:X11 se ainda não o fez.${NC}"
cd $HOME/ClassicMOS_Project/scripts
./launcher.sh
