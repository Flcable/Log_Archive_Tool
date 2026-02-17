#!/bin/bash

# Log Archive Tool
# Usage: ./log-archive.sh <log-directory>

# Function to display usage
usage() {
    echo "Usage: $0 <log-directory>"
    echo "Example: $0 /var/log"
    exit 1
}

# Check if log directory is provided
if [ $# -ne 1 ]; then
    usage
fi

LOG_DIR="$1"
ARCHIVE_DIR="$HOME/log_archives"
TIMESTAMP=$(date +"%Y%m%d_%H%M%S")
ARCHIVE_NAME="logs_archive_${TIMESTAMP}.tar.gz"
ARCHIVE_PATH="${ARCHIVE_DIR}/${ARCHIVE_NAME}"
LOG_FILE="${ARCHIVE_DIR}/archive_log.txt"

# Check if log directory exists
if [ ! -d "$LOG_DIR" ]; then
    echo "Error: Directory '$LOG_DIR' does not exist."
    exit 1
fi

# Create archive directory if it doesn't exist
mkdir -p "$ARCHIVE_DIR"

# Compress the logs
echo "Archiving logs from $LOG_DIR..."
tar -czf "$ARCHIVE_PATH" -C "$(dirname "$LOG_DIR")" "$(basename "$LOG_DIR")" 2>/dev/null

# Check if tar was successful
if [ $? -eq 0 ]; then
    # Log the archive creation
    echo "$(date +"%Y-%m-%d %H:%M:%S") - Created archive: $ARCHIVE_NAME" >> "$LOG_FILE"
    echo "✅ Archive created successfully: $ARCHIVE_PATH"
    echo "📝 Archive log updated: $LOG_FILE"
else
    echo "❌ Error: Failed to create archive."
    exit 1
fi