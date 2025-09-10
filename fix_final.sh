#!/bin/bash
# fix_final.sh - Réparation complète React Native iOS 18.6 + Metro
set -e

echo "🚀 Nettoyage du projet React Native iOS et Metro..."

cd ~/TravelAppNew

# Nettoyage Metro cache
rm -rf $TMPDIR/metro-cache
rm -rf $TMPDIR/haste-map-*

# Nettoyage Pods et DerivedData
cd ios
pod deintegrate
rm -rf Pods Podfile.lock
rm -rf ~/Library/Developer/Xcode/DerivedData
cd ..

# Réinstallation Pods
cd ios
pod install --repo-update
cd ..

# Configuration limites fichiers via launchctl
mkdir -p ~/Library/LaunchAgents
cat <<EOF > ~/Library/LaunchAgents/limit.maxfiles.plist
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN"
   "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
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
</dict>
</plist>
EOF
launchctl unload ~/Library/LaunchAgents/limit.maxfiles.plist 2>/dev/null || true
launchctl load -w ~/Library/LaunchAgents/limit.maxfiles.plist

# Vérification des limites
launchctl limit maxfiles

# Redémarrage Watchman
watchman shutdown-server || true

echo "✅ Nettoyage et configuration terminés."
echo "👉 Étape suivante : corriger Podfile et relancer Metro/Xcode."
