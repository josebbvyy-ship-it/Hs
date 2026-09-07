#!/data/data/com.termux/files/usr/bin/bash

# =========================
# SOM
# =========================
som() {
    echo -ne "\a"
}

# =========================
# CORES
# =========================
VERMELHO='\033[1;31m'
VERDE='\033[1;32m'
RESET='\033[0m'

# =========================
# INTRO
# =========================
intro() {
    clear
    echo -e "${VERMELHO}"

    som
    echo "SISTEMA DE CARREGAMENTO..."
    sleep 1

    clear
    cat << "EOF"
███████╗██╗   ██╗███████╗███████╗   ██╗  ██╗████████╗███████╗
██╔════╝╚██╗ ██╔╝╚══███╔╝╚══███╔╝   ╚██╗██╔╝╚══██╔══╝██╔════╝
█████╗   ╚████╔╝   ███╔╝   ███╔╝     ╚███╔╝    ██║   ███████╗
██╔══╝    ╚██╔╝   ███╔╝   ███╔╝      ██╔██╗    ██║   ╚════██║
███████╗   ██║   ███████╗███████╗   ██╔╝ ██╗   ██║   ███████║
╚══════╝   ╚═╝   ╚══════╝╚══════╝   ╚═╝  ╚═╝   ╚═╝   ╚══════╝
Fim do jogo
EOF

    echo -e "${RESET}"

    sleep 1

    for i in 3 2 1; do
        som
        echo "A partir de $i..."
        sleep 0.7
    done

    clear
}

# =========================
# BARRA DE CARREGAMENTO
# =========================
carregando() {
    clear
    echo -e "${VERMELHO}"
    echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
    echo "SISTEMA DE INICIALIZAÇÃO"
    echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
    echo -e "${RESET}"

    sleep 1

    echo "[🔎] Procurando porta..."
    sleep 2

    echo "[✅] Porta encontrada e conectada."
    sleep 1

    IP="$((RANDOM % 223 + 1)).$((RANDOM % 256)).$((RANDOM % 256)).$((RANDOM % 256))"

    echo "[🌐] IP: [$IP]"
    sleep 2

    echo "[✅] Servidor conectado!! Pronto para usar."
    sleep 2

    clear
}

# =========================
# SISTEMA DE CHAVES
# =========================
KEY_CORRETA="key-eyzzxits"
ARQ_KEY="$HOME/.sistema_key"

verificar_chave() {
    if [ -f "$ARQ_KEY" ]; then
        SALVA=$(cat "$ARQ_KEY")

        if [ "$SALVA" = "$KEY_CORRETA" ]; then
            echo "✔ Acesso concedido"
            sleep 1
            carregando
            return
        fi
    fi

    clear

    echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
    echo " Serviço EYZZ XITS"
    echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
    echo ""

    tentativas=3

    while [ $tentativas -gt 0 ]; do
        som
        echo -ne "Digite a CHAVE: "
        read key

        if [ "$key" = "$KEY_CORRETA" ]; then
            echo "$KEY_CORRETA" > "$ARQ_KEY"
            echo ""
            echo -e "${VERDE}✔ Chave correta!${RESET}"
            sleep 1
            carregando
            return
        else
            tentativas=$((tentativas - 1))
            echo -e "${VERMELHO}❌ CHAVE inválida!${RESET}"
            echo "Tentativas restantes: $tentativas"
            sleep 1
        fi
    done

    echo ""
    echo "⛔ SISTEMA BLOQUEADO"
    exit
}

# =========================
# ATIVAÇÃO
# =========================
ativar() {
    som

    echo ""
    echo "🔄 Ativando $1..."
    sleep 2

    echo ""
    echo "■■□□□□□□□□ 20%"
    sleep 0.5

    echo "■■■■□□□□□□ 40%"
    sleep 0.5

    echo "■■■■■■□□□□ 60%"
    sleep 0.5

    echo "■■■■■■■■□□ 80%"
    sleep 0.5

    echo "■■■■■■■■■■ 100%"
    sleep 1

    som

    echo ""
    echo -e "${VERDE}✅ $1 ativado com sucesso !!${RESET}"

    echo ""
    echo "🎮 Abra o jogo"
    echo ""

    sleep 3
}

# =========================
# MENU PRINCIPAL
# =========================
menu_principal() {
    while true; do
        clear

        echo -e "${VERMELHO}"
        echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
        echo "Menu Principal"
        echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
        echo -e "${RESET}"

        echo ""
        echo " [1] Free Fire Max"
        echo " [2] Free Fire Normal"
        echo " [3] Sair"
        echo ""

        read -p "Selecione a opção: " opcao

        case $opcao in
            1)
                echo ""
                echo "[✅] Free Fire Max encontrado com sucesso..."
                sleep 2
                menu
                ;;
            2)
                echo ""
                echo "[✅] Free Fire Normal encontrado com sucesso..."
                sleep 2
                menu
                ;;
            3)
                exit
                ;;
            *)
                echo "Opção inválida!"
                sleep 1
                ;;
        esac
    done
}

# =========================
# MENU DE OPÇÕES
# =========================
menu() {
    while true; do
        clear

        echo -e "${VERMELHO}"
        echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
        echo " Serviço EYZZ XITS"
        echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
        echo -e "${RESET}"

        echo ""
        echo " [1] Precisão de Mira"
        echo " [2] Assistência de Mira"
        echo " [3] Estabilizador de Mira"
        echo " [4] Aumento de FPS"
        echo " [5] Otimização de Dispositivo"
        echo " [6] Bypass"

        echo ""
        echo -ne "Selecione uma opção: "
        read opcao

        case $opcao in
            1)
                ativar "Precisão de Mira"
                ;;
            2)
                ativar "Assistência de Mira"
                ;;
            3)
                ativar "Estabilizador de Mira"
                ;;
            4)
                ativar "Aumento de FPS"
                ;;
            5)
                ativar "Otimização de Dispositivo"
                ;;
            6)
                clear
                echo -e "${VERDE}✅ Bypass ativo!${RESET}"
                sleep 2
                exit
                ;;
            *)
                echo ""
                echo "❌ Opção inválida"
                sleep 1
                ;;
        esac
    done
}

# =========================
# INÍCIO
# =========================
intro
verificar_chave
menu_principal
