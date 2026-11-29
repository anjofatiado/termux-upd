#!/data/data/com.termux/files/usr/bin/bash

# ==========================================================
# Copyright (c) 2026 Kuick Technologies  
#
# Permission is hereby granted, free of charge, to any person
# obtaining a copy of this software and associated documentation
# files (the "Software"), to deal in the Software without
# restriction, including without limitation the rights to use,
# copy, modify, merge, publish, distribute, sublicense, and/or
# sell copies of the Software, and to permit persons to whom
# the Software is furnished to do so, subject to the following
# conditions:
#
# The above copyright notice and this permission notice shall be
# included in all copies or substantial portions of the Software.
#
# THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND.
# ==========================================================

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
CYAN='\033[0;36m'
BOLD='\033[1m'
NC='\033[0m'

if [ ! -d "/data/data/com.termux" ]; then
    echo -e "${RED}Este script só funciona no Termux.${NC}"
    exit 1
fi

clear
echo -e "${CYAN}${BOLD}Preparando o sistema...${NC}"
echo -e "\n${YELLOW}[*] pkg update...${NC}"
pkg update -y
echo -e "\n${YELLOW}[*] pkg upgrade -y...${NC}"
pkg upgrade -y

desenhar_dragao() {
    clear
    case $1 in
        1)
            echo -e "${RED}${BOLD}"
            cat << "EOF"
                     ,     ,
                    /(     )\
                   /  \___/  \
                  |   o   o   |
                  |     ^     |
                   \  \___/  /
                    \_______/
                   /|       |\
                  / |       | \
                 /  |_______|  \
                /   /       \   \
               /___/         \___\
EOF
            echo -e "${NC}"
            ;;
        2)
            echo -e "${RED}${BOLD}"
            cat << "EOF"
                     ,     ,
                    /(     )\
                   /  \___/  \      *
                  |   o   o   |    ( (
                  |     ^     |   ( ( ( >>
                   \  \___/  /     ( (
                    \_______/
                   /|       |\
                  / |       | \
                 /  |_______|  \
                /   /       \   \
               /___/         \___\
EOF
            echo -e "${NC}"
            ;;
        3)
            echo -e "${RED}${BOLD}"
            cat << "EOF"
                     ,     ,
                    /(     )\
                   /  \___/  \        * * *
                  |   o   o   |      ( ( ( ( (
                  |     ^     |     ( ( ( ( ( ( ( >>
                   \  \___/  /       ( ( ( ( ( (
                    \_______/          ( ( ( ( (
                   /|       |\
                  / |       | \
                 /  |_______|  \
                /   /       \   \
               /___/         \___\
EOF
            echo -e "${NC}"
            ;;
        4)
            echo -e "${RED}${BOLD}"
            cat << "EOF"
                     ,     ,
                    /(     )\
                   /  \___/  \          * * * * *
                  |   o   o   |        ( ( ( ( ( ( ( (
                  |     ^     |       ( ( ( ( ( ( ( ( ( ( >>
                   \  \___/  /         ( ( ( ( ( ( ( (
                    \_______/            ( ( ( ( ( ( (
                   /|       |\
                  / |       | \
                 /  |_______|  \
                /   /       \   \
               /___/         \___\
EOF
            echo -e "${NC}"
            ;;
    esac
}

for ciclo in 1 2; do
    for f in 1 2 3 4; do
        desenhar_dragao $f
        sleep 0.35
    done
done

BASICOS=(git wget curl nano vim tree less tar unzip zip gzip bzip2 xz-utils
         rsync openssh ca-certificates gnupg bash-completion man which file
         coreutils findutils util-linux procps)

DEV=(python python-pip nodejs npm clang make cmake golang rust php ruby perl
     lua typescript eslint prettier)

REDE=(nmap net-tools dnsutils whois traceroute openssl tcpdump netcat-openbsd
      macchanger arpspoof curl wget)

SEGURANCA=(hydra sqlmap john hashcat aircrack-ng bettercap ettercap tor
           nikto gobuster)

MULTIMIDIA=(ffmpeg imagemagick mpv yt-dlp sox graphicsmagick exiftool
            mediainfo qpdf pandoc)

EDITORES=(zsh fish tmux screen mc vim emacs neovim)

UTILITARIOS=(jq yq ripgrep fd bat exa lsd fzf ranger htop ncdu ncftp
             zsh-completions)

MONITORAMENTO=(htop neofetch bpytop iftop nethogs iotop bmon)

instalar_grupo() {
    local nome=$1
    shift
    local pacotes=("$@")
    echo -e "\n${CYAN}${BOLD}▶ Instalando: $nome${NC}"
    pkg install -y "${pacotes[@]}"
    if [ $? -eq 0 ]; then
        echo -e "${GREEN}✓ $nome concluído${NC}\n"
    else
        echo -e "${YELLOW}⚠ Alguns pacotes de $nome falharam${NC}\n"
    fi
}

instalar_tudo() {
    instalar_grupo "Básicos"         "${BASICOS[@]}"
    instalar_grupo "Desenvolvimento" "${DEV[@]}"
    instalar_grupo "Rede"            "${REDE[@]}"
    instalar_grupo "Segurança"       "${SEGURANCA[@]}"
    instalar_grupo "Multimídia"      "${MULTIMIDIA[@]}"
    instalar_grupo "Editores"        "${EDITORES[@]}"
    instalar_grupo "Utilitários"     "${UTILITARIOS[@]}"
    instalar_grupo "Monitoramento"   "${MONITORAMENTO[@]}"
}

atualizar_gerenciadores() {
    echo -e "\n${CYAN}${BOLD}▶ Atualizando gerenciadores auxiliares...${NC}"
    command -v pip &> /dev/null && pip install --upgrade pip --quiet
    command -v npm &> /dev/null && npm install -g npm --silent
    command -v gem &> /dev/null && gem update --system --silent
    echo -e "${GREEN}✓ Gerenciadores atualizados${NC}\n"
}

instalar_custom() {
    echo -e "\n${YELLOW}Nome(s) do(s) pacote(s) (separados por espaço):${NC}"
    read -r pacotes
    [ -n "$pacotes" ] && pkg install -y $pacotes
}

limpar_cache() {
    echo -e "\n${YELLOW}[*] Limpando cache...${NC}"
    pkg autoclean -y
    pkg clean -y
    echo -e "${GREEN}✓ Cache limpo${NC}\n"
}

while true; do
    clear
    echo -e "${CYAN}"
    echo "  [1] Instalar TUDO"
    echo "  [2] Básicos"
    echo "  [3] Desenvolvimento"
    echo "  [4] Rede"
    echo "  [5] Segurança / Pentest"
    echo "  [6] Multimídia"
    echo "  [7] Editores / Shells"
    echo "  [8] Utilitários CLI"
    echo "  [9] Monitoramento"
    echo -e "${NC}${YELLOW}"
    echo "  [A] Atualizar gerenciadores (pip/npm/gem)"
    echo "  [C] Instalar pacote específico"
    echo "  [L] Limpar cache"
    echo -e "${NC}${RED}"
    echo "  [R] Repetir animação"
    echo "  [0] Sair"
    echo -e "${NC}"

    read -p "  ➤ Opção: " opt

    case $opt in
        1) instalar_tudo ;;
        2) instalar_grupo "Básicos" "${BASICOS[@]}" ;;
        3) instalar_grupo "Desenvolvimento" "${DEV[@]}" ;;
        4) instalar_grupo "Rede" "${REDE[@]}" ;;
        5) instalar_grupo "Segurança" "${SEGURANCA[@]}" ;;
        6) instalar_grupo "Multimídia" "${MULTIMIDIA[@]}" ;;
        7) instalar_grupo "Editores" "${EDITORES[@]}" ;;
        8) instalar_grupo "Utilitários" "${UTILITARIOS[@]}" ;;
        9) instalar_grupo "Monitoramento" "${MONITORAMENTO[@]}" ;;
        A|a) atualizar_gerenciadores ;;
        C|c) instalar_custom ;;
        L|l) limpar_cache ;;
        R|r)
            for ciclo in 1 2; do
                for f in 1 2 3 4; do
                    desenhar_dragao $f
                    sleep 0.35
                done
            done
            ;;
        0) echo -e "\n${GREEN}Até mais.${NC}"; exit 0 ;;
        *) echo -e "${RED}Opção inválida.${NC}"; sleep 1 ;;
    esac

    echo -e "\n${YELLOW}ENTER para voltar...${NC}"
    read -r
done
