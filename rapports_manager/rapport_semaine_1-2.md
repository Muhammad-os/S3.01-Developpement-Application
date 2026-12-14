# Rapport Manager - Semaine 1 et 2

## 1. Synthèse de la période
L'objectif principal de ces deux premières semaines était de poser des fondations techniques et organisationnelles solides pour permettre à l'équipe de travailler efficacement. En tant que manager, j'ai principalement voulu que nous ayons tous accès aux mêmes environnements de travail et la structuration claire des livrables.


## 2. Actions réalisées en tant que Manager

### A. Mise en place d'un environnement de travail unifié (DevOps & Git)
Pour éviter les problèmes de compatibilité entre les différents ordinateurs des membres de l'équipe, j'ai pris différentes mesures :
* **Orchestration via Docker :** J'ai pris l'initiative de mettre en place une configuration Docker qui intègre Apache 2, PHP 8.2 et PostgreSQL 15. Chaque membre peut désormais lancer l'infrastructure complète en une seule commande.
* **Gestion du dépôt GitHub :** J'ai structuré l'arborescence globale du dépôt.


### B. Pilotage des Livrables et Répartition des Tâches
* **Coordination des rendus :** Répartition et suivi des premiers livrables : organisation et gestion de projet, analyse juridique, environnement technique et définition des objectifs du site.
* **Suivi individuel :** Mise en place et structuration des journaux de bord individuels pour assurer le suivi du travail de chacun.
* **Planification et parallélisation :** Organisation du travail en binôme sur la base de données pour optimiser notre temps et répartition des livrables 6 et 9.


## 3. Difficultés rencontrées et Solutions apportées
* **Synchronisation Git en équipe :** Apparition de rejets lors des envois, `fetch first`, dus au travail simultané sur la branche principale. *Solution :* Réflexe de faire `git pull` avant chaque session de travail et de push.
* **Particularité des données IMDb :** Présence de valeurs nulles notées `\N` et listes séparées par des virgules. *Solution :* Importer d'abord dans des tables temporaires puis de les modifier en SQL.

---

## 4. Objectifs pour la suite (Semaine 3)
1. Engager le Livrable 5 : analyser les fichiers TSV d'IMDb et concevoir le schéma SQL de la base de données.
2. Répartir le travail des différents livrables et au sein de ces derniers.
