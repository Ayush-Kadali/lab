#!/usr/bin/env bash

# Ultimate Over-the-Top Bash Calculator (macOS Edition)
# Author: The Mad Scientist of Bash
# Version: 9000.2-macOS

set -euo pipefail

# Color definitions
readonly RED='\033[0;31m'
readonly GREEN='\033[0;32m'
readonly YELLOW='\033[1;33m'
readonly BLUE='\033[0;34m'
readonly MAGENTA='\033[0;35m'
readonly CYAN='\033[0;36m'
readonly WHITE='\033[1;37m'
readonly BOLD='\033[1m'
readonly UNDERLINE='\033[4m'
readonly BLINK='\033[5m'
readonly REVERSE='\033[7m'
readonly NC='\033[0m'

# Background colors
readonly BG_BLUE='\033[44m'
readonly BG_MAGENTA='\033[45m'

# Global state
declare memory_slots
declare calculation_history
declare calculation_count=0
declare current_theme="matrix"

# macOS beep (use tput bel for compatibility)
play_sound() {
    local type="$1"
    case "$type" in
        startup) tput bel ;;
        success) tput bel; sleep 0.1; tput bel ;;
        error) tput bel; sleep 0.1; tput bel; sleep 0.1; tput bel ;;
        explosion) for i in {1..5}; do tput bel; sleep 0.05; done ;;
    esac
}

# Loading animation (uses printf for portability)
loading_animation() {
    local msg="$1"; local duration="${2:-2}"
    printf "${CYAN}%s${NC} " "$msg"
    for ((i=0; i<duration*10; i++)); do
        case $((i%4)) in
            0) printf "${YELLOW}|${NC}" ;;
            1) printf "${YELLOW}/${NC}" ;;
            2) printf "${YELLOW}-${NC}" ;;
            3) printf "${YELLOW}\\${NC}" ;;
        esac
        sleep 0.1
        printf "\b"
    done
    printf "${GREEN} ✓${NC}\n"
}

# Matrix rain effect
matrix_rain() {
    local lines=5 cols
    cols=$(tput cols)
    for ((i=0;i<lines;i++)); do
        for ((j=0;j<cols;j++)); do
            if ((RANDOM%3==0)); then
                printf "${GREEN}%x${NC}" $((RANDOM%16))
            else
                printf " "
            fi
        done
        printf "\n"; sleep 0.05
    done
}

# ASCII banner
show_banner() {
    clear
    printf "${BG_BLUE}${WHITE}${BOLD}"
    cat <<'EOF'
╔══════════════════════════════════════════════════════════════════════════════╗
║                                                                              ║
║   ██████╗ █████╗ ██╗      ██████╗██╗   ██╗██╗      █████╗ ████████╗ ██████╗ ║
║  ██╔════╝██╔══██╗██║     ██╔════╝██║   ██║██║     ██╔══██╗╚══██╔══╝██╔═══██╗║
║  ██║     ███████║██║     ██║     ██║   ██║██║     ███████║   ██║   ██████╔╝║
║  ██║     ██╔══██║██║     ██║     ██║   ██║██║     ██╔══██║   ██║   ██╔══██╗║
║  ╚██████╗██║  ██║███████╗╚██████╗╚██████╔╝███████╗██║  ██║   ██║   ██║  ██║║
║   ╚═════╝╚═╝  ╚═╝╚══════╝ ╚═════╝ ╚═════╝ ╚══════╝╚═╝  ╚═╝   ╚═╝   ╚═╝  ╚═╝║
║                                                                              ║
║                      🚀 ULTIMATE EDITION 9000.2-macOS 🚀                     ║
║                                                                              ║
╚══════════════════════════════════════════════════════════════════════════════╝
EOF
    printf "${NC}"
    loading_animation "Calibrating Homebrew dependencies" 1
    loading_animation "Syncing with Apple Quantum Chips" 1
    play_sound startup
    if [[ "$current_theme" == "matrix" ]]; then
        printf "${GREEN}${BOLD}Welcome to the macOS Matrix Calculator...${NC}\n"
        matrix_rain
    fi
}

# Number display
display_number() {
    local num="$1" col="${2:-$WHITE}"
    # format with comma separators (printf builtin)
    local fmt
    fmt=$(printf "%'.2f" "$num" 2>/dev/null || echo "$num")
    printf "${col}${BOLD}${REVERSE} %s ${NC}\n" "$fmt"
}

# Perform calculation
calculate() {
    local expr="$1" result
    printf "${CYAN}${BOLD}Processing:${NC} ${YELLOW}%s${NC}\n" "$expr"
    for i in {1..3}; do printf "${MAGENTA}Calculating${NC}"; for j in {1..3}; do printf "."; sleep 0.2; done; printf "\r   \r"; done
    if result=$(echo "scale=10; $expr" | bc -l 2>/dev/null); then
        ((calculation_count++))
        calculation_history+=("$expr = $result")
        printf "${GREEN}${BOLD}Result:${NC}\n"
        display_number "$result" "$GREEN"
        if (( $(echo "$result>1000000" | bc -l) )); then
            printf "${YELLOW}${BLINK}🎉 MILLION CLUB! 🎉${NC}\n"; play_sound explosion
        elif (( $(echo "$result>1000" | bc -l) )); then
            printf "${CYAN}✨ Big number alert! ✨${NC}\n"; play_sound success
        fi
        return 0
    else
        printf "${RED}${BOLD}${BLINK}ERROR: Invalid expression!${NC}\n"; play_sound error; return 1
    fi
}

# Main menu
main_menu() {
    while true; do
        clear
        case "$current_theme" in
            matrix) printf "${GREEN}${BOLD}>>> MATRIX CALCULATOR <<<${NC}\n";;
            ocean) printf "${BLUE}${BOLD}🌊 OCEAN CALCULATOR 🌊${NC}\n";;
            fire) printf "${RED}${BOLD}🔥 FIRE CALCULATOR 🔥${NC}\n";;
            gold) printf "${YELLOW}${BOLD}✨ GOLD CALCULATOR ✨${NC}\n";;
        esac
        printf "\n${CYAN}${BOLD}1) Basic Calculator   2) Exit${NC}\n"
        printf "\n${CYAN}Enter choice:${NC} "; read -r choice
        case $choice in
            1)
                printf "${CYAN}Enter expression (e.g., 2+2 or sqrt(16)):${NC}\n> "; read -r expr
                expr=${expr//\^/**}
                calculate "$expr"
                printf "\n${CYAN}Press Enter to continue...${NC}"; read -r
                ;;
            2) break ;;
            *) printf "${RED}Invalid choice!${NC}\n"; sleep 1 ;;
        esac
    done
}

# Check for bc (macOS includes bc by default)
if ! command -v bc &>/dev/null; then
    printf "${RED}Error: bc not found. Install via Homebrew: brew install bc${NC}\n"; exit 1
fi

# Start
show_banner
main_menu
exit 0
