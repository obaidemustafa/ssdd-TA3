#!/bin/bash

# Load Configuration
if [ -f "config.cfg" ]; then
    source config.cfg
else
    echo "Error: config.cfg not found."
    exit 1
fi

# Navigate to repo
cd "$REPO_PATH" || exit

echo "--- Monitoring Started on $REPO_PATH/$MONITOR_TARGET ---"

# Function: Calculate Checksum
get_checksum() {
    sha256sum "$MONITOR_TARGET" | awk '{print $1}'
}

# Function: Send Email via SendGrid
send_email() {
    echo "Sending email notification..."
    curl --request POST \
      --url https://api.sendgrid.com/v3/mail/send \
      --header "Authorization: Bearer $SENDGRID_API_KEY" \
      --header "Content-Type: application/json" \
      --data "{
        \"personalizations\": [{\"to\": [{\"email\": \"$COLLABORATOR_EMAILS\"}]}],
        \"from\": {\"email\": \"$SENDER_EMAIL\"},
        \"subject\": \"Repo Update: Changes Detected\",
        \"content\": [{\"type\": \"text/plain\", \"value\": \"Changes detected in $MONITOR_TARGET. Auto-pushed to GitHub.\"}]
      }"
}

# Initial Baseline
LAST_HASH=$(get_checksum)

# Monitoring Loop
while true; do
    sleep "$CHECK_INTERVAL"
    CURRENT_HASH=$(get_checksum)

    if [ "$CURRENT_HASH" != "$LAST_HASH" ]; then
        echo "(!) Change detected!"
        
        # Git Operations
        git add "$MONITOR_TARGET"
        git commit -m "Auto-commit: Changes detected"
        git push "$GIT_REMOTE" "$GIT_BRANCH"

        if [ $? -eq 0 ]; then
            echo "Push successful."
            send_email
            LAST_HASH=$CURRENT_HASH
        else
            echo "Git push failed."
        fi
    fi
done
