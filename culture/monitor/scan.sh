#!/bin/bash
# Industry Culture Monitor — Daily Scan
# Runs claude non-interactively to scan culture sources,
# write a digest, and trigger a macOS notification if something significant is found.
#
# Setup:
# 1. Update CULTURE_DIR to point to your culture agent directory
# 2. Update CLAUDE to point to your claude binary
# 3. Add to crontab or launchd for daily execution
# 4. Customize the monitoring prompt in your culture/CLAUDE.md

CULTURE_DIR="$HOME/copy-system-template/culture"
CLAUDE="/opt/homebrew/bin/claude"
DATE=$(date +%Y-%m-%d)
LOG_FILE="$CULTURE_DIR/monitor/scan-log.txt"

# Log start
echo "[$DATE $(date +%H:%M:%S)] Scan starting..." >> "$LOG_FILE"

# Run claude in non-interactive mode from the culture directory
# The CLAUDE.md in the culture directory will load automatically
OUTPUT=$(cd "$CULTURE_DIR" && "$CLAUDE" -p "You are running in monitoring mode. Today's date is $DATE. Follow the Monitoring Mode workflow in your CLAUDE.md exactly: scan sources, compare against what you know, update tracking.md, write today's digest, and evaluate significance. Output your final status line (ALERT: or NO_ALERT:) as the very last line of your response." --allowedTools "WebSearch,WebFetch,Read,Write,Edit,Glob,Grep" 2>&1)

# Log the output
echo "[$DATE $(date +%H:%M:%S)] Scan complete." >> "$LOG_FILE"

# Check if the output contains an alert
if echo "$OUTPUT" | grep -q "^ALERT:"; then
    # Extract the alert description
    ALERT_MSG=$(echo "$OUTPUT" | grep "^ALERT:" | head -1 | sed 's/^ALERT: //')

    # Sanitize alert message for osascript
    SAFE_MSG=$(echo "$ALERT_MSG" | sed 's/[""—–]//g; s/"/\\"/g' | cut -c1-200)

    # Fire macOS notification
    osascript -e "display notification \"$SAFE_MSG\" with title \"Culture Alert\" subtitle \"Check alerts.md for details\" sound name \"Glass\""

    echo "[$DATE $(date +%H:%M:%S)] ALERT triggered: $ALERT_MSG" >> "$LOG_FILE"
else
    echo "[$DATE $(date +%H:%M:%S)] No alert. Digest saved." >> "$LOG_FILE"
fi
