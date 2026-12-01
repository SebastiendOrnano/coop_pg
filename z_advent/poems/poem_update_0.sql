SET poem_music_url = sqlpage.persist_uploaded_file('poem_music_url', 'z_docs', 'mp3, flac, wav');
SET poem_image_url = sqlpage.persist_uploaded_file('poem_image_url', 'z_docs',  'pdf,jpg,jpeg,png');

UPDATE advent_poems
SET
poem_title=:poem_title,
poem_author=:poem_author,
poem_day=:poem_day::int,
poem_content=:poem_content,
poem_link1=:poem_link1,
poem_link2=:poem_link2,
poem_image_url=
CASE  
WHEN $poem_image_url IS NULL  
    THEN poem_image_url
    ELSE $poem_image_url
END,


poem_music_url=
CASE  
WHEN $poem_music_url IS NULL  
    THEN poem_music_url
    ELSE $poem_music_url
END
WHERE poem_id=$poem_id::INTEGER


RETURNING
    'redirect' AS component,
    'poem_list_display_4.sql' AS link;