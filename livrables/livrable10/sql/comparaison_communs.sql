-- Trouver des identifiants de test. Noms a changer.
SELECT nconst, primary_name, birth_year
FROM name_basics
WHERE public.f_unaccent(primary_name) LIKE public.f_unaccent('Nom1 Prénom1');

SELECT nconst, primary_name, birth_year
FROM name_basics
WHERE public.f_unaccent(primary_name) LIKE public.f_unaccent('Nom2 Prénom2');

-- Modifier par les identifiants trouvés ci-dessus :
\set a 'nm0000000'
\set b 'nm0000001'


-- Films en commun
SELECT t.tconst, t.primary_title, t.start_year
FROM acted_in a1
JOIN acted_in a2 ON a2.tconst = a1.tconst
JOIN title_basics t ON t.tconst = a1.tconst
WHERE a1.nconst = :'a' AND a2.nconst = :'b'
ORDER BY t.start_year, t.primary_title;



-- Personnes en commun
\set f1 'tt0000000'
\set f2 'tt0000001'

EXPLAIN (ANALYZE, BUFFERS)
SELECT n.nconst, n.primary_name, n.birth_year
FROM acted_in a1
JOIN acted_in a2 ON a2.nconst = a1.nconst
JOIN name_basics n ON n.nconst = a1.nconst
WHERE a1.tconst = :'f1' AND a2.tconst = :'f2'
ORDER BY n.primary_name;
