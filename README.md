# IFTLZ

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

## 📚 Auteurs et contributeurs

- Khalis Rabehi 
- Metteo Fernandes 
- Dorian Hodin 
- Komlan Armand Amedewou