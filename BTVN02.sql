/*
Vi phạm tính chất Atomicity (Tính nguyên tử) trong ACID.

Vì quá trình chuyển giường gồm 2 thao tác:
1. Giải phóng giường cũ
2. Gán giường mới

Hai thao tác này phải thành công cùng nhau.
Nếu hệ thống bị lỗi sau bước 1 nhưng chưa kịp thực hiện bước 2,
bệnh nhân sẽ không nằm ở giường nào, làm dữ liệu mất tính nhất quán.
*/

-- Xóa Stored Procedure cũ
DROP PROCEDURE IF EXISTS TransferBed;

DELIMITER //

CREATE PROCEDURE TransferBed(
    IN p_patient_id INT,
    IN p_new_bed_id INT
)
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
    END;

    START TRANSACTION;

    UPDATE Beds
    SET patient_id = NULL
    WHERE patient_id = p_patient_id;

    UPDATE Beds
    SET patient_id = p_patient_id
    WHERE bed_id = p_new_bed_id;

    COMMIT;

END //

DELIMITER ;