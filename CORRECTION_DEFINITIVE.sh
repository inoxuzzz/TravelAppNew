#!/bin/bash
set -e

echo "🚨 CORRECTION DÉFINITIVE - Toutes les erreurs"

# 1. Arrêt de tous les processus
echo "🛑 Arrêt de tous les processus..."
pkill -f "react-native" || true
pkill -f "Metro" || true
pkill -f "xcodebuild" || true
sleep 2

# 2. Nettoyage complet
echo "🧹 Nettoyage complet..."
cd ~/TravelAppNew
rm -rf node_modules
rm -rf ios/Pods
rm -rf ios/Podfile.lock
rm -rf ~/Library/Developer/Xcode/DerivedData/*
rm -rf /tmp/metro-*
rm -rf /tmp/react-*

# 3. Configuration des limites
echo "🔧 Configuration des limites..."
sudo launchctl limit maxfiles 65536 65536
ulimit -n 65536

# 4. Installation des dépendances
echo "📦 Installation des dépendances..."
npm install

# 5. Podfile corrigé pour éviter les doublons Folly
echo "📝 Création du Podfile corrigé..."
cat > ios/Podfile << 'EOF'
require_relative '../node_modules/react-native/scripts/react_native_pods'
require_relative '../node_modules/@react-native-community/cli-platform-ios/native_modules'

platform :ios, '15.0'
prepare_react_native_project!

# Hermes est activé par défaut avec la nouvelle architecture
# Si vous voulez désactiver Hermes, changez la ligne ci-dessous à `false` et mettez à jour le fichier Podfile
hermes_enabled = true

target 'TravelAppNew' do
  config = use_native_modules!

  # Flags change depending on the env values.
  flags = get_default_flags()

  use_react_native!(
    :path => config[:reactNativePath],
    # Hermes est maintenant activé par défaut avec la nouvelle architecture
    :hermes_enabled => hermes_enabled,
    :fabric_enabled => flags[:fabric_enabled],
    # Activer Turbo Modules
    :new_arch_enabled => flags[:new_arch_enabled],
    :app_clip_paths => flags[:app_clip_paths],
    :production => false, # Modifier à `true` pour une build de production
  )

  target 'TravelAppNewTests' do
    inherit! :complete
    # Pods for testing
  end

  post_install do |installer|
    # https://github.com/facebook/react-native/blob/main/packages/react-native/scripts/react_native_pods.rb#L197-L202
    react_native_post_install(
      installer,
      config[:reactNativePath],
      :mac_catalyst_enabled => false
    )
    __apply_Xcode_12_5_M1_post_install_workaround(installer)
    
    # Correction des symboles dupliqués Folly
    installer.pods_project.targets.each do |target|
      target.build_configurations.each do |config|
        config.build_settings['EXCLUDED_ARCHS[sdk=iphonesimulator*]'] = 'arm64'
        config.build_settings['IPHONEOS_DEPLOYMENT_TARGET'] = '15.0'
        config.build_settings['GCC_PREPROCESSOR_DEFINITIONS'] ||= ['$(inherited)']
        config.build_settings['GCC_PREPROCESSOR_DEFINITIONS'] << 'FOLLY_NO_CONFIG=1'
        config.build_settings['GCC_PREPROCESSOR_DEFINITIONS'] << 'FOLLY_MOBILE=1'
        config.build_settings['GCC_PREPROCESSOR_DEFINITIONS'] << 'FOLLY_USE_LIBCPP=1'
        config.build_settings['GCC_PREPROCESSOR_DEFINITIONS'] << 'FOLLY_CFG_NO_COROUTINES=1'
      end
    end
  end
end
EOF

# 6. Installation des pods
echo "🍎 Installation des pods..."
cd ios
pod deintegrate
pod install --repo-update

# 7. Test de Metro
echo "🚀 Test de Metro..."
cd ..
npx react-native start --port 8081 --reset-cache &
METRO_PID=$!
sleep 10

# 8. Vérification
echo "✅ Vérification..."
curl -s http://localhost:8081/status && echo "Metro OK!" || echo "Metro KO"

echo "🎉 CORRECTION TERMINÉE !"
echo "📱 Maintenant dans Xcode:"
echo "1. Ouvrez ios/TravelAppNew.xcworkspace"
echo "2. Sélectionnez votre iPhone"
echo "3. Cliquez sur Play (▶️)"
