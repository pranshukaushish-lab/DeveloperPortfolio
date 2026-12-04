
#!/bin/bash

# Author: Pranshu Kaushish
# Roll Number: 2601010328
# Purpose: Create compressed folder backups

if [ -z "$1" ]; then
    echo "Usage: ./backup.sh <folder>"
    exit 1
fi

SOURCE="$1"

if [ ! -d "$SOURCE" ]; then
    echo "Error: Folder does not exist: $SOURCE"
    exit 1
fi

BACKUP_DIR="$HOME/DeveloperPortfolio_Backups"

mkdir -p "$BACKUP_DIR"

TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")

BACKUP_FILE="backup_${TIMESTAMP}.tar.gz"

ARCHIVE_PATH="$BACKUP_DIR/$BACKUP_FILE"

SOURCE_PATH=$(realpath "$SOURCE")

if tar -czf "$ARCHIVE_PATH" \
    -C "$(dirname "$SOURCE_PATH")" \
    "$(basename "$SOURCE_PATH")"; then

    SIZE=$(du -h "$ARCHIVE_PATH" | awk '{print $1}')

    echo "Backup created successfully!"
    echo "Filename: $BACKUP_FILE"
    echo "Size: $SIZE"

    echo "[$TIMESTAMP] SUCCESS: $BACKUP_FILE ($SIZE)" \
        >> "$BACKUP_DIR/backup.log"

else
    echo "Error: Backup creation failed."

    echo "[$TIMESTAMP] FAILED: $SOURCE" \
        >> "$BACKUP_DIR/backup.log"

    exit 1
fi
