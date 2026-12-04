
#!/bin/bash

# Author: Aarohi
# Project: Developer Ecosystem Portfolio

# Check if folder argument is provided
if [ "$#" -ne 1 ]; then
    echo "Usage: ./backup.sh <folder>"
    exit 1
fi

SOURCE_DIR="$1"

# Check if source folder exists
if [ ! -d "$SOURCE_DIR" ]; then
    echo "Error: Folder does not exist."
    exit 1
fi

# Create backup directory
BACKUP_DIR="$HOME/DeveloperPortfolio_Backups"
mkdir -p "$BACKUP_DIR"

# Generate date and time
DATE=$(date +"%Y-%m-%d_%H-%M-%S")
FILENAME="backup_$DATE.tar.gz"

# Create compressed backup
tar -czf "$BACKUP_DIR/$FILENAME" -C "$(dirname "$SOURCE_DIR")" "$(basename "$SOURCE_DIR")"

# Check backup result
if [ $? -eq 0 ]; then
    SIZE=$(du -h "$BACKUP_DIR/$FILENAME" | cut -f1)

    echo "Backup created successfully!"
    echo "File: $FILENAME"
    echo "Size: $SIZE"

    echo "$(date): $FILENAME created successfully, Size: $SIZE" >> "$BACKUP_DIR/backup.log"
else
    echo "Backup failed."
    exit 1
fi
