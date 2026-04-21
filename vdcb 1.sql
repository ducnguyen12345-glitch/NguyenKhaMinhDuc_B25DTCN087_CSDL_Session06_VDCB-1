/*
	Câu SQL bị lỗi vì bạn đang đặt SUM(total_price) trong mệnh đề WHERE.

	Thứ tự thực thi là:
	FROM → WHERE → GROUP BY → HAVING → SELECT

	Điều này có nghĩa là:

	WHERE được chạy trước
	Lúc đó dữ liệu vẫn chưa được GROUP BY
	Nên các hàm tổng hợp như SUM chưa tồn tại

	WHERE SUM(total_price) > 0
	→ sai về logic và bị báo lỗi
*/

select city, sum(total_price) as revenue
from Bookings
where status = 'COMPLETED'
group by city
having sum(total_price) > 0;