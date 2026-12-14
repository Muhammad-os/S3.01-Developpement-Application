SET pg_trgm.similarity_threshold = 0.3;


-- Test 1 : Fred Astair
SELECT primary_name,
       ROUND(similarity(
           public.f_unaccent(primary_name),
           public.f_unaccent('Fred Astair')
       )::numeric, 3) AS score
FROM name_basics
WHERE public.f_unaccent(primary_name)
      % public.f_unaccent('Fred Astair')
ORDER BY score DESC
LIMIT 5;


-- Test 2 : Ingrid Bergmann
SELECT primary_name,
       ROUND(similarity(
           public.f_unaccent(primary_name),
           public.f_unaccent('Ingrid Bergmann')
       )::numeric, 3) AS score
FROM name_basics
WHERE public.f_unaccent(primary_name)
      % public.f_unaccent('Ingrid Bergmann')
ORDER BY score DESC
LIMIT 5;


-- Test 3 : Brigitte Bardo
SELECT primary_name,
       ROUND(similarity(
           public.f_unaccent(primary_name),
           public.f_unaccent('Brigitte Bardo')
       )::numeric, 3) AS score
FROM name_basics
WHERE public.f_unaccent(primary_name)
      % public.f_unaccent('Brigitte Bardo')
ORDER BY score DESC
LIMIT 5;


-- Test 4 : Humphrey Bogartt
SELECT primary_name,
       ROUND(similarity(
           public.f_unaccent(primary_name),
           public.f_unaccent('Humphrey Bogartt')
       )::numeric, 3) AS score
FROM name_basics
WHERE public.f_unaccent(primary_name)
      % public.f_unaccent('Humphrey Bogartt')
ORDER BY score DESC
LIMIT 5;


-- Analyse des performances
EXPLAIN (ANALYZE, BUFFERS)
SELECT primary_name
FROM name_basics
WHERE public.f_unaccent(primary_name)
      % public.f_unaccent('Ingrid Bergmann')
ORDER BY similarity(
    public.f_unaccent(primary_name),
    public.f_unaccent('Ingrid Bergmann')
) DESC
LIMIT 5;

