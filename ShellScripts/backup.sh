#!/usr/bin/env bash
# Author: Bhavya Srivastava - Folder Backup Automation Script

if [ "$#" -lt 1 ]; then
    echo "Usage: ./backup.sh <folder>"
    exit 1
fi

SRC="$1"
if [ ! -d "$SRC" ]; then
    echo "Error: Folder '$SRC' does not exist."
    exit 1
fi

DEST_DIR="$HOME/DeveloperPortfolio_Backups"
mkdir -p "$DEST_DIR"

STAMP=$(date +"%Y-%m-%d_%H-%M-%S")
ARCHIVE_NAME="backup_${STAMP}.tar.gz"
ARCHIVE_PATH="$DEST_DIR/$ARCHIVE_NAME"
LOG_PATH="$DEST_DIR/backup.log"

if tar -czf "$ARCHIVE_PATH" -C "$(dirname "$SRC")" "$(basename "$SRC")"; then
    SIZE=$(du -h "$ARCHIVE_PATH" | awk '{print $1}')
    echo "Success: Created $ARCHIVE_NAME (Size: $SIZE) at $ARCHIVE_PATH"
    echo "[$STAMP] SUCCESS: $ARCHIVE_NAME ($SIZE) from $SRC" >> "$LOG_PATH"
else
    echo "Error: Backup failed for $SRC"
    echo "[$STAMP] ERROR: Backup failed for $SRC" >> "$LOG_PATH"
    exit 1
fi
