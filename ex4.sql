/*
	Hướng tiếp cận 1: (Lọc trễ)
		Thứ tự: Gom nhóm xong mới lọc 
        Hiệu năng: Thấp
        Logic: Dùng HAVING cho cả trạng thái và kết quả
    Hướng tiếp cận 2: (Lọc sớm)
		Thứ tự: Lọc xog mới gom nhóm
		Hiệu năng: Cao (tối ưu)
        Logic: Dùng WHERE cho trạng thái và HAVING cho kết quả
        
	Lí do cách 1 gậy nặng cho hệ thống:
		+, Do yêu cầu toàn bộ dữ liệu kể cả các đơn bị lỗi vào bộ nhớ để thực hiện nên làm tốn dung lượng trước khi HAVING được chạy
        +, Do cần phải tính toán với nhiều dữ liệu nên CPU phải làm nhiều hơn nên phải gánh nặng nhiều hơn
*/

SELECT 
    hotel_id, 
    COUNT(*) AS success_bookings, 
    AVG(total_price) AS avg_revenue
FROM 
    Bookings
WHERE 
    status = 'COMPLETED'
GROUP BY 
    hotel_id
HAVING 
    COUNT(*) >= 50 
    AND AVG(total_price) > 3000000;