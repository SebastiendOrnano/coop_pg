SELECT 'dynamic' AS component, sqlpage.run_sql('z_advent/shell/advent_shell.sql') AS properties;

SELECT 
    'breadcrumb' AS component;
SELECT 
    'Home' AS title,
    '/'    AS link;
SELECT 
    'Gestion Superviseur'         AS title,
    '/z_advent/panels/advent_panel_supervisor_4.sql' AS link;


SELECT 
    'datagrid'              AS component,
    'panel_project_display' AS id,
    'Gestion des projetspoemes'   AS title;
SELECT 
    '/z_advent/poems/poem_form_4.sql'             AS link,
    'Création d''un nouveau poeme'                   AS description,
    'chart-dots-2'                                      AS icon,
    'yellow'                                         AS color;


 SELECT 'table_audio' AS component,
    'Liste des poèmes' AS title,
    '/z_advent/poems/poem_edit_4.sql?poem_id={id}' AS edit_url,
    '/z_advent/poems/poem_delete_0.sql?poem_id={id}' AS delete_url,
    'Titre' AS markdown,
    'audio' AS audio,
    TRUE AS sort,
    TRUE AS search;

SELECT
    p.poem_id AS _sqlpage_id,
    p.poem_id AS "N°",
    '[' || p.poem_title || '](/z_advent/poems/poem_display_4.sql?poem_id=' || p.poem_id || ')' AS "Titre",
    p.poem_author AS "Auteur",
    p.poem_day AS "Jour",
    p.poem_music_url AS "Audio"
FROM advent_poems AS p
ORDER BY p.poem_day;

