INSERT INTO advent_poems
    (poem_title, 
    poem_author, 
    poem_day, 
    poem_content,
    poem_image,
    poem_music_url,
    poem_link1,
    poem_link2    
    )
VALUES
    (:poem_title, 
    :poem_author,
    :poem_day::int, 
    :poem_content,
    sqlpage.persist_uploaded_file('poem_image', 'z_docs', 'doc,docx,odt,md,pdf,jpg,jpeg,png'),
    sqlpage.persist_uploaded_file('poem_music_url', 'z_docs', 'mp3, flac, wav'),
    :poem_link1,
    :poem_link2         
    )
RETURNING
    'redirect' AS component,
    'poem_list_display_4.sql' AS link;