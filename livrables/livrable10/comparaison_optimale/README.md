# Livrable 10 — Éléments communs dans deux listes

## Objectif

Trouver de façon optimale ce que deux éléments ont en commun dans le graphe "a joué dans" :

- **pour deux personnes, les films dans lesquels elles ont toutes les deux joué** (exemple du sujet : Thierry Lhermitte et Gérard Jugnot) ;
- **pour deux films, les personnes présentes dans les deux** (exemple : Ocean's Eleven et Ocean's Twelve).

Ce rapport s'appuie sur des requêtes SQL mesurées avec `EXPLAIN (ANALYZE, BUFFERS)`. La version PHP sera rendue plus tard (voir `php/README.md`).

## Données et environnement

La table utilisée est `acted_in(nconst, tconst)`, construite à partir de `title_principals`.

| Table | Lignes | Taille (index compris) |
|---|---:|---:|
| `title_principals` | environ 103 millions | 18 Go |
| `acted_in` | environ 11,2 millions | 1,7 Go |
| `title_basics` | 13 071 002 titres | 1,9 Go |

Passer par `acted_in` nous évite de parcourir la table la plus lourde. Elle est indexée dans les deux sens :

- clé primaire `(nconst, tconst)` (`acted_in_pkey`) : les films d'une personne ;
- index `idx_acted_in_title (tconst, nconst)` : les personnes d'un film.

Les deux listes à croiser sont lues directement dans un index et déjà triées.

| Élément | Valeur |
|---|---|
| Base | base IMDb complète, PostgreSQL 15.20 dans Docker |
| Machine | Intel Core i7-14700HX (20 cœurs, 28 threads), 31,8 Go de RAM, SSD de 1 To |
| Docker Desktop | 15,5 Gio de RAM alloués |
| Réglages | `shared_buffers` = 1 Go, `work_mem` = 64 Mo, `effective_cache_size` = 4 Go, `random_page_cost` = 4 (valeur par défaut) |
| Import complet | 6 691 s (1h52), puis `ANALYZE` |

## Principe de l'algorithme

Pour deux personnes A et B, la liste de A contient n films et celle de B en contient m. Le résultat est l'intersection des deux listes. Grace aux listes triées, il suffit de lire les deux listes dans l'index puis de les croiser.

La même chose s'applique dans l'autre sens. Pour deux films, on lit leurs listes de personnes dans `idx_acted_in_title` et on les croise.

## Les trois méthodes comparées

**`INTERSECT`**

```sql
SELECT t.tconst, t.primary_title, t.start_year
FROM title_basics t
WHERE t.tconst IN (
    SELECT tconst FROM acted_in WHERE nconst = :'a'
    INTERSECT
    SELECT tconst FROM acted_in WHERE nconst = :'b')
ORDER BY t.start_year, t.primary_title;
```

**auto-jointure**

```sql
SELECT t.tconst, t.primary_title, t.start_year
FROM acted_in a1
JOIN acted_in a2 ON a2.tconst = a1.tconst
JOIN title_basics t ON t.tconst = a1.tconst
WHERE a1.nconst = :'a' AND a2.nconst = :'b'
ORDER BY t.start_year, t.primary_title;
```

**`EXISTS`**

```sql
SELECT t.tconst, t.primary_title, t.start_year
FROM acted_in a1
JOIN title_basics t ON t.tconst = a1.tconst
WHERE a1.nconst = :'a'
  AND EXISTS (SELECT 1 FROM acted_in a2
              WHERE a2.tconst = a1.tconst AND a2.nconst = :'b')
ORDER BY t.start_year, t.primary_title;
```

Pour deux films, on filtre sur `tconst` et on joint `name_basics`.

## Complexité attendue

| Méthode | Complexité | Remarque |
|---|---|---|
| Deux boucles imbriquées | O(n × m) | point de comparaison |
| Table de hachage sur une liste | O(n + m) | mémoire proportionnelle à la plus petite liste |
| Fusion de deux listes triées | O(n + m) | pas de mémoire supplémentaire, listes déjà triées par l'index |

Chaque liste est lue dans l'index en O(log N + n), où N est la taille de `acted_in`. Le tri final du résultat (par année puis par titre) coûte O(k log k), où k est le nombre de films communs. 

Le coût total ne dépend donc que de la taille des deux listes.

## Jeux d'essais

| Cas | Personnes | Taille des listes | Films en commun |
|---|---|---:|---:|
| 1 | Thierry Lhermitte (`nm0508293`) / Gérard Jugnot (`nm0432040`) | 121 / 106 | **14** |
| 2 | Brad Pitt (`nm0000093`) / George Clooney (`nm0000123`) | 80 / 82 | **6** |
| 3 | Robert De Niro (`nm0000134`) / Al Pacino (`nm0000199`) | 122 / 73 | **4** |
| 4 | Charles Chaplin (`nm0000122`) / Timothée Chalamet (`nm3154303`) | 90 / 34 | **0** |
| 5 | Ocean's Eleven (`tt0240772`) / Ocean's Twelve (`tt0349903`) | 10 / 8 | **3 personnes** |

Les identifiants ont été retrouvés avec `f_unaccent(primary_name)` en prenant l'homonyme qui a le plus de films dans `acted_in`. Pour Al Pacino, `nm6950605` n'a qu'un film. Le cas 1 donne 14 films, soit plus que les 11 de l'exemple du sujet. L'écart vient probablement de la version des données IMDb utilisée.

## Résultats

Chaque cas a été exécuté 3 fois. Le temps d'exécution est en ms.

| Cas | Passage | INTERSECT | auto-jointure | EXISTS | Personnes (cas 5) |
|---|---:|---:|---:|---:|---:|
| 1 | 1 | 0,584 | 0,232 | 0,152 | 0,485 |
| 1 | 2 | 0,393 | 0,146 | 0,144 | 0,053 |
| 1 | 3 | 0,352 | 0,154 | 0,142 | 0,043 |
| 2 | 1 | 0,320 | 0,101 | 0,095 | 0,044 |
| 2 | 2 | 0,370 | 0,126 | 0,130 | 0,063 |
| 2 | 3 | 0,484 | 0,100 | 0,101 | 0,046 |
| 3 | 1 | 0,338 | 0,111 | 0,109 | 0,057 |
| 3 | 2 | 0,245 | 0,099 | 0,090 | 0,049 |
| 3 | 3 | 0,227 | 0,091 | 0,090 | 0,048 |

La colonne « Personnes » est la même requête à chaque passage.


### Cas limite : aucun film en commun (cas 4)

La requête renvoie 0 ligne. L'exécution totale prend 24,2 ms, dont 23,96 ms servent à retrouver l'identifiant de "Charles Chaplin" par l'index trigramme `idx_name_trgm`. La comparaison elle-même prend moins de 0,1 ms, et `title_basics` n'est jamais interrogée car `never executed`. Le coût de ce cas vient de la recherche du nom.

## Réglages des tables et de la base

### Effet des index

| Configuration | Temps | Plan |
|---|---:|---|
| Avec les index | 0,09 à 0,23 ms | `Index Only Scan` + `Merge Join` |
| Sans index | 224 ms | balayage complet de `acted_in`, càd 11 millions de lignes lues deux fois |

Les index accélèrent donc la requête d'un facteur d'environ 1 000 à 2 500. C'est le réglage qui compte le plus, loin devant les autres.

## Limites

- **Rôles principaux seulement:** `title_principals` ne contient que les rôles principaux d'un film, donc environ les dix premiers. Un film où une personne a un petit rôle n'apparaît donc pas dans `acted_in` et les résultats peuvent être incomplets.

- **Recherche de nom non comprise:** Les identifiants sont connus à l'avance. Le coût de la recherche par nom est mesuré séparément dans le rapport sur la recherche approximative.

## Conclusion

Pour trouver les éléments communs de deux listes, l'auto-jointure ou `EXISTS` sont les meilleurs choix avec un temps de 0,09 à 0,23 ms même pour des acteurs ayant plus de 100 films. `INTERSECT` donne le même résultat mais reste 2,5 à 4,8 fois plus lent.

Nous retenons l'auto-jointure pour le site, parce qu'elle renvoie directement les informations du film et s'adapte au sens inverse. Le résultat repose sur les index de `acted_in` car sans eux, la requête prend plus de 200 ms.

La version PHP sera rendue plus tard, avec son implémentation dans l'application. La table `acted_in`, indexée dans les deux sens, servira aussi à la recherche de la plus courte chaîne.
