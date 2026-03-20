#!/bin/bash

# Check if a log file was provided
if [ -z "$1" ]; then
    echo "Usage: $0 <logfile>"
    exit 1
fi

LOGFILE="$1"

# Verify the file exists
if [ ! -f "$LOGFILE" ]; then
    echo "Error: File '$LOGFILE' not found."
    exit 1
fi

echo "=========================================="
echo "Top 5 IP addresses with the most requests:"
echo "=========================================="

grep -Eo '([0-9]{1,3}\.){3}[0-9]{1,3}' "$LOGFILE" \
    | sort \
    | uniq -c \
    | sort -nr \
    | head -5 \
    | awk '{print $2 " - " $1 " requests"}'

echo
echo "========================================"
echo " Top 5 Most Requested Paths"
echo "========================================"

grep -Eo '\/[A-Za-z0-9\/._-]+' "$LOGFILE" \
    | sort \
    | uniq -c \
    | sort -nr \
    | head -5 \
    | awk '{print $2 " - " $1 " requests"}'


echo
echo "========================================"
echo " Top 5 Response Status Codes"
echo "========================================"

grep -Eo ' [0-9]{3} ' "$LOGFILE" \
    | tr -d ' ' \
    | sort \
    | uniq -c \
    | sort -nr \
    | head -5 \
    | awk '{print $2 " - " $1 " occurrences"}'

echo
echo "========================================"
echo " Top 5 User Agents"
echo "========================================"

grep -Eo '"[^"]*"$' "$LOGFILE" \
    | sort \
    | uniq -c \
    | sort -nr \
    | head -5 \
    | awk '{count=$1; $1=""; print substr($0,2) " - " count " hits"}'

