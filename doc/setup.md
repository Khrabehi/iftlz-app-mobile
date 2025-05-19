<div align = center>

<img src="../iftlz/assets/logo.png" width="50%" alt="logo">

</div>

<div align = center>


# **IFTLZ**
</div>

## 🐦 Installation de Flutter

Le projet utilise Flutter 3.29.2, que vous pouvez installer sur Windows ou sur Linux facilement.


### 🌐 Pré-requis
- Git
- Espace disque : ~2.5 Go
- Connexion Internet


## 🐧 Installation sur **Linux**

### 1. Télécharger et extraire le SDK Flutter 3.29.2
```bash
wget https://storage.googleapis.com/flutter_infra_release/releases/stable/linux/flutter_linux_3.29.2-stable.tar.xz
tar xf flutter_linux_3.29.2-stable.tar.xz
sudo mv flutter /opt/flutter
```

### 2. Ajouter Flutter au PATH

Ajoutez ceci à la fin de ~/.bashrc ou ~/.zshrc :
```bash
export PATH="$PATH:/opt/flutter/bin"
```
Puis rechargez le terminal :
```bash
source ~/.bashrc   # ou source ~/.zshrc
```

### 3. Vérifier l’installation
```bash
flutter doctor
```


## 🪟 Installation sur **Windows**

### 1. Télécharger Flutter 3.29.2
[flutter_windows_3.29.2-stable.zip](https://storage.googleapis.com/flutter_infra_release/releases/stable/windows/flutter_windows_3.29.2-stable.zip)

### 2. Extraire le ZIP
- Extraire le contenu dans `C:\src\flutter` (ou un autre dossier sans espace dans le chemin)

### 3. Ajouter Flutter au PATH
- Ouvrir **Panneau de configuration > Système > Paramètres système avancés > Variables d’environnement**
- Ajouter `C:\src\flutter\bin` à la variable **Path**

### 4. Vérifier l’installation
Ouvrir un terminal (PowerShell ou CMD) :
```powershell
flutter doctor
```


## ✅ Finaliser l'installation

Installez les dépendances manquantes listées par `flutter doctor`, comme :
- Android Studio ou Visual Studio Code
- Android SDK
- Dart plugin



## 🛠️ Configuration d'Android Studio pour Flutter

### 1. Installer Android Studio
- Télécharger : [https://developer.android.com/studio](https://developer.android.com/studio)
- Suivre les étapes d’installation classiques

### 2. Installer les plugins Flutter et Dart
- Ouvrir Android Studio
- Aller dans **Settings > Plugins**
- Rechercher **Flutter** puis cliquer sur "Install"
- Accepter d’installer aussi le plugin **Dart**
- Redémarrer Android Studio

### 3. Installer les SDK nécessaires
- Aller dans **Settings > Appearance & Behavior > System Settings > Android SDK**
- Onglet **SDK Platforms** : cocher une version Android (ex. Android 13)
- Onglet **SDK Tools** : cocher
  - Android SDK Command-line Tools
  - Android Emulator
  - Android SDK Build-Tools
  - Intel x86 Emulator Accelerator (HAXM)

### 4. Créer un émulateur Android (optionnel)
- Aller dans **Tools > Device Manager**
- Cliquer sur **Create Device**
- Choisir un modèle (ex. Pixel 5)
- Suivre les étapes pour télécharger une image système et créer l’émulateur
- Si vous souhaitez utiliser un appareil physique, vous pouvez utiliser le votre en utilisant le débogage USB ou Wifi

### 5. Mettre votre version de Flutter dans Android Studio
- Aller dans **Settings > Languages & Frameworks > Dart**
- Renseigner le chemin vers le Dart SDK, qui se trouve dans **/chemin/vers/flutter/bin/cache/dart-sdk**
- La version de Dart doit être **3.7.2** si vous avez bien suivi l'installation ci-dessus
- Ensuite aller dans  **Settings > Languages & Frameworks > Flutter** 
- Et renseigner le chemin vers le Flutter SDK, qui se trouve dans **/chemin/vers/flutter**

### 6. Vérifier avec Flutter
Dans un terminal :
```bash
flutter doctor
```
Assurez-vous que toutes les lignes sont en vert ✅

---

> 🧪 Vous pouvez maintenant lancer un projet Flutter dans Android Studio ou depuis la ligne de commande avec `flutter run`.
