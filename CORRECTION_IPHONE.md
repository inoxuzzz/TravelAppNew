# 🍎 Correction - Application ne se lance pas sur iPhone

## ❌ **Problème identifié :**
- Metro fonctionne ✅
- iPhone détecté ✅
- Mais l'application ne se lance pas ❌

## ✅ **Solution dans Xcode :**

### **Étape 1 : Configuration Signing & Capabilities**
1. **Dans Xcode**, sélectionnez le projet **TravelAppNew**
2. **Allez** dans **"Signing & Capabilities"**
3. **Cochez** **"Automatically manage signing"**
4. **Sélectionnez** votre Apple ID dans **"Team"**
5. **Changez** le Bundle ID en `com.tobiashofmann.travelappnew`

### **Étape 2 : Sélection de la destination**
1. **Cliquez** sur le sélecteur de destination (à côté du bouton Play)
2. **Sélectionnez** votre iPhone (pas le simulateur)
3. **Vérifiez** que votre iPhone est bien connecté via USB

### **Étape 3 : Build et installation**
1. **Cliquez** sur **Play (▶️)** dans Xcode
2. **Attendez** la compilation
3. **L'application** devrait s'installer sur votre iPhone

### **Étape 4 : Si l'erreur persiste**
1. **Dans Xcode**, allez dans **"Build Phases"**
2. **Trouvez** **"Bundle React Native code and images"**
3. **Décochez** temporairement cette phase
4. **Relancez** le build

## 🔧 **Alternative - Command line :**

```bash
# Build direct pour iPhone
cd ~/TravelAppNew
npx react-native run-ios --device "iPhone de Tobias"
```

## 📱 **Vérifications iPhone :**
1. **iPhone déverrouillé** et connecté via USB
2. **Mode développeur activé** (si demandé)
3. **Confiance** accordée à l'ordinateur

**L'application devrait maintenant s'installer et se lancer sur votre iPhone !** 🚀
