
#!/bin/bash

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

BACKUP_DIR="backup"
DATE=$(date +%Y%m%d_%H%M%S)
ARCHIVE_NAME="txt_backup_$DATE.tar.gz"
LOG_FILE="backup_log.txt"

print_message() {
    local color=$1
    local message=$2
    echo -e "${color}${message}${NC}"
}

log_message() {
    echo "$(date '+%Y-%m-%d %H:%M:%S') - $1" >> "$LOG_FILE"
}

perform_backup() {
    print_message $YELLOW "Starting backup process..."
    log_message "Backup process started"
    
    if [ ! -d "$BACKUP_DIR" ]; then
        mkdir -p "$BACKUP_DIR"
        print_message $GREEN "Created backup directory: $BACKUP_DIR"
        log_message "Created backup directory: $BACKUP_DIR"
    fi
    
    txt_count=$(ls -1 *.txt 2>/dev/null | wc -l)
    
    if [ $txt_count -gt 0 ]; then
        print_message $GREEN "Found $txt_count .txt file(s)"
        log_message "Found $txt_count .txt files"
        
        cp *.txt "$BACKUP_DIR/" 2>/dev/null
        if [ $? -eq 0 ]; then
            print_message $GREEN "Successfully copied .txt files to $BACKUP_DIR/"
            log_message "Copied .txt files to backup directory"
        else
            print_message $RED "Error copying files"
            log_message "ERROR: Failed to copy files"
            exit 1
        fi
        
        tar -czf "$ARCHIVE_NAME" "$BACKUP_DIR" 2>/dev/null
        if [ $? -eq 0 ]; then

            archive_size=$(du -h "$ARCHIVE_NAME" | cut -f1)
            print_message $GREEN "Created compressed archive: $ARCHIVE_NAME ($archive_size)"
            log_message "Created compressed archive: $ARCHIVE_NAME"
        else
            print_message $RED "Error creating archive"
            log_message "ERROR: Failed to create archive"
            exit 1
        fi
        
        read -p "Do you want to remove the temporary backup directory? (y/n): " choice
        case $choice in
            [Yy]* )
                rm -rf "$BACKUP_DIR"
                print_message $YELLOW "Removed temporary backup directory"
                log_message "Removed temporary backup directory"
                ;;
            * )
                print_message $YELLOW "Kept temporary backup directory"
                ;;
        esac
        
        print_message $GREEN "Backup completed successfully!"
        log_message "Backup process completed successfully"
        
    else
        print_message $RED "No .txt files found in the current directory."
        log_message "No .txt files found"
        exit 1
    fi
}

cleanup() {
    print_message $RED "Script interrupted. Cleaning up..."
    if [ -d "$BACKUP_DIR" ]; then
        rm -rf "$BACKUP_DIR"
    fi
    exit 1
}

trap cleanup SIGINT SIGTERM

echo "=========================================="
echo "  Text File Backup Script"
echo "  Current Directory: $(pwd)"
echo "  Date: $(date)"
echo "=========================================="

perform_backup

echo
echo "=========================================="
echo "  Backup Summary"
echo "  Archive: $ARCHIVE_NAME"
echo "  Log file: $LOG_FILE"
echo "  Check log for detailed information"
echo "=========================================="
