SET user_role = (
    SELECT user_role FROM users
    INNER JOIN sessions ON users.user_id = sessions.user_id
    WHERE sessions.session_token = sqlpage.cookie('session_token')
); 

SELECT 'redirect' AS component,        
'/a_sessions/session_create_alert4.sql' AS link 
WHERE NOT ($user_role = 'supervisor') OR sqlpage.cookie('session_token') IS NULL;

SELECT 'dynamic' AS component, sqlpage.run_sql('z_advent/shell/advent_shell_core.sql') AS properties;
