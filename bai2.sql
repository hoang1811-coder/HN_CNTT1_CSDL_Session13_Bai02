-- xoá producere
DROP PROCEDURE IF EXISTS TransferBed;
DELIMITER //

CREATE PROCEDURE TransferBed(
    IN p_patient_id INT,
    IN p_old_bed_id INT,
    IN p_new_bed_id INT
)
BEGIN
-- khai báo
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        -- Nếu có lỗi => hoàn tác toàn bộ thay đổi
        ROLLBACK;
    END;

    -- Bắt đầu transaction
    START TRANSACTION;

    -- Bước 1: Giải phóng giường cũ
    UPDATE Beds
    SET 
        status = 'EMPTY',
        patient_id = NULL
    WHERE bed_id = p_old_bed_id;

    -- Bước 2: Gán bệnh nhân vào giường mới
    UPDATE Beds
    SET 
        status = 'OCCUPIED',
        patient_id = p_patient_id
    WHERE bed_id = p_new_bed_id;

    -- Nếu mọi thao tác đều thành công
    COMMIT;

END //

DELIMITER ;