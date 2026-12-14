#!/bin/bash
# Push CN-Lab-02 project files to https://github.com/BarlaRamcharan/CN-Lab-02
# Run this from the folder that contains first_program_client.py,
# first_program_server.py, README.md, .gitignore and screenshots/

set -e

REPO_URL="https://github.com/BarlaRamcharan/CN-Lab-02.git"
SRC_DIR="$(cd "$(dirname "$0")" && pwd)"
WORK_DIR="$(mktemp -d)/CN-Lab-02"

# Change these to your own name and email
GIT_NAME="Barla Ramcharan Mudhiraj"
GIT_EMAIL="barlaramcharanmudhiraj@gmail.com"

echo ">> Cloning repo..."
git clone "$REPO_URL" "$WORK_DIR"
cd "$WORK_DIR"

echo ">> Setting git identity..."
git config user.name "$GIT_NAME"
git config user.email "$GIT_EMAIL"

echo ">> Copying project files..."
cp "$SRC_DIR/first_program_client.py" .
cp "$SRC_DIR/first_program_server.py" .
cp "$SRC_DIR/README.md" .
cp "$SRC_DIR/.gitignore" .
cp -r "$SRC_DIR/screenshots" .

echo ">> Committing..."
git add .
if git diff --cached --quiet; then
    echo "No changes to commit."
    exit 0
fi
git commit -m "Add DNS resolver client/server with screenshots"

echo ">> Pushing to GitHub..."
git push origin main

echo ">> Done! Check: https://github.com/BarlaRamcharan/CN-Lab-02"
