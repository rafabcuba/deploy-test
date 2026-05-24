#!/bin/bash
# Simula el despliegue localmente (útil para pruebas sin GitHub Actions)

REPO_URL="git@github.com:rafabcuba/deploy-test.git"
BRANCH="release"
TARGET_DIR="/home/rbg/odoo/deploy-test/addons"
TEMP_CLONE="/tmp/deploy-test-$$"

set -e

echo "🔁 Simulating deployment from $BRANCH to $TARGET_DIR"

# Clonar solo la rama release
git clone --depth 1 --branch $BRANCH $REPO_URL $TEMP_CLONE

# Backup
if [ -d "$TARGET_DIR/backup" ]; then
    rm -rf "$TARGET_DIR/backup"
fi
if [ -d "$TARGET_DIR/current" ]; then
    mv "$TARGET_DIR/current" "$TARGET_DIR/backup"
fi

mkdir -p "$TARGET_DIR/current"

# Copiar archivos
rsync -av --exclude='.git' --exclude='.github' "$TEMP_CLONE/" "$TARGET_DIR/current/"
cp -rf "$TARGET_DIR/current/"* "$TARGET_DIR/"

# Cleanup
rm -rf $TEMP_CLONE

echo "✅ Simulated deployment complete"