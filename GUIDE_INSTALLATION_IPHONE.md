# 📱 Guide d'Installation sur iPhone - TravelApp

## 🎯 **Configuration pour votre iPhone XR**

Votre iPhone XR est détecté et prêt pour l'installation !

---

## 🔧 **Étape 1 : Configuration de la signature dans Xcode**

**Xcode est maintenant ouvert** avec votre projet. Suivez ces étapes :

### **1.1 Configuration du projet**
1. **Sélectionnez** le projet `TravelAppNew` dans le navigateur (icône bleue)
2. **Sélectionnez** la cible `TravelAppNew` (pas le projet)
3. **Allez** dans l'onglet "Signing & Capabilities"

### **1.2 Configuration de la signature**
1. **Cochez** "Automatically manage signing"
2. **Sélectionnez** votre Apple ID dans le menu déroulant "Team"
3. **Vérifiez** que le Bundle Identifier est : `com.tobiashofmann.travelappnew`
4. **Si erreur** : Changez le Bundle ID en `com.tobiashofmann.travelappnew2`

### **1.3 Configuration de la destination**
1. **Sélectionnez** votre iPhone XR comme destination (en haut à gauche)
2. **Vérifiez** que l'iPhone est bien connecté et déverrouillé

---

## 📱 **Étape 2 : Installation sur iPhone**

### **2.1 Préparation de l'iPhone**
1. **Déverrouillez** votre iPhone
2. **Faites confiance** à cet ordinateur si demandé
3. **Activez** le mode développeur : Réglages > Confidentialité et sécurité > Mode développeur

### **2.2 Build et installation**
1. **Cliquez** sur le bouton Play (▶️) dans Xcode
2. **Attendez** la compilation (peut prendre 2-3 minutes)
3. **Acceptez** les certificats de développeur sur l'iPhone si demandé

---

## 🚀 **Étape 3 : Démarrage de l'application**

### **3.1 Serveur Metro (OBLIGATOIRE)**
```bash
cd ~/TravelAppNew
ulimit -n 65536
npx react-native start
```

### **3.2 Lancement de l'application**
1. **Ouvrez** l'application TravelAppNew sur votre iPhone
2. **L'application** se connectera automatiquement au serveur Metro
3. **Vous verrez** votre interface React Native !

---

## 🔧 **Résolution des problèmes**

### **Erreur : "Signing for TravelAppNew requires a development team"**
**Solution :**
1. Allez dans Xcode → Preferences → Accounts
2. Ajoutez votre Apple ID
3. Reconfigurez la signature

### **Erreur : "Bundle identifier already exists"**
**Solution :**
1. Changez le Bundle ID en `com.tobiashofmann.travelappnew2`
2. Ou utilisez votre nom : `com.tobiashofmann.travelapp`

### **Erreur : "Could not connect to the server"**
**Solution :**
1. Vérifiez que le serveur Metro est démarré
2. Vérifiez que l'iPhone et le Mac sont sur le même réseau WiFi
3. Redémarrez le serveur Metro

### **Erreur : "Device not found"**
**Solution :**
1. Vérifiez que l'iPhone est connecté via USB
2. Déverrouillez l'iPhone
3. Faites confiance à cet ordinateur

---

## ✅ **Vérification du succès**

Si tout fonctionne, vous devriez voir :
- ✅ **Build réussi** dans Xcode
- ✅ **Application installée** sur votre iPhone
- ✅ **Interface React Native** qui s'affiche
- ✅ **Hot Reload** fonctionnel (modifiez App.js et voyez les changements)

---

## 🎉 **Félicitations !**

Votre TravelApp est maintenant installée et fonctionnelle sur votre iPhone XR !

**Bon développement !** 🚀
