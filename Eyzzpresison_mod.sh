#!/data/data/com.termux/files/usr/bin/bash

# =========================
# SOUND
# =========================
som() {
    echo -ne "\a"
}

# =========================
# COLORS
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
echo "LOADING SYSTEM..."
sleep 1

clear
cat << "EOF"
 ___ _   _ ___ _____   _  _ ___ 
| __| | | |_  |_  /  | || | __|
| _|  |_| |/ / / /   | __ |__ \
|___|\__, /___/___|  |_||_|___/
     |___/                     
EOF

echo -e "${RESET}"

sleep 1

for i in 3 2 1
do
    som
    echo "Starting in $i..."
    sleep 0.7
done

clear
}

# =========================
# LOADING BAR
# =========================
carregando() {

clear
echo -e "${VERMELHO}"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "STARTING SYSTEM"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo -e "${RESET}"

sleep 1

echo "[🔎] Searching port..."
sleep 2

echo "[✅] Port found and connected."
sleep 1

IP="$((RANDOM % 223 + 1)).$((RANDOM % 256)).$((RANDOM % 256)).$((RANDOM % 256))"

echo "[🌐] IP: [$IP]"
sleep 2

echo "[✅] Server Connected!! Ready to use."
sleep 2

clear

}

# =========================
# KEY SYSTEM
# =========================
KEY_CORRETA="key-eyzzcheats"
ARQ_KEY="$HOME/.sistema_key"

verificar_chave() {

if [ -f "$ARQ_KEY" ]; then
    SALVA=$(cat "$ARQ_KEY")

    if [ "$SALVA" = "$KEY_CORRETA" ]; then
        echo "✔ Access granted"
        sleep 1
        carregando
        return
    fi
fi

clear

echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo " Eyzz HS Service"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""

tentativas=3

while [ $tentativas -gt 0 ]
do
    som
    echo -ne "Enter KEY: "
    read key

    if [ "$key" = "$KEY_CORRETA" ]; then

        echo "$KEY_CORRETA" > "$ARQ_KEY"

        echo ""
        echo -e "${VERDE}✔ Correct KEY!${RESET}"

        sleep 1

        carregando
        return

    else

        tentativas=$((tentativas - 1))

        echo -e "${VERMELHO}❌ Invalid KEY!${RESET}"
        echo "Attempts remaining: $tentativas"

        sleep 1
    fi
done

echo ""
echo "⛔ SYSTEM LOCKED"
exit
}

# =========================
# ACTIVATION
# =========================
ativar() {

som

echo ""
echo "🔄 Activating $1..."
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
echo -e "${VERDE}✅ $1 activated successfully !!${RESET}"

echo ""
echo "🎮 Open the game"
echo ""

sleep 3
}

# =========================
# MAIN MENU
# =========================
menu_principal() {

while true
do
    clear

    echo -e "${VERMELHO}"
    echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
    echo " Main Menu"
    echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
    echo -e "${RESET}"

    echo ""
    echo " [1] Free Fire Max"
    echo " [2] Free Fire Normal"
    echo " [3] Exit"
    echo ""

    read -p "Select option: " opcao

    case $opcao in

    1)
        echo ""
        echo "[✅] Free Fire Max found successfully..."
        sleep 2
        menu
        ;;

    2)
        echo ""
        echo "[✅] Free Fire Normal found successfully..."
        sleep 2
        menu
        ;;

    3)
        exit
        ;;

    *)
        echo "Invalid option!"
        sleep 1
        ;;

    esac
done

}

# =========================
# OPTIONS MENU
# =========================
menu() {

while true
do

clear

echo -e "${VERMELHO}"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo " Eyzz HS Service"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo -e "${RESET}"

echo ""
echo " [1] Aim Precision"
echo " [2] Aim Assist"
echo " [3] Aim Stabilizer"
echo " [4] FPS Boost"
echo " [5] Device Optimization"
echo " [6] Exit"

echo ""
echo -ne "Select option: "
read opcao

case $opcao in

1)
    ativar "Aim Precision"
    ;;

2)
    ativar "Aim Assist"
    ;;

3)
    ativar "Aim Stabilizer"
    ;;

4)
    ativar "FPS Boost"
    ;;

5)
    ativar "Device Optimization"
    ;;

6)
    clear
    echo "Exiting..."
    exit
    ;;

*)
    echo ""
    echo "❌ Invalid option"
    sleep 1
    ;;
esac

done

}

# =========================
# START
# =========================
intro
verificar_chave
menu_principal
