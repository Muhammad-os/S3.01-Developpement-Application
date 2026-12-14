# Livrable 10 — Recherche approximative d'un nom

## Objectif

Permettre à l'utilisateur de retrouver une personne même s'il fait une faute dans son nom. Par exemple, la recherche `Fred Astair` doit pouvoir proposer **Fred Astaire**.

## Méthode choisie

Nous utilisons l'extension PostgreSQL **`pg_trgm`**, qui compare les noms à partir de groupes de trois caractères appelés *trigrammes*.

- `similarity()` attribue un score de ressemblance entre 0 et 1 (1 = noms identiques).
- L'opérateur `%` conserve les noms qui atteignent le seuil de similarité configuré.
- `f_unaccent()` permet de comparer les noms sans tenir compte des accents.
- Les résultats sont triés du score le plus élevé au plus faible.

Le schéma SQL du groupe prévoit déjà un index GIN (`idx_name_trgm`) sur les noms pour accélérer ces recherches lorsque la base devient volumineuse.

## Requête SQL

```sql
SELECT
    primary_name,
    ROUND(similarity(
        public.f_unaccent(primary_name),
        public.f_unaccent('Fred Astair')
    )::numeric, 3) AS score
FROM name_basics
WHERE public.f_unaccent(primary_name)
      % public.f_unaccent('Fred Astair')
ORDER BY score DESC
LIMIT 5;
```

La requête cherche les noms proches de `Fred Astair`, calcule leur score et affiche au maximum les cinq meilleurs résultats.

## Tests réalisés

Les tests ont été effectués sur une base PostgreSQL contenant **200 personnes**.

| Nom saisi | Meilleur résultat | Score |
|---|---|---:|
| Fred Astair | Fred Astaire | 0,786 |
| Ingrid Bergmann | Ingrid Bergman | 0,824 |
| Brigitte Bardo | Brigitte Bardot | 0,813 |
| Humphrey Bogartt | Humphrey Bogart | 0,833 |

Les quatre noms recherchés ont été retrouvés correctement. Pour `Ingrid Bergmann`, la recherche a aussi proposé `Ingmar Bergman` avec un score de **0,500**.

### Influence du seuil

Pour la recherche `Ingrid Bergmann` :

| Seuil | Résultats obtenus |
|---|---|
| 0,2 | Ingrid Bergman et Ingmar Bergman |
| 0,5 | Ingrid Bergman et Ingmar Bergman |
| 0,8 | Ingrid Bergman uniquement |

Un seuil élevé élimine davantage de résultats, mais peut aussi écarter des correspondances utiles. Nous retenons **0,3 (valeur par défaut)** comme point de départ, à ajuster avec davantage de tests.

## Performances

La requête de recherche `Ingrid Bergmann` a été analysée avec `EXPLAIN (ANALYZE, BUFFERS)` :

- **Temps de préparation :** 1,691 ms.
- **Temps d'exécution :** 0,513 ms.
- **Méthode :** `Seq Scan` (parcours des 200 personnes).
- **Résultats :** 2 noms retenus, 198 lignes écartées.

PostgreSQL a choisi de parcourir la table : avec seulement 200 lignes, l'index GIN n'est pas forcément plus avantageux. **Ces résultats ne permettent pas de conclure sur les performances avec plusieurs millions de personnes.**

## Conclusion

La recherche par trigrammes permet de retrouver des noms malgré de petites fautes d'orthographe et de classer les résultats par ressemblance. Les essais sont concluants sur l'échantillon de 200 personnes. Il restera à tester le réglage du seuil et les performances sur une base plus grande.
