SELECT 'dynamic' AS component, sqlpage.run_sql('z_advent/shell/advent_shell_4.sql') AS properties;

SET username = (
    SELECT users.username FROM users
    INNER JOIN sessions ON users.user_id = sessions.user_id
    WHERE sessions.session_token = sqlpage.cookie('session_token')
); 



SELECT 
    'datagrid'                                       AS component,
    'GESTION DES POÈMES'                       AS title,
    'supervisor_panel'                               AS id,
    'datagrid_panel'                                 AS class,
    'Vous êtes loggé comme :  '||$username           AS description_md;

SELECT 
    'POÈMES'                                AS title,
    '/z_advent/poems/poem_list_display_4.sql'               AS link,
    'Création, suivi des poèmes'             AS description,
    'affiliate'                                     AS icon,
    'red'                                           AS color;

