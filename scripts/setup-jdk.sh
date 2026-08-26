#!/usr/bin/env bash
# Réinstalle un JDK 17 portable dans ~/sgoinfre (pas de sudo requis) et
# maintient un lien symbolique stable "current" vers la version installée.
#
# À relancer si ~/sgoinfre a été nettoyé, ou sur un nouveau poste où
# ~/sgoinfre/jdk17 n'existe pas encore.
#
# android/gradle.properties pointe sur ce lien "current" plutôt que sur un
# dossier versionné (jdk-17.x.y+z) — donc il n'a jamais besoin d'être
# modifié, même après une réinstallation ou une mise à jour de version.

set -euo pipefail

JDK_DIR="$HOME/sgoinfre/jdk17"
ARCHIVE="$JDK_DIR/jdk17.tar.gz"
URL="https://api.adoptium.net/v3/binary/latest/17/ga/linux/x64/jdk/hotspot/normal/eclipse?project=jdk"

mkdir -p "$JDK_DIR"

echo "Téléchargement du JDK 17 (Eclipse Temurin, dernière build stable)..."
curl -L -o "$ARCHIVE" "$URL"

echo "Extraction..."
tar -xzf "$ARCHIVE" -C "$JDK_DIR"
rm "$ARCHIVE"

NEW_JDK=$(find "$JDK_DIR" -maxdepth 1 -type d -name 'jdk-17*' | sort -V | tail -n 1)

if [ -z "$NEW_JDK" ]; then
  echo "Erreur : aucun dossier jdk-17* trouvé après extraction." >&2
  exit 1
fi

echo "Mise à jour du lien symbolique : $JDK_DIR/current -> $NEW_JDK"
ln -sfn "$NEW_JDK" "$JDK_DIR/current"

echo "Terminé. JDK disponible dans : $JDK_DIR/current"
