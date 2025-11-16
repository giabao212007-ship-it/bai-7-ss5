SELECT customer_id, amount, payment_date
FROM sakila.payment
WHERE payment_date > '2005-08-01'
AND amount > 9.00
ORDER BY amount DESC;

SELECT payment_id, customer_id, staff_id, amount
FROM sakila.payment
WHERE amount = 0.00
OR (staff_id = 1 AND amount > 10.00)
ORDER BY customer_id ASC;
/*
PHÂN TÍCH & NHẬN ĐỊNH

1. Khách hàng VIP:
   - Các giao dịch có giá trị trên 9.00 và sau 2005-08-01 cho thấy nhóm khách hàng chi tiêu mạnh 
     thường thực hiện thanh toán với giá trị cao.
   - Việc sắp xếp kết quả theo amount DESC giúp quản lý nhanh chóng xác định được những khách hàng 
     chi tiêu nhiều nhất, hỗ trợ cho việc lập danh sách khách hàng VIP hoặc triển khai chương trình ưu đãi.

2. Giao dịch bất ngờ (amount = 0.00):
   - Giao dịch 0.00 có thể xuất hiện do chương trình khuyến mãi, cho thuê miễn phí, đổi trả, 
     hoặc lỗi hệ thống khi xử lý thanh toán.
   - Quản lý cửa hàng cần theo dõi kỹ loại giao dịch này vì chúng có thể ảnh hưởng đến doanh thu 
     và phản ánh vấn đề trong hệ thống thanh toán.

3. Hiệu suất nhân viên (staff_id = 1):
   - Việc nhân viên số 1 xử lý nhiều giao dịch với giá trị cao có thể là dấu hiệu năng suất tốt 
     hoặc cho thấy họ được phân bổ vào ca/bộ phận có giao dịch lớn.
   - Để đánh giá chính xác, cần thêm thông tin: tổng số giao dịch mỗi nhân viên, doanh số trung bình, 
     thời gian làm việc, số ca trực, và mức độ hài lòng của khách hàng khi giao dịch với nhân viên đó.
*/