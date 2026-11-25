USE hobbies_nm_db;

DELIMITER // 
CREATE OR REPLACE FUNCTION f_get_hobby_id (
	p_user_name VARCHAR(200)
) RETURNS INT 
BEGIN 
	DECLARE v_id INT;
	
	SELECT user_id INTO v_id
	FROM users 
	WHERE user_name = p_user_name;
	
RETURN v_id
END //

f_get_hobby_id ('David');