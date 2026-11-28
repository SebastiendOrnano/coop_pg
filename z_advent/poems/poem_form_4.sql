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
    'Liste des poèmes'         AS title,
    '/z_advent/poems/poem_list_display_4.sql' AS link;   



SELECT 'form' AS component,
       'Nouveau poème' AS title,
       'Enregistrer le poème' AS validate,
       '/z_advent/poems/poem_create_0.sql' AS action;

SELECT
    'text' AS type,
    'poem_title' AS name,
    'Titre du poème' AS label,
    TRUE AS required;

SELECT
    'text' AS type,
    'poem_author' AS name,
    'Auteur ou autrice' AS label,
    TRUE AS required;

SELECT
    'number' AS type,
    'poem_day' AS name,
    'Jour de décembre (1 à 31)' AS label,
    1 AS min,
    31 AS max,
    TRUE AS required;

SELECT
    'textarea' AS type,
    'poem_content' AS name,
    'cc' as value,
    'Texte du poeme' AS label,
    'A saisir en format markdown' AS description,
    TRUE AS required;

SELECT 
    'file' AS type, 
    'poem_image' AS name,
    'Photo à insérer' AS label,
    'image/*' AS accept;

SELECT 
    'file' AS type, 
    'poem_music_url' AS name,
    'Musique à insérer' AS label,
    'audio/*' AS accept;

SELECT 
    'text' AS type, 
    'poem_link1' AS name,
    'Lien 1' AS label;

SELECT 
    'text' AS type, 
    'poem_link2' AS name,
    'Lien 2' AS label;