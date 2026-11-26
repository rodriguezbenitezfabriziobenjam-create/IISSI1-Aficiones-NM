USE hobbies_nm_db;

DELIMITER // 
CREATE OR REPLACE FUNCTION f_get_hobby_id (
	p_hobby_name VARCHAR(128)
) RETURNS INT 
BEGIN 
	DECLARE v_id INT;
	
	SELECT hobby_id INTO v_id
	FROM hobbies
	WHERE hobby_name = p_hobby_name;
	RETURN v_id;
END //
DELIMITER ;

SELECT f_get_hobby_id('Ajedrez') AS 'ID del hobby';
SELECT f_get_hobby_id('Jugar al futbol') AS 'Id del hobby';
-- SELECT f_get_hobby_id('David Ruiz'); AS 'id del hobby del usuario';