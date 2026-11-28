DELETE FROM advent_poems
WHERE poem_id = $poem_id::int

RETURNING
    'redirect' AS component,
    'poem_list_display_4.sql' AS link;