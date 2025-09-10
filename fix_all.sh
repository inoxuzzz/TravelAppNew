#!/bin/bash
set -e

echo "🔧 Configuration complète React Native - Résolution de tous les problèmes"

# 1. Installation et configuration de watchman
echo "📦 Installation de watchman..."
if ! command -v watchman &> /dev/null; then
    brew install watchman
else
    echo "✅ Watchman déjà installé"
fi

# 2. Configuration des limites système
echo "🔧 Configuration des limites système..."
sudo launchctl limit maxfiles 65536 65536
ulimit -n 65536

# 3. Nettoyage complet
echo "🧹 Nettoyage complet des caches et builds..."
cd ~/TravelAppNew

# Nettoyage Metro
rm -rf node_modules/.cache
rm -rf /tmp/metro-*
rm -rf /tmp/react-*

# Nettoyage Xcode
rm -rf ~/Library/Developer/Xcode/DerivedData/*
rm -rf ios/build
rm -rf ios/Pods
rm -rf ios/Podfile.lock

# Nettoyage npm
rm -rf node_modules
npm cache clean --force

# 4. Réinstallation des dépendances
echo "📦 Réinstallation des dépendances..."
npm install

# 5. Configuration watchman
echo "🔄 Configuration watchman..."
watchman shutdown-server
sleep 2
watchman watch-project .

# 6. Réinstallation des pods avec configuration optimisée
echo "🍎 Réinstallation des pods iOS..."
cd ios
pod deintegrate
pod install --repo-update --clean-install

# 7. Test de Metro
echo "🚀 Test de Metro..."
cd ..
npx react-native start --reset-cache --port 8081 &
METRO_PID=$!
sleep 5
kill $METRO_PID 2>/dev/null || true

echo "✅ Configuration terminée!"
echo "Vous pouvez maintenant lancer: npm start"
