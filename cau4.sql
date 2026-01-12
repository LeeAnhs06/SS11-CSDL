USE social_network_pro;

DROP PROCEDURE IF EXISTS CreatePostWithValidation;

DELIMITER $$

CREATE PROCEDURE CreatePostWithValidation (
    IN p_user_id INT,
    IN p_content TEXT,
    OUT result_message VARCHAR(255)
)
BEGIN
    IF CHAR_LENGTH(p_content) < 5 THEN
        SET result_message = 'Nội dung quá ngắn';
    ELSE
        INSERT INTO posts (user_id, content, created_at)
        VALUES (p_user_id, p_content, NOW());

        SET result_message = 'Thêm bài viết thành công';
    END IF;
END $$

DELIMITER ;

CALL CreatePostWithValidation(1, 'Hi', @result);
SELECT @result;

CALL CreatePostWithValidation(1, 'Đây là một bài viết hợp lệ', @result);
SELECT @result;

DROP PROCEDURE IF EXISTS CreatePostWithValidation;
