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
       'Poème à actualiser' AS title,
       'Enregistrer le poème' AS validate,
       '/z_advent/poems/poem_update_0.sql?poem_id='||$poem_id  AS action;

SELECT
    'text' AS type,
    'poem_title' AS name,
    'Titre du poème' AS label,
    (SELECT poem_title FROM advent_poems WHERE poem_id=$poem_id::INTEGER) as value,
    TRUE AS required;

SELECT
    'text' AS type,
    'poem_author' AS name,
    'Auteur ou autrice' AS label,
    (SELECT poem_author FROM advent_poems WHERE poem_id=$poem_id::INTEGER) as value,
    TRUE AS required;

SELECT
    'number' AS type,
    'poem_day' AS name,
    'Jour de décembre (1 à 31)' AS label,
    (SELECT poem_day FROM advent_poems WHERE poem_id=$poem_id::INTEGER) as value,
    1 AS min,
    31 AS max,
    TRUE AS required;

SELECT
    'textarea' AS type,
    'poem_content' AS name,
    'Texte du poeme' AS label,
    (SELECT poem_content FROM advent_poems WHERE poem_id=$poem_id::INTEGER) as value,
    'A saisir en format markdown' AS description,
    TRUE AS required;

SELECT 
    'file' AS type, 
    'poem_image_url' AS name,
    'Image à insérer' AS label,
    'image/*' AS accept;    

SELECT 
    'file' AS type, 
    'poem_music_url' AS name,
    'Musique à insérer' AS label,
    'audio/*' AS accept;

SELECT 
    'text' AS type, 
    'poem_link1' AS name,
    (SELECT poem_link1 FROM advent_poems WHERE poem_id=$poem_id::INTEGER) as value,
    'Lien 1' AS label;

SELECT 
    'text' AS type, 
    'poem_link2' AS name,
    (SELECT poem_link2 FROM advent_poems WHERE poem_id=$poem_id::INTEGER) as value,
    'Lien 2' AS label;