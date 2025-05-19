<div align = center>

<img src="iftlz/assets/logo.png" width="50%" alt="logo">

</div>




<div align = center>


# **IFTLZ**
![GitLab](https://img.shields.io/badge/gitlab-%23181717.svg?style=for-the-badge&logo=gitlab&logoColor=white)
![Flutter](https://img.shields.io/badge/Flutter-%2302569B.svg?style=for-the-badge&logo=Flutter&logoColor=white)
![Android](https://img.shields.io/badge/Android-3DDC84?style=for-the-badge&logo=android&logoColor=white)
![Android Studio](https://img.shields.io/badge/android%20studio-346ac1?style=for-the-badge&logo=android%20studio&logoColor=white)
![iOS](https://img.shields.io/badge/iOS-000000?style=for-the-badge&logo=ios&logoColor=white)
![Dart](https://img.shields.io/badge/dart-%230175C2.svg?style=for-the-badge&logo=dart&logoColor=white)
</div>

Bienvenue sur le dépôt Git de **IFTLZ**, un projet académique réalisé dans le cadre de la **SAE du 6ème semestre** à l'**ISIMA** de Clermont-Ferrand.

## 📱 Présentation du projet

L'objectif de ce projet est de **recréer une application similaire à Shazam**, en exploitant les techniques vues durant le cours de **Traitement Numérique du Signal (TNS)**.  
L'application est baptisée **IFTLZ**.

Elle repose sur une **modélisation préalable** établie par **Vincent Astolfi** et **Axel De La Fuente**, et met en œuvre différentes technologies pour permettre l'identification de morceaux audio.

## 🏗️ Architecture de l'application

Le projet se compose de deux grandes parties :

### 1. **Application mobile Flutter**
- Interface utilisateur permettant d'enregistrer un extrait sonore.
- Envoi de cet extrait à une API backend.
- Affichage des résultats de la recherche (titre, artiste, etc.).
- Gestion d'utilisateurs.
- _Ajout de musique dans la base de données._

### 2. **Backend Python + API**
- Réception et traitement des échantillons audio.
- Analyse du signal grâce aux algorithmes de TNS développés dans le cadre du projet.
- Recherche de correspondances dans une **base de données audio**.
- Réponse vers l'application Flutter avec les informations sur le morceau identifié.

## ⚙️ Fonctionnalités principales

- Enregistrement d'un extrait audio via l'application mobile.
- Extraction des empreintes audio (fingerprinting).
- Comparaison et recherche rapide dans une base de données.
- Renvoi des informations de correspondance (titre, artiste...).
- Interface utilisateur simple et ergonomique.

## 🛠️ Technologies utilisées

| Composant           | Technologie        |
|---------------------|--------------------|
| Application mobile  | Flutter            |
| Backend & API       | Python (FastAPI)   |
| Traitement du signal| NumPy, SciPy       |
| Base de données     | MariaDB            |

Pour plus d'informations sur les technologies et comment les installer, consulter <a href="doc/setup.md">la doc setup.md</a>


## 📚 Auteurs et contributeurs

- Khalis RABEHI : khalis.rabehi@etu.uca.fr
- Armand AMEDEWOU : komlan.amedewou@etu.uca.fr
- Matteo FERNANDES : matteo.fernandes2@etu.uca.fr
- Dorian HODIN : dorian.hodin@etu.uca.fr


<div align="center">
<a href = "https://gitlab.isima.fr/khrabehi">
<img src="https://gitlab.isima.fr/uploads/-/system/user/avatar/2092/avatar.png?width=192" width="50" >
</a>
<a href = "https://gitlab.isima.fr/koamedewou">
<img src="https://secure.gravatar.com/avatar/57598ced81ec0cc60ea17a98545092610c5fcb9c4a6b0958bad2a2541ba65560?s=384&d=identicon" width="50" >
</a>
<a href = "https://gitlab.isima.fr/mafernande36">
<img src="https://gitlab.isima.fr/uploads/-/system/user/avatar/2080/avatar.png?width=192" width="50" >
</a>
<a href = "https://gitlab.isima.fr/dohodin">
<img src="https://gitlab.isima.fr/uploads/-/system/user/avatar/2202/avatar.png?width=192" width="50" >
</a>
</div>