#!/bin/bash

# Enhanced Fibonacci Generator demonstrating all types of loops in Bash
# This script showcases: while, for, until, and select loops

echo "=========================================="
echo "  Fibonacci Generator - All Loop Types"
echo "=========================================="

# Function using WHILE loop (original implementation)
fibonacci_while() {
    local count=$1
    echo "Method 1: WHILE LOOP"
    echo "Fibonacci sequence (first $count numbers using while loop):"
    
    local a=0
    local b=1
    local i=1
    
    echo -n "$a "
    
    while [ $i -lt $count ]; do
        echo -n "$b "
        local next=$((a + b))
        a=$b
        b=$next
        i=$((i + 1))
    done
    echo -e "\n"
}

# Function using FOR loop with range
fibonacci_for_range() {
    local count=$1
    echo "Method 2: FOR LOOP with RANGE {1..n}"
    echo "Fibonacci sequence (first $count numbers using for loop with range):"
    
    local a=0
    local b=1
    echo -n "$a "
    
    for i in $(seq 2 $count); do
        echo -n "$b "
        local next=$((a + b))
        a=$b
        b=$next
    done
    echo -e "\n"
}

# Function using FOR loop with C-style syntax
fibonacci_for_c_style() {
    local count=$1
    echo "Method 3: FOR LOOP with C-STYLE syntax"
    echo "Fibonacci sequence (first $count numbers using C-style for loop):"
    
    local a=0
    local b=1
    echo -n "$a "
    
    for ((i=1; i<count; i++)); do
        echo -n "$b "
        local next=$((a + b))
        a=$b
        b=$next
    done
    echo -e "\n"
}

# Function using FOR loop with array
fibonacci_for_array() {
    local count=$1
    echo "Method 4: FOR LOOP with ARRAY"
    echo "Fibonacci sequence (first $count numbers using for loop with array):"
    
    # Create an array with indices
    local indices=($(seq 1 $((count-1))))
    local a=0
    local b=1
    echo -n "$a "
    
    for index in "${indices[@]}"; do
        echo -n "$b "
        local next=$((a + b))
        a=$b
        b=$next
    done
    echo -e "\n"
}

# Function using UNTIL loop
fibonacci_until() {
    local count=$1
    echo "Method 5: UNTIL LOOP"
    echo "Fibonacci sequence (first $count numbers using until loop):"
    
    local a=0
    local b=1
    local i=1
    echo -n "$a "
    
    until [ $i -ge $count ]; do
        echo -n "$b "
        local next=$((a + b))
        a=$b
        b=$next
        i=$((i + 1))
    done
    echo -e "\n"
}

# Function using nested loops to create a pattern
fibonacci_nested_loops() {
    local count=$1
    echo "Method 6: NESTED LOOPS (Pattern Display)"
    echo "Fibonacci triangle pattern (first $count numbers):"
    
    local fib_array=(0 1)
    
    # Generate Fibonacci numbers and store in array
    for ((i=2; i<count; i++)); do
        local next=$((fib_array[i-1] + fib_array[i-2]))
        fib_array[i]=$next
    done
    
    # Display in triangle pattern using nested loops
    local row=1
    local pos=0
    
    while [ $pos -lt $count ]; do
        # Inner loop for each row
        for ((j=0; j<row && pos<count; j++)); do
            printf "%3d " ${fib_array[pos]}
            pos=$((pos + 1))
        done
        echo
        row=$((row + 1))
        
        # Break if we've used all numbers
        if [ $pos -ge $count ]; then
            break
        fi
    done
    echo
}

# Function demonstrating loop with break and continue
fibonacci_break_continue() {
    local limit=$1
    echo "Method 7: LOOP with BREAK and CONTINUE"
    echo "Fibonacci numbers up to $limit (demonstrating break/continue):"
    
    local a=0
    local b=1
    local count=0
    
    while true; do  # Infinite loop
        count=$((count + 1))
        
        # Skip even positions (demonstrate continue)
        if [ $((count % 2)) -eq 0 ] && [ $count -gt 2 ]; then
            local next=$((a + b))
            a=$b
            b=$next
            continue
        fi
        
        # Print current Fibonacci number
        if [ $count -eq 1 ]; then
            echo -n "$a "
        else
            echo -n "$b "
        fi
        
        # Break if next number exceeds limit
        local next=$((a + b))
        if [ $next -gt $limit ]; then
            break
        fi
        
        # Update for next iteration
        a=$b
        b=$next
    done
    echo -e "\n"
}

# Interactive menu using SELECT loop
interactive_menu() {
    echo "Method 8: SELECT LOOP (Interactive Menu)"
    
    local options=("While Loop" "For Range Loop" "For C-style Loop" "For Array Loop" "Until Loop" "Nested Loops" "Break/Continue Demo" "All Methods" "Exit")
    
    select choice in "${options[@]}"; do
        case $choice in
            "While Loop")
                read -p "Enter count: " count
                fibonacci_while ${count:-10}
                ;;
            "For Range Loop")
                read -p "Enter count: " count
                fibonacci_for_range ${count:-10}
                ;;
            "For C-style Loop")
                read -p "Enter count: " count
                fibonacci_for_c_style ${count:-10}
                ;;
            "For Array Loop")
                read -p "Enter count: " count
                fibonacci_for_array ${count:-10}
                ;;
            "Until Loop")
                read -p "Enter count: " count
                fibonacci_until ${count:-10}
                ;;
            "Nested Loops")
                read -p "Enter count: " count
                fibonacci_nested_loops ${count:-10}
                ;;
            "Break/Continue Demo")
                read -p "Enter limit: " limit
                fibonacci_break_continue ${limit:-50}
                ;;
            "All Methods")
                echo "Running all methods with 10 numbers each:"
                echo "=========================================="
                fibonacci_while 10
                fibonacci_for_range 10
                fibonacci_for_c_style 10
                fibonacci_for_array 10
                fibonacci_until 10
                fibonacci_nested_loops 10
                fibonacci_break_continue 50
                ;;
            "Exit")
                echo "Goodbye!"
                break
                ;;
            *)
                echo "Invalid selection. Please try again."
                ;;
        esac
        
        echo "----------------------------------------"
        echo "Select another option or choose Exit:"
    done
}

# Command line argument processing with for loop
process_arguments() {
    echo "Method 9: FOR LOOP for COMMAND LINE ARGUMENTS"
    echo "Processing command line arguments:"
    
    if [ $# -eq 0 ]; then
        echo "No arguments provided"
        return
    fi
    
    for arg in "$@"; do
        case $arg in
            --count=*)
                local count="${arg#*=}"
                echo "Count parameter: $count"
                ;;
            --limit=*)
                local limit="${arg#*=}"
                echo "Limit parameter: $limit"
                ;;
            --help)
                echo "Help requested"
                show_help
                ;;
            *)
                echo "Unknown argument: $arg"
                ;;
        esac
    done
}

# Help function
show_help() {
    echo "Usage: $0 [options]"
    echo "Options:"
    echo "  --count=N     Generate first N Fibonacci numbers"
    echo "  --limit=N     Generate Fibonacci numbers up to N"
    echo "  --help        Show this help message"
    echo "  --demo        Run all loop demonstrations"
    echo "  --interactive Start interactive mode"
}

# Main execution logic
main() {
    # Process command line arguments if provided
    if [ $# -gt 0 ]; then
        for arg in "$@"; do
            case $arg in
                --demo)
                    echo "Running all loop demonstrations:"
                    fibonacci_while 10
                    fibonacci_for_range 10
                    fibonacci_for_c_style 10
                    fibonacci_for_array 10
                    fibonacci_until 10
                    fibonacci_nested_loops 10
                    fibonacci_break_continue 50
                    exit 0
                    ;;
                --interactive)
                    interactive_menu
                    exit 0
                    ;;
                --count=*)
                    local count="${arg#*=}"
                    echo "Generating $count Fibonacci numbers using different loops:"
                    fibonacci_while $count
                    fibonacci_for_c_style $count
                    exit 0
                    ;;
                --limit=*)
                    local limit="${arg#*=}"
                    fibonacci_break_continue $limit
                    exit 0
                    ;;
                --help)
                    show_help
                    exit 0
                    ;;
                *)
                    echo "Unknown option: $arg"
                    show_help
                    exit 1
                    ;;
            esac
        done
    else
        # Default behavior - show all methods
        echo "No arguments provided. Running demonstration of all loop types:"
        echo
        
        fibonacci_while 10
        fibonacci_for_range 10
        fibonacci_for_c_style 10
        fibonacci_for_array 10
        fibonacci_until 10
        fibonacci_nested_loops 10
        fibonacci_break_continue 50
        
        echo "=========================================="
        echo "For interactive mode, run: $0 --interactive"
        echo "For help, run: $0 --help"
        echo "=========================================="
    fi
}

# Additional demonstration: Loop with file processing
demo_file_loops() {
    echo "Method 10: LOOPS for FILE PROCESSING"
    
    # Create a temporary file with Fibonacci numbers
    local temp_file="/tmp/fibonacci_temp.txt"
    
    # Write first 15 Fibonacci numbers to file using while loop
    local a=0
    local b=1
    local count=1
    echo $a > $temp_file
    
    while [ $count -lt 15 ]; do
        echo $b >> $temp_file
        local next=$((a + b))
        a=$b
        b=$next
        count=$((count + 1))
    done
    
    echo "Reading Fibonacci numbers from file using different loop methods:"
    
    # Method 1: While read loop
    echo "Using while read loop:"
    while IFS= read -r line; do
        echo -n "$line "
    done < $temp_file
    echo -e "\n"
    
    # Method 2: For loop with cat
    echo "Using for loop with cat:"
    for number in $(cat $temp_file); do
        echo -n "$number "
    done
    echo -e "\n"
    
    # Clean up
    rm -f $temp_file
}

# Execute main function with all arguments
main "$@"
