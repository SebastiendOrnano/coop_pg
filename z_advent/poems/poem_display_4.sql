SELECT 'dynamic' AS component, sqlpage.run_sql('z_advent/shell/advent_shell_4.sql') AS properties;

SELECT 
    'breadcrumb' AS component;
SELECT 
    'Home' AS title,
    '/'    AS link;
SELECT 
    'Gestion Superviseur'         AS title,
    '/z_advent/panels/advent_panel_supervisor_4.sql' AS link;
SELECT 
    'Liste des poèmes'         AS title,
    '/z_advent/poems/poem_list_display_4.sql' AS link;  

SELECT 
    'datagrid'              AS component,
    'panel_project_display' AS id,
    'Gestion du poeme'   AS title;
SELECT 
    '/z_advent/poems/poem_edit_4.sql?poem_id='||$poem_id             AS link,
    'Correction du poème'                   AS description,
    'chart-dots-2'                                      AS icon,
    'yellow'                                         AS color;
SELECT 
    '/z_advent/poems/poem_delete_0.sql?poem_id='||$poem_id            AS link,
    'Suppression du poème'                   AS description,
    'trash'                                      AS icon,
    'red'                                         AS color;


-- SELECT 'title' AS component,
-- TRUE as "center",
--    p.poem_title as  "contents"
--   FROM advent_poems  AS p
-- WHERE p.poem_id=$poem_id::int;

SELECT 
    'html' AS component,
    '<div class="illustration_poem">' AS html;
SELECT 
    '<img  alt=".."  src="'||(SELECT poem_image_url FROM advent_poems WHERE poem_id = $poem_id::INTEGER)|| '" />' AS html;
SELECT 
    '</div>' AS html;

SELECT
    'html' AS component,
    '<div>' AS html;

SELECT
    '<figure>
      <figcaption>Écoutez la chanson :</figcaption>
      <audio controls preload="metadata">
        <source src="' || poem_music_url || '" type="audio/mp3">
        Votre navigateur ne peut pas lire ce fichier audio.
      </audio><br />
      <a href="' || poem_music_url || '"> Télécharger l''audio </a>
    </figure>' AS html
FROM advent_poems
WHERE poem_id = $poem_id::INTEGER;

SELECT
    'text' AS component,
    CASE
        WHEN p.poem_link1 IS NOT NULL
             AND p.poem_link1 <> ''
        THEN 'lien youtube : ' || p.poem_link1
        ELSE NULL
    END AS "contents_md"
FROM advent_poems AS p
WHERE p.poem_id = $poem_id::int;

SELECT 'text' AS component,
     p.poem_link2 AS "contents_md"
FROM advent_poems  AS p
WHERE p.poem_id=$poem_id::int;

SELECT 'text' AS component,
    TRUE as "center",

p.poem_title ||' - '|| p.poem_author as "title"
FROM advent_poems  AS p
WHERE p.poem_id=$poem_id::int;

SELECT 'text' AS component,
    'poem_content' as "id",
    TRUE as "article",

    p.poem_content AS "contents_md"
FROM advent_poems  AS p
WHERE p.poem_id=$poem_id::int;

