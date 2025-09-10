#!/bin/bash
set -e

echo "🔧 Configuration macOS pour React Native - Résolution EMFILE"

# 1. Installation de watchman
echo "📦 Installation de watchman..."
if ! command -v watchman &> /dev/null; then
    brew install watchman
else
    echo "✅ Watchman déjà installé"
fi

# 2. Création du plist pour les limites de fichiers
echo "📝 Création du plist pour les limites de fichiers..."
mkdir -p ~/Library/LaunchAgents

cat > ~/Library/LaunchAgents/limit.maxfiles.plist << 'EOF'
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
    <key>Label</key>
    <string>limit.maxfiles</string>
    <key>ProgramArguments</key>
    <array>
        <string>launchctl</string>
        <string>limit</string>
        <string>maxfiles</string>
        <string>65536</string>
        <string>65536</string>
    </array>
    <key>RunAtLoad</key>
    <true/>
    <key>ServiceIPC</key>
    <false/>
</dict>
</plist>
EOF

# 3. Chargement du plist
echo "🔄 Chargement du plist..."
launchctl load ~/Library/LaunchAgents/limit.maxfiles.plist
launchctl limit maxfiles 65536 65536

# 4. Redémarrage de watchman
echo "🔄 Redémarrage de watchman..."
watchman shutdown-server
sleep 2
watchman watch-project ~/TravelAppNew

# 5. Nettoyage Metro
echo "🧹 Nettoyage Metro..."
cd ~/TravelAppNew
npx react-native start --reset-cache --port 8081 &
METRO_PID=$!
sleep 3
kill $METRO_PID 2>/dev/null || true

# 6. Nettoyage et réinstallation des pods
echo "🍎 Nettoyage et réinstallation des pods iOS..."
cd ~/TravelAppNew/ios
rm -rf Pods Podfile.lock
pod deintegrate
pod install --repo-update

# 7. Vérification des limites
echo "✅ Vérification des limites..."
echo "Limites actuelles:"
launchctl limit maxfiles
ulimit -n

echo "🎉 Configuration terminée!"
echo "Vous pouvez maintenant lancer: cd ~/TravelAppNew && npm start"
