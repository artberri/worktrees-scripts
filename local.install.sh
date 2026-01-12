#!/usr/bin/env bash
# Define scripts to work with
SCRIPTS=("wtadd.sh" "wtremove.sh" "wtclone.sh" "wtlist.sh")

# Define the destination directory
DEST_DIR="$HOME/.local/bin"

# Get the directory where this script is located
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# Create the destination directory if it does not exist
mkdir -p "$DEST_DIR"

for script in "${SCRIPTS[@]}"; do
  # Check if the script exists in the local directory
  if [ ! -f "$SCRIPT_DIR/$script" ]; then
    echo "Error: Script $script not found in $SCRIPT_DIR"
    exit 1
  fi

  # Copy the specified shell scripts to the destination directory
  cp "$SCRIPT_DIR/$script" "$DEST_DIR"

  # Add execute permissions to the scripts
  chmod +x "$DEST_DIR/$script"

  # Add git aliases for each script
  script_name=$(basename "$script" .sh)
  git config --global alias."$script_name" "!$DEST_DIR/$script"
done

# Notify the user
echo "Shell scripts have been installed and configured as git aliases from local repository."
