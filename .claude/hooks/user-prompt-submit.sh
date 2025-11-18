#!/bin/bash
# ABOUTME: Hook that automatically injects current time context before every user message
# ABOUTME: Provides accurate timestamp, day of week, and timezone information

# Set timezone to America/Chicago (Central Time)
export TZ="America/Chicago"

# Get current time information
CURRENT_DATETIME=$(date "+%Y-%m-%d %H:%M:%S")
CURRENT_DAY=$(date "+%A")
CURRENT_DATE=$(date "+%B %d, %Y")
TIMEZONE=$(date "+%Z")
TIMEZONE_OFFSET=$(date "+%z")

# Output time context that will be injected before user's message
cat << EOF
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
⏰ CURRENT TIME CONTEXT
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
📅 Date: $CURRENT_DATE
🕐 Time: $CURRENT_DATETIME $TIMEZONE (UTC$TIMEZONE_OFFSET)
📆 Day: $CURRENT_DAY
🌍 Timezone: America/Chicago (Central Time)
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

EOF
