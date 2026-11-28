SELECT 'dynamic' AS component, sqlpage.run_sql('z_advent/shell/advent_shell.sql') AS properties;
-- Configuration de la page et du composant carte

-- Calendrier de décembre 2026

-- SELECT 'shell' AS component,
  --     'Calendrier des poèmes — Décembre 2026' AS title,
   --    'Un poème pour chaque jour de décembre 2026' AS description;

select
    'title' as "component",
    'Calendrier poétique de l''avent' as "contents",
    1 as "level",
    TRUE as "center";

select
    'title' as "component",
    'Décembre 2026' as "contents",
    2 as "level",
    TRUE as "center";


SELECT 'hero' AS component,
       ' ' AS title,
       '*Cliquez sur un jour pour lire son poème*' AS description_md;

SELECT 'card' AS component,
       4 AS columns;

WITH RECURSIVE jours AS (
    SELECT 1 AS jour
    UNION ALL
    SELECT jour + 1
    FROM jours
    WHERE jour < 31
)
SELECT
    COALESCE( lpad(j.jour::text, 2, '0') || '  décembre ') AS title,

    CASE
        WHEN p.poem_id IS NOT NULL
             AND DATE '2026-12-01' + (j.jour - 1) <= CURRENT_DATE
        THEN p.poem_title ||' - '|| p.poem_author
        ELSE 'Poème à venir'
    END AS description,

    CASE
        WHEN p.poem_id IS NOT NULL
             AND DATE '2026-12-01' + (j.jour - 1) <= CURRENT_DATE
        THEN '/z_advent/poems/poem.sql?poem_id=' || p.poem_id::text
        ELSE NULL
    END AS link,

    CASE
    WHEN p.poem_id IS NOT NULL
         AND DATE '2026-12-01' + (j.jour - 1) <= CURRENT_DATE
    THEN 'poeme-disponible'
    ELSE 'poeme-indisponible'
    END AS class

FROM jours j
LEFT JOIN advent_poems p
    ON p.poem_day = j.jour
ORDER BY j.jour;