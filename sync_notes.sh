#!/bin/bash

# --- CONFIGURATION ---
# Replace this with the actual path to your notes folder
NOTES_DIR="/media/arya/EXTERNAL/notes"
# Recommended for automation: Use a dedicated SSH key without a passphrase
# git config core.sshCommand "ssh -i /path/to/private_key -o IdentitiesOnly=yes"
# ---------------------

# Check if directory exists
if [[ ! -d "$NOTES_DIR" ]]; then
    echo "Error: Directory $NOTES_DIR does not exist."
    exit 1
fi

cd "$NOTES_DIR" || exit

# Check if it's a git repository
if [[ ! -d ".git" ]]; then
    echo "Error: $NOTES_DIR is not a git repository."
    exit 1
fi

# --- SYNC FROM REMOTE ---
echo "Pulling latest changes from GitHub..."
git pull origin "$(git branch --show-current)" --rebase || echo "Warning: Could not pull changes (check connection or merge conflicts)"

# --- SYNC TO REMOTE ---
# Get list of changed/new files (ignoring untracked files if desired, or including them)
# Using 'git status --short' to find changes
CHANGES=$(git status --short)

if [[ -z "$CHANGES" ]]; then
    echo "No changes detected."
    exit 0
fi

# Extract filenames for the commit message
# awk '{print $NF}' extracts the last column, which is the filename
FILENAMES=$(echo "$CHANGES" | awk '{print $NF}' | tr '\n' ' ' | sed 's/ $//')

echo "Changes detected in: $FILENAMES"

# Add all changes
git add .

# Commit with the list of filenames
COMMIT_MSG="Synced: $FILENAMES"
git commit -m "$COMMIT_MSG"

# Detect current branch
BRANCH=$(git branch --show-current)

# Push to remote
echo "Pushing to GitHub (branch: $BRANCH)..."
git push origin "$BRANCH"

echo "Done!"
