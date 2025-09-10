# TravelAppNew - React Native iOS

## 🚀 Déploiement automatique avec GitHub Actions

### Configuration requise :
1. **Secrets GitHub** (dans Settings > Secrets and variables > Actions) :
   - `APPLE_TEAM_ID` : Votre Team ID Apple
   - `APPSTORE_ISSUER_ID` : Issuer ID de votre App Store Connect
   - `APPSTORE_KEY_ID` : Key ID de votre App Store Connect
   - `APPSTORE_PRIVATE_KEY` : Clé privée de votre App Store Connect

### Commandes disponibles :
```bash
# Démarrage Metro
npm run start

# Build iOS Debug (simulateur)
npm run build:ios:debug

# Build iOS Release (App Store)
npm run build:ios:release

# Nettoyage complet
npm run clean

# Installation pods
npm run pod:install
```

### Workflow GitHub Actions :
- **Push sur main** → Build automatique
- **Workflow manuel** → `gh workflow run ios-build.yml`
- **Résultat** → IPA uploadé sur TestFlight

### Structure du projet :
```
TravelAppNew/
├── .github/workflows/ios-build.yml  # Workflow CI/CD
├── ios/
│   ├── Podfile                      # Configuration CocoaPods
│   ├── ExportOptions.plist          # Options d'export App Store
│   └── TravelAppNew.xcworkspace     # Projet Xcode
├── App.js                           # Application React Native
└── package.json                     # Scripts et dépendances
```

## ✅ Problèmes résolus :
- ❌ Erreurs EMFILE Metro → ✅ Workflow GitHub Actions
- ❌ Symboles dupliqués Folly → ✅ Podfile corrigé
- ❌ Warnings Xcode → ✅ Configuration optimisée
- ❌ Build local instable → ✅ Build cloud fiable