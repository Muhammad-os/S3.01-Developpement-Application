# Livrable 11 : Prototypage de l'application — AISM Films

**Projet :** SAÉ 3.01 – Système d'information sur le cinéma et l'audiovisuel  
**Équipe (Groupe B) :** Shayan ISSAC, Ilyass EL FARDI, Muhammad Mousa MOHAMMED, Alex DRUZ-HARTMANN  

---

## 1. Liste des tâches à effectuer par l'utilisateur

L'application **AISM Films** permet aux visiteurs d'explorer une base de données cinématographique enrichie à travers les actions suivantes :

* **Consulter l'accueil et les tendances :** Découvrir les films à l'affiche, les films tendances et les personnalités populaires dès l'arrivée sur le site.
* **Effectuer une recherche simple :** Rechercher rapidement un film, une série ou une personne depuis la barre de recherche présente dans l'en-tête de toutes les pages.
* **Effectuer une recherche avancée :** Filtrer les résultats (par type d'œuvre, genre ou plage de dates), activer la recherche approximative (tolérance aux fautes de frappe) et trier les résultats (par date de sortie, note ou ordre alphabétique).
* **Consulter une fiche Film :** Visualiser les informations détaillées d'un film (affiche, bande-annonce, date de sortie, durée, genres, synopsis, réalisateurs, scénaristes, films similaires et casting cliquable).
* **Consulter une fiche Série :** Accéder aux informations générales d'une série, naviguer entre les différentes saisons via des onglets dédiés et consulter le détail de chaque épisode (numéro, titre, note, résumé, date de diffusion).
* **Consulter une fiche Personne :** Découvrir la biographie, les informations personnelles (date et lieu de naissance, taille, noms alternatifs) et la filmographie cliquable d'un acteur ou réalisateur.
* **Naviguer par rebond :** Passer directement d'une fiche œuvre à la fiche d'un acteur du casting, et inversement d'une fiche personne vers ses films les mieux notés.
* **Gérer une Wishlist locale :** Ajouter ou retirer des films et séries dans « Ma Wishlist » (sauvegardée localement sur le navigateur, sans création de compte ni collecte de données personnelles).
* **Trouver les éléments en commun :** Sélectionner deux personnes pour afficher leurs œuvres communes, ou sélectionner deux œuvres pour lister les personnes ayant participé aux deux.
* **Calculer un rapprochement (plus court chemin) :** Sélectionner deux entités (deux acteurs ou deux films) pour afficher la chaîne de relations la plus courte qui les relie.
* **Consulter les pages légales et crédits :** Accéder aux mentions légales, aux sources des données et aux règles de confidentialité depuis le pied de page.

---

## 2. User Stories (synthèse du Livrable 9)

### Profil 1 : Le grand public (utilisateur occasionnel)
*En tant que* visiteur occasionnel, *je veux* voir dès la page d'accueil les films et acteurs tendances *afin de* trouver rapidement une idée de film à regarder.
*En tant que* visiteur, *je veux* consulter la fiche d'un film ou d'une série avec son synopsis, sa bande-annonce et son casting *afin de* savoir de quoi parle l'œuvre avant de la visionner.
*En tant que* visiteur, *je veux* pouvoir enregistrer des œuvres dans ma wishlist sans avoir à créer de compte *afin de* retrouver mes envies de visionnage tout en protégeant mes données personnelles.

### Profil 2 : Le cinéphile passionné
 *En tant que* cinéphile, *je veux* naviguer d'un acteur vers sa filmographie puis vers d'autres films similaires *afin d'*explorer en profondeur l'univers d'un artiste.
*En tant que* cinéphile, *je veux* que le moteur de recherche tolère les fautes de frappe dans les noms étrangers ou complexes *afin de* retrouver une œuvre même si j'orthographie mal son titre.
*En tant que* cinéphile, *je veux* comparer deux acteurs ou deux réalisateurs *afin de* connaître tous les films sur lesquels ils ont collaboré.
*En tant que* cinéphile, *je veux* connaître le chemin le plus court reliant deux acteurs à travers leurs films *afin de* découvrir les liens cachés entre différentes générations du cinéma.

### Profil 3 : Le professionnel ou chercheur du cinéma
*En tant que* professionnel du secteur, *je veux* filtrer les recherches par plage d'années et trier les résultats *afin d'*analyser précisément la production cinématographique sur une période donnée.
*En tant que* professionnel, *je veux* accéder au détail complet des saisons et épisodes d'une série ainsi qu'à l'équipe technique (réalisateurs, scénaristes) *afin de* disposer d'une fiche de référence fiable.

---

## 3. Scénarios d'utilisation

### Scénario 1 : Découverte d'un film et navigation par rebond vers un acteur
1. **Arrivée sur l'accueil :** L'utilisateur arrive sur la page principale d'**AISM Films**. Il aperçoit la bannière mise en avant (*Avengers : Doomsday*) ainsi que les carrousels *Films Tendances* et *Acteurs Tendances*.
2. **Ajout à la wishlist :** Il clique sur le bouton `+` d'une affiche dans les tendances pour l'ajouter à *Ma Wishlist*.
3. **Consultation de la fiche film :** Il clique sur *Avengers : Doomsday*. La page affiche les métadonnées (date, durée, genres), la bande-annonce, le synopsis, les réalisateurs et le casting sous forme de vignettes rondes.
4. **Navigation vers une fiche personne :** Dans la section *Casting*, il clique sur *Robert Downey Jr.* Il est redirigé vers la fiche complète de l'acteur (biographie, détails personnels) et clique ensuite sur *Oppenheimer* dans la rubrique *Films les mieux notés*.

### Scénario 2 : Exploration d'une série et de ses épisodes
1. **Recherche :** L'utilisateur tape « The Walking Dead » dans la barre de recherche de l'en-tête.
2. **Consultation de la fiche série :** Il ouvre la fiche de la série, visualise la note globale (8,1/10), le nombre de saisons (11 saisons) et le synopsis.
3. **Navigation par saison :** Il sélectionne l'onglet *Saison 1*. La liste des épisodes s'affiche avec pour chacun son numéro, son titre (*Days Gone Bye*, *Guts*, *Tell it to the frogs*), sa note, son résumé et sa date de diffusion.

### Scénario 3 : Recherche approximative et croisement de données
1. **Recherche avancée :** L'utilisateur clique sur *Recherche avancée* dans la barre de navigation.
2. **Saisie avec faute de frappe :** Il saisit un nom approximatif (ex. « Tarantno ») avec l'option de recherche approximative activée et filtre par période.
3. **Analyse de liens :** Il se rend ensuite sur l'outil de rapprochement pour afficher la chaîne la plus courte reliant deux acteurs choisis via leurs films communs.

---

## 4. Architecture des écrans maquetés

Le prototype est structuré autour d'une navigation uniforme comprenant un **en-tête fixe** (logo AISM Films, barre de recherche globale, liens *Recherche avancée*, *Catalogue*, *Ma Wishlist*) et un **pied de page complet** (navigation rapide, réseaux sociaux, *Conditions d'Utilisation*, *Mentions Légales*, *Sources et Crédits*, *Confidentialité*, *Sécurité*).

Les écrans principaux conçus sont :
1. **Page d'accueil :** Carrousel héroïque en haut de page, grille *Films Tendances* (cartes avec bouton d'ajout rapide `+`) et ligne *Acteurs Tendances* (portraits circulaires).
2. **Fiche Film :** En-tête titre/métadonnées, affiche officielle à gauche, lecteur vidéo bande-annonce et synopsis à droite, crédits de réalisation/scénario, carrousel *Films Similaires* et carrousel *Casting*.
3. **Fiche Série :** Structure harmonisée avec la fiche film, enrichie d'un sélecteur d'onglets par saison (*Saison 1* à *Saison N*) et de cartes horizontales détaillant chaque épisode.
4. **Fiche Personne :** Portrait à gauche, aperçu du prochain film à droite, biographie complète, bloc *Détails Personnels* et grille *Films les mieux notés* avec badge de note étoilée.
5. **Mentions Légales :** Présentation du cadre pédagogique de la SAÉ 3.01, de l'hébergement IUT, des sources de données et de la politique RGPD sans collecte de données personnelles.
6. **Écrans fonctionnels (Recherche avancée, Éléments en commun, Rapprochement) :** Interfaces dédiées aux formulaires de filtrage, de comparaison double et d'affichage du graphe de relation.

---

## 5. Choix graphiques et Design (UI/UX)

* **Identité visuelle et palette de couleurs :** Nous avons opté pour un **thème sombre** (fond noir `#000000` et cartes violet très foncé `#160B28`) rehaussé d'accents **violet électrique** (`#7C3AED` / `#8B5CF6`) et de typographies blanches. Ce contraste élevé rappelle l'ambiance des salles de cinéma et met en valeur les couleurs des affiches de films.
* **Hiérarchie et lisibilité :** Les contenus sont organisés en sections distinctes avec des cartes aux coins arrondis et des visuels homogènes (rectangles verticaux pour les affiches d'œuvres, cercles entourés d'un liseré violet pour les portraits des personnalités).
* **Intégration technique prévue (Bootstrap) :** La disposition en grilles et en cartes a été pensée pour être facilement transposée avec le framework **Bootstrap** lors du développement de l'application.
* **Respect du RGPD (Privacy by Design) :** Conformément aux choix définis dans le Livrable 4, aucun bouton *Connexion* ou *Inscription* n'est présent sur l'interface. L'application ne collecte aucune donnée personnelle et stocke uniquement les préférences de wishlist en local sur le navigateur de l'utilisateur.

---

## 6. Sources des données, crédits et licences

Aucune image générée par intelligence artificielle n'est utilisée dans ce prototype. L'ensemble des ressources externes utilisées respecte les conditions d'attribution suivantes :

* **Données cinématographiques principales :** Jeux de données publics **IMDb** (`imdb.com/interfaces`), utilisés conformément aux conditions d'utilisation non commerciale d'IMDb.
* **Enrichissement visuel et textuel (affiches, portraits, synopsis) :** API **TMDB (The Movie Database)** (`themoviedb.org`), utilisée dans un cadre éducatif et non commercial avec mention de la source.
* **Icônes d'interface (lecture vidéo, étoiles de notation, recherche, réseaux sociaux) :** Bibliothèque **Bootstrap Icons** (`icons.getbootstrap.com`), distribuée sous **licence libre MIT**.
* **Framework CSS :** **Bootstrap 5** (`getbootstrap.com`), distribué sous **licence libre MIT**.
