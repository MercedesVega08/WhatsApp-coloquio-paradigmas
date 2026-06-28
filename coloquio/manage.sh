# !/bin/bash

#colores
VERDE='\033[0;32m'
AZUL='\033[0;34m'
AMARILLO='\033[0;33m'
RESET='\033[0m'

HOGAR=$(hostname)

terminales(){

    RUTA=$(dirname "$(find . -type f -iname "whatsApp.erl" -print -quit)")

    if [ -z "$RUTA" ]; then
        echo -e "${ROJO}Error no se encontró el archivo whatsApp.erl\n${RESET}"
        return 1
    fi

    if command -v gnome-terminal &> /dev/null; then
        LAUNCHER="gnome-terminal -- "
    elif command -v konsole &> /dev/null; then
        LAUNCHER="konsole -e "
    elif command -v xfce4-terminal  &> /dev/null; then 
        LAUNCHER="xfce4-terminal -e "
    else 
        echo -e "${ROJO} No se reconocio el SO y la terminal\n${RESET}"
        return 1
    fi

    echo -e "${VERDE}Terminal detectada. Lanzando nodos con: $LAUNCHER\n${RESET}"

    cd "$RUTA"

    $LAUNCHER erl -sname benja -eval 'compile:file(whatsApp),whatsApp:chat(benja)' &
    sleep 1
 
    $LAUNCHER erl -sname lichi -eval "compile:file(whatsApp),whatsApp:chat(lichi),net_adm:ping('benja@$HOGAR')" &
    sleep 1
   
    $LAUNCHER erl -sname ingeniero -eval "net_adm:ping('benja@$HOGAR')" &
    sleep 1
 
    echo -e "${VERDE}Ecosistema de Erlang lanzado con éxito!!\n${RESET}"
}

managepro(){

        CONFIG_FILE="$HOME/.bashrc"
        if [ -f "$HOME/.zshrc" ]; then
                CONFIG_FILE="$HOME/.zshrc"
        fi

        # Guardamos la ruta en RUTA_ABSOLUTA
        RUTA_ABSOLUTA="$(realpath "$0")"

        echo "" >> "$CONFIG_FILE"
        echo "# Comandos rápidos de manage.sh" >> "$CONFIG_FILE"
        
        
        echo "alias terminal='$RUTA_ABSOLUTA terminal'" >> "$CONFIG_FILE"

        echo -e "${VERDE}¡Instalación exitosa!${RESET}"
        echo -e "${AZUL}Ahora debes reiniciar la terminal o ejecutar: source $CONFIG_FILE${RESET}"
}

help() {
        echo -e "${AMARILLO}==============================================================${RESET}"
        echo -e "${AZUL}   CENTRO DE MANDO - COLOQUIO DE PYLP${RESET}"
        echo -e "${AMARILLO}==============================================================${RESET}"

        printf "${VERDE}%-15s %-40s${RESET}\n" "Comando" "Funcionalidad"
        echo -e "${AMARILLO}--------------------------------------------------------------${RESET}"
        printf "%-15s %-40s\n" "terminal"       "Prepara en primera instancia a las terminales"
        printf "%-15s %-40s\n" "managepro"      "Guarda todos los comandos en tu compu, una vez ejecutado puedes usar los comandos aquí escritos (a excepción del help) como si fueran un cd"
        printf "%-15s %-40s\n" "help"           "Muestra este menu de ayuda"

        echo -e "${AMARILLO}--------------------------------------------------------------${RESET}"
        echo -e "Uso: ${VERDE}./manage.sh [comando]${RESET}"
        echo -e "${AMARILLO}==============================================================${RESET}"
}

case "$1" in
    ("terminal") terminales ;; 
    ("managepro") managepro ;;
    ("help") help ;;
    (*)   help ;; 
esac 


