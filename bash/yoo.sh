#!/opt/homebrew/bin/bash

# Ultimate Over-the-Top Bash Calculator - macOS Edition
# Author: The Mad Scientist of Bash (Mac Division)
# Version: 9000.1 (macOS Optimized)

set -euo pipefail

# Color definitions - Enhanced for macOS Terminal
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
readonly NC='\033[0m' # No Color

# Background colors optimized for macOS Terminal
readonly BG_RED='\033[41m'
readonly BG_GREEN='\033[42m'
readonly BG_YELLOW='\033[43m'
readonly BG_BLUE='\033[44m'
readonly BG_MAGENTA='\033[45m'
readonly BG_CYAN='\033[46m'

# Global variables
declare -A memory_slots
declare -a calculation_history
declare -i animation_speed=0.1
declare calculation_count=0
declare current_theme="matrix"

# Mac-specific sound effects using afplay (if available) or system beep
play_sound() {
    local sound_type="$1"
    case "$sound_type" in
        "startup")
            if command -v afplay &> /dev/null; then
                # Use system sounds if available
                afplay /System/Library/Sounds/Glass.aiff 2>/dev/null &
            else
                echo -e "\a" # System beep fallback
            fi
            ;;
        "success")
            if command -v afplay &> /dev/null; then
                afplay /System/Library/Sounds/Ping.aiff 2>/dev/null &
            else
                echo -e "\a\a"
            fi
            ;;
        "error")
            if command -v afplay &> /dev/null; then
                afplay /System/Library/Sounds/Sosumi.aiff 2>/dev/null &
            else
                echo -e "\a\a\a"
            fi
            ;;
        "explosion")
            if command -v afplay &> /dev/null; then
                afplay /System/Library/Sounds/Funk.aiff 2>/dev/null &
            else
                for i in {1..5}; do
                    echo -e "\a"
                    sleep 0.1
                done
            fi
            ;;
    esac
}

# Mac-optimized animated loading bar
loading_animation() {
    local message="$1"
    local duration="${2:-2}"
    
    echo -ne "${CYAN}${message}${NC} "
    
    # Use macOS-compatible progress indicators
    local progress_chars=("⣾" "⣽" "⣻" "⢿" "⡿" "⣟" "⣯" "⣷")
    
    for ((i=0; i<duration*10; i++)); do
        local char_index=$((i % ${#progress_chars[@]}))
        echo -ne "${YELLOW}${progress_chars[char_index]}${NC}"
        sleep 0.1
        echo -ne "\b"
    done
    echo -e "${GREEN} ✓${NC}"
}

# Matrix rain effect optimized for macOS Terminal
matrix_rain() {
    local lines=5
    local cols
    
    # Get terminal width (works on macOS)
    if command -v tput &> /dev/null; then
        cols=$(tput cols)
    else
        cols=80  # Fallback width
    fi
    
    for ((i=0; i<lines; i++)); do
        for ((j=0; j<cols; j++)); do
            if ((RANDOM % 3 == 0)); then
                # Use a mix of characters for better effect
                local chars=("0" "1" "ﾊ" "ﾐ" "ﾋ" "ｰ" "ｳ" "ｼ" "ﾅ" "ﾓ" "ﾆ" "ｻ" "ﾜ" "ﾂ" "ｵ" "ﾘ")
                local char_index=$((RANDOM % ${#chars[@]}))
                echo -ne "${GREEN}${chars[char_index]}${NC}"
            else
                echo -ne " "
            fi
        done
        echo
        sleep 0.05
    done
}

# Epic ASCII art banner - Mac optimized
show_banner() {
    clear
    echo -e "${BG_BLUE}${WHITE}${BOLD}"
    cat << "EOF"
    
    ╔══════════════════════════════════════════════════════════════════════════════╗
    ║                                                                              ║
    ║    ██████╗ █████╗ ██╗      ██████╗██╗   ██╗██╗      █████╗ ████████╗ ██████╗ ██████╗ ║
    ║   ██╔════╝██╔══██╗██║     ██╔════╝██║   ██║██║     ██╔══██╗╚══██╔══╝██╔═══██╗██╔══██╗║
    ║   ██║     ███████║██║     ██║     ██║   ██║██║     ███████║   ██║   ██║   ██║██████╔╝║
    ║   ██║     ██╔══██║██║     ██║     ██║   ██║██║     ██╔══██║   ██║   ██║   ██║██╔══██╗║
    ║   ╚██████╗██║  ██║███████╗╚██████╗╚██████╔╝███████╗██║  ██║   ██║   ╚██████╔╝██║  ██║║
    ║    ╚═════╝╚═╝  ╚═╝╚══════╝ ╚═════╝ ╚═════╝ ╚══════╝╚═╝  ╚═╝   ╚═╝    ╚═════╝ ╚═╝  ╚═╝║
    ║                                                                              ║
    ║                        🍎 macOS EDITION 9000.1 🍎                           ║
    ║                                                                              ║
    ╚══════════════════════════════════════════════════════════════════════════════╝
    
EOF
    echo -e "${NC}"
    
    # Mac-specific startup animation
    loading_animation "Initializing Core Math frameworks" 1
    loading_animation "Loading Cocoa calculation engine" 1
    loading_animation "Calibrating Retina display math rendering" 1
    loading_animation "Activating Neural Engine for calculations" 1
    
    play_sound "startup"
    
    if [[ "$current_theme" == "matrix" ]]; then
        echo -e "${GREEN}${BOLD}Welcome to the Matrix Calculator (macOS Edition)...${NC}"
        matrix_rain
    fi
}

# Mac-optimized number display with enhanced formatting
display_number() {
    local number="$1"
    local color="${2:-$WHITE}"
    
    # Use macOS-compatible number formatting
    if command -v python3 &> /dev/null; then
        local formatted_number=$(python3 -c "print(f'{float(\"$number\"):,.2f}')" 2>/dev/null || echo "$number")
    else
        local formatted_number=$(printf "%'.2f" "$number" 2>/dev/null || echo "$number")
    fi
    
    echo -e "${color}${BOLD}${REVERSE} $formatted_number ${NC}"
}

# Advanced calculation with Mac-optimized visual effects
calculate() {
    local expression="$1"
    local result
    
    echo -e "${CYAN}${BOLD}Processing: ${YELLOW}$expression${NC}"
    
    # Mac-optimized dramatic pause with spinner
    local spinner_chars=("⠋" "⠙" "⠹" "⠸" "⠼" "⠴" "⠦" "⠧" "⠇" "⠏")
    for i in {1..30}; do
        local char_index=$((i % ${#spinner_chars[@]}))
        echo -ne "${MAGENTA}Calculating ${spinner_chars[char_index]}${NC}"
        sleep 0.1
        echo -ne "\r                         \r"
    done
    
    # Perform calculation with error handling
    if result=$(echo "scale=10; $expression" | bc -l 2>/dev/null); then
        ((calculation_count++))
        calculation_history+=("$expression = $result")
        
        echo -e "${GREEN}${BOLD}Result:${NC}"
        display_number "$result" "$GREEN"
        
        # Mac-specific celebration animations
        if command -v python3 &> /dev/null; then
            local is_big=$(python3 -c "print('yes' if float('$result') > 1000000 else 'no')" 2>/dev/null || echo "no")
            if [[ "$is_big" == "yes" ]]; then
                echo -e "${YELLOW}${BLINK}🎉 MILLION CLUB! 🎉${NC}"
                play_sound "explosion"
            elif (( $(echo "$result > 1000" | bc -l) )); then
                echo -e "${CYAN}✨ Big number alert! ✨${NC}"
                play_sound "success"
            fi
        fi
        
        return 0
    else
        echo -e "${RED}${BOLD}${BLINK}ERROR: Invalid expression!${NC}"
        play_sound "error"
        return 1
    fi
}

# Mac-optimized scientific functions
scientific_menu() {
    clear
    echo -e "${MAGENTA}${BOLD}${UNDERLINE}🔬 SCIENTIFIC FUNCTIONS LAB (macOS) 🔬${NC}\n"
    
    cat << EOF
$(echo -e "${CYAN}1.${NC}") Trigonometric Functions
$(echo -e "${CYAN}2.${NC}") Logarithmic Functions  
$(echo -e "${CYAN}3.${NC}") Power & Root Functions
$(echo -e "${CYAN}4.${NC}") Mathematical Constants
$(echo -e "${CYAN}5.${NC}") Unit Conversions
$(echo -e "${CYAN}6.${NC}") Statistics Functions
$(echo -e "${CYAN}7.${NC}") macOS Calculator Integration
$(echo -e "${CYAN}0.${NC}") Back to Main Menu

EOF
    
    echo -ne "${YELLOW}Enter your choice: ${NC}"
    read -r choice
    
    case "$choice" in
        1) trigonometric_functions ;;
        2) logarithmic_functions ;;
        3) power_functions ;;
        4) constants_menu ;;
        5) unit_conversions ;;
        6) statistics_functions ;;
        7) macos_calculator_integration ;;
        0) return ;;
        *) echo -e "${RED}Invalid choice!${NC}"; sleep 1; scientific_menu ;;
    esac
}

# New Mac-specific feature: Calculator app integration
macos_calculator_integration() {
    echo -e "${BLUE}${BOLD}🍎 macOS CALCULATOR INTEGRATION 🍎${NC}\n"
    
    echo -e "${CYAN}This feature allows you to:${NC}"
    echo -e "${GREEN}• Open macOS Calculator app${NC}"
    echo -e "${GREEN}• Export calculations to Calculator${NC}"
    echo -e "${GREEN}• Import from Calculator (if supported)${NC}"
    
    echo -e "\n${CYAN}Options:${NC}"
    echo -e "${YELLOW}1.${NC} Open macOS Calculator"
    echo -e "${YELLOW}2.${NC} Show Calculator in Dock"
    echo -e "${YELLOW}0.${NC} Back"
    
    echo -ne "\n${CYAN}Choice: ${NC}"
    read -r choice
    
    case "$choice" in
        1)
            echo -e "${GREEN}Opening macOS Calculator...${NC}"
            open -a Calculator 2>/dev/null || echo -e "${RED}Could not open Calculator${NC}"
            ;;
        2)
            echo -e "${GREEN}Showing Calculator in Dock...${NC}"
            open -a Calculator 2>/dev/null &
            ;;
        0) return ;;
    esac
    
    echo -ne "\n${CYAN}Press Enter to continue...${NC}"
    read -r
    scientific_menu
}

# Mac-optimized trigonometric functions
trigonometric_functions() {
    echo -e "${BLUE}${BOLD}📐 TRIGONOMETRIC TEMPLE (macOS) 📐${NC}\n"
    
    echo -ne "${CYAN}Enter angle (in degrees): ${NC}"
    read -r angle
    
    # Convert to radians using bc with higher precision
    local radians=$(echo "scale=15; $angle * 4 * a(1) / 180" | bc -l)
    
    echo -e "\n${YELLOW}Results for ${BOLD}$angle°${NC}${YELLOW}:${NC}"
    echo -e "${GREEN}Sin($angle°) = $(echo "scale=8; s($radians)" | bc -l)${NC}"
    echo -e "${GREEN}Cos($angle°) = $(echo "scale=8; c($radians)" | bc -l)${NC}"
    echo -e "${GREEN}Tan($angle°) = $(echo "scale=8; s($radians)/c($radians)" | bc -l)${NC}"
    
    # Mac-specific: Show in both radians and degrees
    echo -e "\n${CYAN}Additional info:${NC}"
    echo -e "${BLUE}Angle in radians: $radians${NC}"
    
    echo -ne "\n${CYAN}Press Enter to continue...${NC}"
    read -r
    scientific_menu
}

# Enhanced memory functions for macOS
memory_functions() {
    echo -e "${MAGENTA}${BOLD}🧠 MEMORY BANK (macOS Edition) 🧠${NC}\n"
    
    echo -e "${CYAN}Memory Slots:${NC}"
    if [[ ${#memory_slots[@]} -eq 0 ]]; then
        echo -e "${YELLOW}No values stored in memory${NC}"
    else
        for slot in "${!memory_slots[@]}"; do
            echo -e "${GREEN}M$slot: ${BOLD}${memory_slots[$slot]}${NC}"
        done
    fi
    
    echo -e "\n${CYAN}Options:${NC}"
    echo -e "${YELLOW}1.${NC} Store value (MS)"
    echo -e "${YELLOW}2.${NC} Recall value (MR)"
    echo -e "${YELLOW}3.${NC} Clear memory (MC)"
    echo -e "${YELLOW}4.${NC} Export to file (macOS)"
    echo -e "${YELLOW}5.${NC} Import from file (macOS)"
    echo -e "${YELLOW}0.${NC} Back"
    
    echo -ne "\n${CYAN}Choice: ${NC}"
    read -r choice
    
    case "$choice" in
        1)
            echo -ne "${CYAN}Enter slot number (1-9): ${NC}"
            read -r slot
            echo -ne "${CYAN}Enter value to store: ${NC}"
            read -r value
            memory_slots[$slot]="$value"
            echo -e "${GREEN}✓ Value stored in M$slot${NC}"
            ;;
        2)
            echo -ne "${CYAN}Enter slot number to recall: ${NC}"
            read -r slot
            if [[ -n "${memory_slots[$slot]:-}" ]]; then
                echo -e "${GREEN}M$slot = ${BOLD}${memory_slots[$slot]}${NC}"
            else
                echo -e "${RED}Slot M$slot is empty${NC}"
            fi
            ;;
        3)
            memory_slots=()
            echo -e "${GREEN}✓ Memory cleared${NC}"
            ;;
        4)
            # Export memory to file
            local export_file="$HOME/Desktop/calculator_memory.txt"
            {
                echo "# Calculator Memory Export - $(date)"
                for slot in "${!memory_slots[@]}"; do
                    echo "M$slot=${memory_slots[$slot]}"
                done
            } > "$export_file"
            echo -e "${GREEN}✓ Memory exported to $export_file${NC}"
            ;;
        5)
            # Import memory from file
            local import_file="$HOME/Desktop/calculator_memory.txt"
            if [[ -f "$import_file" ]]; then
                while IFS='=' read -r key value; do
                    if [[ "$key" =~ ^M[0-9]$ ]]; then
                        local slot_num="${key#M}"
                        memory_slots[$slot_num]="$value"
                    fi
                done < "$import_file"
                echo -e "${GREEN}✓ Memory imported from $import_file${NC}"
            else
                echo -e "${RED}Import file not found${NC}"
            fi
            ;;
        0) return ;;
    esac
    
    echo -ne "\n${CYAN}Press Enter to continue...${NC}"
    read -r
    memory_functions
}

# Mac-optimized history display
show_history() {
    clear
    echo -e "${BLUE}${BOLD}${UNDERLINE}📜 CALCULATION HISTORY (macOS Edition) 📜${NC}\n"
    
    if [[ ${#calculation_history[@]} -eq 0 ]]; then
        echo -e "${YELLOW}No calculations performed yet${NC}"
    else
        echo -e "${CYAN}Total calculations: ${BOLD}${calculation_count}${NC}"
        echo -e "${CYAN}Session started: $(date)${NC}\n"
        
        for ((i=${#calculation_history[@]}-1; i>=0; i--)); do
            local index=$((${#calculation_history[@]} - i))
            echo -e "${GREEN}$index.${NC} ${calculation_history[i]}"
        done
        
        echo -e "\n${CYAN}Export options:${NC}"
        echo -e "${YELLOW}1.${NC} Export to Desktop"
        echo -e "${YELLOW}2.${NC} Copy to clipboard (if pbcopy available)"
        echo -ne "\n${CYAN}Choice (or Enter to skip): ${NC}"
        read -r export_choice
        
        case "$export_choice" in
            1)
                local export_file="$HOME/Desktop/calculator_history.txt"
                {
                    echo "# Calculator History Export - $(date)"
                    echo "# Total calculations: $calculation_count"
                    echo ""
                    for ((i=${#calculation_history[@]}-1; i>=0; i--)); do
                        local index=$((${#calculation_history[@]} - i))
                        echo "$index. ${calculation_history[i]}"
                    done
                } > "$export_file"
                echo -e "${GREEN}✓ History exported to $export_file${NC}"
                ;;
            2)
                if command -v pbcopy &> /dev/null; then
                    {
                        echo "Calculator History - $(date)"
                        for ((i=${#calculation_history[@]}-1; i>=0; i--)); do
                            local index=$((${#calculation_history[@]} - i))
                            echo "$index. ${calculation_history[i]}"
                        done
                    } | pbcopy
                    echo -e "${GREEN}✓ History copied to clipboard${NC}"
                else
                    echo -e "${RED}pbcopy not available${NC}"
                fi
                ;;
        esac
    fi
    
    echo -ne "\n${CYAN}Press Enter to continue...${NC}"
    read -r
}

# Mac-optimized theme selector
theme_selector() {
    clear
    echo -e "${MAGENTA}${BOLD}🎨 THEME SELECTOR (macOS Edition) 🎨${NC}\n"
    
    echo -e "${CYAN}Available themes optimized for macOS Terminal:${NC}"
    echo -e "${GREEN}1.${NC} Matrix (Current: $([ "$current_theme" == "matrix" ] && echo "✓" || echo "✗"))"
    echo -e "${BLUE}2.${NC} Ocean (Current: $([ "$current_theme" == "ocean" ] && echo "✓" || echo "✗"))"
    echo -e "${RED}3.${NC} Fire (Current: $([ "$current_theme" == "fire" ] && echo "✓" || echo "✗"))"
    echo -e "${YELLOW}4.${NC} Gold (Current: $([ "$current_theme" == "gold" ] && echo "✓" || echo "✗"))"
    echo -e "${MAGENTA}5.${NC} macOS Dark (Current: $([ "$current_theme" == "macos_dark" ] && echo "✓" || echo "✗"))"
    
    echo -ne "\n${CYAN}Select theme (1-5): ${NC}"
    read -r theme_choice
    
    case "$theme_choice" in
        1) current_theme="matrix"; echo -e "${GREEN}Matrix theme activated!${NC}" ;;
        2) current_theme="ocean"; echo -e "${BLUE}Ocean theme activated!${NC}" ;;
        3) current_theme="fire"; echo -e "${RED}Fire theme activated!${NC}" ;;
        4) current_theme="gold"; echo -e "${YELLOW}Gold theme activated!${NC}" ;;
        5) current_theme="macos_dark"; echo -e "${MAGENTA}macOS Dark theme activated!${NC}" ;;
        *) echo -e "${RED}Invalid choice!${NC}" ;;
    esac
    
    sleep 1
}

# Enhanced main menu with macOS-specific features
main_menu() {
    while true; do
        clear
        
        # Dynamic header based on theme
        case "$current_theme" in
            "matrix")
                echo -e "${GREEN}${BOLD}>>> MATRIX CALCULATOR INTERFACE (macOS) <<<${NC}"
                ;;
            "ocean")
                echo -e "${BLUE}${BOLD}🌊 OCEAN CALCULATOR DEPTHS (macOS) 🌊${NC}"
                ;;
            "fire")
                echo -e "${RED}${BOLD}🔥 FIRE CALCULATOR FORGE (macOS) 🔥${NC}"
                ;;
            "gold")
                echo -e "${YELLOW}${BOLD}✨ GOLDEN CALCULATOR PALACE (macOS) ✨${NC}"
                ;;
            "macos_dark")
                echo -e "${MAGENTA}${BOLD}🍎 macOS DARK CALCULATOR 🍎${NC}"
                ;;
        esac
        
        echo -e "\n${CYAN}${BOLD}Main Menu (macOS Edition):${NC}"
        echo -e "${GREEN} 1.${NC} Basic Calculator"
        echo -e "${BLUE} 2.${NC} Scientific Functions"
        echo -e "${MAGENTA} 3.${NC} Memory Functions"
        echo -e "${YELLOW} 4.${NC} Calculation History"
        echo -e "${CYAN} 5.${NC} Theme Selector"
        echo -e "${WHITE} 6.${NC} Calculator Games"
        echo -e "${GREEN} 7.${NC} macOS Integration"
        echo -e "${RED} 0.${NC} Exit"
        
        echo -e "\n${CYAN}Stats: ${calculation_count} calculations | macOS Terminal${NC}"
        echo -ne "\n${BOLD}${YELLOW}Enter your choice: ${NC}"
        read -r choice
        
        case "$choice" in
            1) basic_calculator ;;
            2) scientific_menu ;;
            3) memory_functions ;;
            4) show_history ;;
            5) theme_selector ;;
            6) calculator_games ;;
            7) macos_integration_menu ;;
            0) exit_calculator ;;
            *) 
                echo -e "${RED}${BLINK}Invalid choice! Please try again.${NC}"
                sleep 1
                ;;
        esac
    done
}

# New macOS integration menu
macos_integration_menu() {
    clear
    echo -e "${GREEN}${BOLD}🍎 macOS INTEGRATION MENU 🍎${NC}\n"
    
    echo -e "${CYAN}Available integrations:${NC}"
    echo -e "${GREEN}1.${NC} Open Calculator.app"
    echo -e "${BLUE}2.${NC} System Information"
    echo -e "${MAGENTA}3.${NC} Terminal Preferences"
    echo -e "${YELLOW}4.${NC} Notification Center Test"
    echo -e "${RED}0.${NC} Back to Main Menu"
    
    echo -ne "\n${CYAN}Choice: ${NC}"
    read -r choice
    
    case "$choice" in
        1)
            echo -e "${GREEN}Opening Calculator.app...${NC}"
            open -a Calculator 2>/dev/null || echo -e "${RED}Could not open Calculator${NC}"
            ;;
        2)
            echo -e "${BLUE}System Information:${NC}"
            echo -e "${CYAN}macOS Version: $(sw_vers -productVersion)${NC}"
            echo -e "${CYAN}Terminal: $TERM${NC}"
            echo -e "${CYAN}Shell: $SHELL${NC}"
            ;;
        3)
            echo -e "${MAGENTA}Opening Terminal Preferences...${NC}"
            open -b com.apple.terminal 2>/dev/null || echo -e "${RED}Could not open Terminal preferences${NC}"
            ;;
        4)
            if command -v osascript &> /dev/null; then
                echo -e "${YELLOW}Sending test notification...${NC}"
                osascript -e 'display notification "Calculator is awesome!" with title "Ultimate Calculator"' 2>/dev/null
            else
                echo -e "${RED}Notification system not available${NC}"
            fi
            ;;
        0) return ;;
    esac
    
    echo -ne "\n${CYAN}Press Enter to continue...${NC}"
    read -r
    macos_integration_menu
}

# Basic calculator with Mac enhancements
basic_calculator() {
    while true; do
        clear
        echo -e "${GREEN}${BOLD}🔢 BASIC CALCULATOR MODE (macOS) 🔢${NC}\n"
        
        echo -e "${CYAN}Enter expression (or 'menu' to return):${NC}"
        echo -e "${YELLOW}Examples: 2+2, 3.14*2, sqrt(16), 2^3${NC}"
        echo -e "${BLUE}macOS Tip: Use Cmd+C to copy results${NC}"
        echo -ne "\n${BOLD}> ${NC}"
        read -r expression
        
        case "$expression" in
            "menu"|"exit"|"quit")
                return
                ;;
            "")
                echo -e "${RED}Please enter an expression${NC}"
                sleep 1
                continue
                ;;
            *)
                # Replace common functions for bc compatibility
                expression=${expression//sqrt/sqrt}
                expression=${expression//\^/*}
                expression=${expression//π/3.14159265359}
                expression=${expression//pi/3.14159265359}
                
                if calculate "$expression"; then
                    # Copy result to clipboard if available
                    if command -v pbcopy &> /dev/null; then
                        echo -e "\n${CYAN}Result copied to clipboard! (Cmd+V to paste)${NC}"
                        echo "${calculation_history[-1]#*= }" | pbcopy
                    fi
                fi
                ;;
        esac
        
        echo -ne "\n${CYAN}Press Enter to continue...${NC}"
        read -r
    done
}

# Mac-optimized calculator games
calculator_games() {
    clear
    echo -e "${MAGENTA}${BOLD}🎮 CALCULATOR GAMES ARCADE (macOS) 🎮${NC}\n"
    
    echo -e "${CYAN}1.${NC} Number Guessing Game"
    echo -e "${CYAN}2.${NC} Math Quiz Challenge"
    echo -e "${CYAN}3.${NC} Prime Number Hunter"
    echo -e "${CYAN}4.${NC} macOS Calculator Race"
    echo -e "${CYAN}0.${NC} Back to Main Menu"
    
    echo -ne "\n${YELLOW}Choose your game: ${NC}"
    read -r game_choice
    
    case "$game_choice" in
        1) number_guessing_game ;;
        2) math_quiz_challenge ;;
        3) prime_number_hunter ;;
        4) macos_calculator_race ;;
        0) return ;;
        *) echo -e "${RED}Invalid choice!${NC}"; sleep 1; calculator_games ;;
    esac
}

# New Mac-specific game
macos_calculator_race() {
    echo -e "${GREEN}${BOLD}🏎️ macOS CALCULATOR RACE 🏎️${NC}\n"
    
    echo -e "${CYAN}Race against the built-in Calculator.app!${NC}"
    echo -e "${YELLOW}I'll give you a problem, solve it faster than Calculator.app${NC}\n"
    
    local problem1=$((RANDOM % 100 + 1))
    local problem2=$((RANDOM % 100 + 1))
    local correct_answer=$((problem1 + problem2))
    
    echo -e "${BOLD}Problem: $problem1 + $problem2 = ?${NC}"
    echo -e "${CYAN}Opening Calculator.app for comparison...${NC}"
    
    open -a Calculator 2>/dev/null &
    
    echo -ne "${YELLOW}Your answer: ${NC}"
    read -r user_answer
    
    if [[ "$user_answer" -eq "$correct_answer" ]]; then
        echo -e "${GREEN}${BOLD}🎉 CORRECT! You're faster than Calculator.app! 🎉${NC}"
        play_sound "success"
    else
        echo -e "${RED}Incorrect. The answer was $correct_answer${NC}"
        echo -e "${YELLOW}Better luck next time!${NC}"
        play_sound "error"
    fi
    
    echo -ne "\n${CYAN}Press Enter to continue...${NC}"
    read -r
    calculator_games
}

# Mac-optimized number guessing game
number_guessing_game() {
    local secret_number=$((RANDOM % 100 + 1))
    local attempts=0
    local max_attempts=7
    
    echo -e "${GREEN}${BOLD}🎯 NUMBER GUESSING CHALLENGE (macOS) 🎯${NC}\n"
    echo -e "${CYAN}I'm thinking of a number between 1 and 100!${NC}"
    echo -e "${YELLOW}You have $max_attempts attempts to guess it!${NC}"
    
    # Show a nice progress bar for attempts
    while [[ $attempts -lt $max_attempts ]]; do
        ((attempts++))
        
        # Visual attempt counter
        local progress=""
        for ((i=1; i<=attempts; i++)); do
            progress+="●"
        done
        for ((i=attempts+1; i<=max_attempts; i++)); do
            progress+="○"
        done
        
        echo -e "\n${CYAN}Attempts: $progress ($attempts/$max_attempts)${NC}"
        echo -ne "${CYAN}Enter your guess: ${NC}"
        read -r guess
        
        if [[ "$guess" -eq "$secret_number" ]]; then
            echo -e "${GREEN}${BOLD}🎉 CONGRATULATIONS! 🎉${NC}"
            echo -e "${GREEN}You guessed it in $attempts attempts!${NC}"
            
            # Mac-specific celebration
            if command -v osascript &> /dev/null; then
                osascript -e 'display notification "You won the guessing game!" with title "Ultimate Calculator"' 2>/dev/null
            fi
            
            play_sound "explosion"
            break
        elif [[ "$guess" -lt "$secret_number" ]]; then
            echo -e "${YELLOW}📈 Too low! Try higher!${NC}"
        else
            echo -e "${YELLOW}📉 Too high! Try lower!${NC}"
        fi
        
        if [[ $attempts -eq $max_attempts ]]; then
            echo -e "${RED}💥 Game Over! The number was $secret_number${NC}"
            play_sound "error"
        fi
    done
    
    echo -ne "\n${CYAN}Press Enter to continue...${NC}"
    read -r
    calculator_games
}

# Graceful exit with Mac-specific features
exit_calculator() {
    clear
    echo -e "${MAGENTA}${BOLD}"
    cat << "EOF"
    
    ╔══════════════════════════════════════════════════════════════════════════════╗
    ║                                                                              ║
    ║                        Thank you for using                                   ║
    ║                 ULTIMATE CALCULATOR 9000.1                                  ║
    ║                        (macOS Edition)                                       ║
    ║                                                                              ║
    ║                    🍎 May your calculations                                  ║
    ║                      be ever precise! 🍎                                    ║
    ║                                                                              ║
    ╚══════════════════════════════════════════════════════════════════════════════╝
    
EOF
    echo -e "${NC}"
    
    if [[ $calculation_count -gt 0 ]]; then
        echo -e "${GREEN}Session Statistics:${NC}"
        echo -e "${CYAN}• Total calculations: ${BOLD}$calculation_count${NC}"
        echo -e "${CYAN}• Theme used: ${BOLD}$current_theme${NC}"
        echo -e "${CYAN}• Memory slots used: ${BOLD}${#memory_slots[@]}${NC}"
        echo -e "${CYAN}• Platform: ${BOLD}macOS $(sw_vers -productVersion)${NC}"
        
        # Auto-save session to Desktop
        local session_file="$HOME/Desktop/calculator_session_$(date +%Y%m%d_%H%M%S).txt"
        {
            echo "# Ultimate Calculator Session Summary"
            echo "# Date: $(date)"
            echo "# Platform: macOS $(sw_vers -productVersion)"
            echo "# Total calculations: $calculation_count"
            echo "# Theme: $current_theme"
            echo ""
            echo "## Calculation History:"
            for ((i=${#calculation_history[@]}-1; i>=0; i--)); do
                local index=$((${#calculation_history[@]} - i))
                echo "$index. ${calculation_history[i]}"
            done
        } > "$session_file"
        
        echo -e "${GREEN}✓ Session saved to: $session_file${NC}"
    fi
    
    loading_animation "Shutting down Core Math frameworks" 1
    
    # Final Mac notification
    if command -v osascript &> /dev/null && [[ $calculation_count -gt 0 ]]; then
        osascript -e 'display notification "Thanks for using Ultimate Calculator!" with title "Goodbye!"' 2>/dev/null
    fi
    
    play_sound "startup"
    
    echo -e "\n${YELLOW}${BOLD}Goodbye from macOS! 🍎👋${NC}\n"
    exit 0
}

# Check for macOS-specific dependencies
check_dependencies() {
    local missing_deps=()
    
    # Check for bc (mathematical calculator)
    if ! command -v bc &> /dev/null; then
        missing_deps+=("bc")
    fi
    
    if [[ ${#missing_deps[@]} -gt 0 ]]; then
        echo -e "${RED}${BOLD}Missing Dependencies:${NC}"
        for dep in "${missing_deps[@]}"; do
            echo -e "${YELLOW}• $dep${NC}"
        done
        
        echo -e "\n${CYAN}To install missing dependencies on macOS:${NC}"
        echo -e "${GREEN}Using Homebrew:${NC} brew install ${missing_deps[*]}"
        echo -e "${GREEN}Using MacPorts:${NC} sudo port install ${missing_deps[*]}"
        echo -e "${YELLOW}Or download from: https://www.gnu.org/software/bc/${NC}"
        
        echo -ne "\n${CYAN}Continue anyway? (y/N): ${NC}"
        read -r continue_choice
        if [[ "$continue_choice" != "y" && "$continue_choice" != "Y" ]]; then
            exit 1
        fi
    fi
}

# Initialize and start the Mac calculator
main() {
    # Check dependencies first
    check_dependencies
    
    # Initialize
    show_banner
    main_menu
}

# Start the ultimate Mac calculator!
main "$@"
