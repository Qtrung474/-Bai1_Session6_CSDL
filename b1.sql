-- Mệnh đề WHERE dùng để lọc các dòng dữ liệu thô trước khi hệ thống thực hiện gom nhóm (GROUP BY). 
-- Tại thời điểm WHERE đang chạy, máy chủ database chưa tính toán giá trị SUM, nên nó không biết SUM(total_price) là bao nhiêu để lọc.

SELECT city, SUM(total_price) AS revenue
FROM Bookings
WHERE status = 'COMPLETED'
GROUP BY city
HAVING SUM(total_price) > 0;