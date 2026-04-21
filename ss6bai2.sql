/*
Loại bỏ room_name: Theo yêu cầu nghiệp vụ "Giá chỉ từ...", chúng ta chỉ cần biết giá rẻ nhất của khách sạn đó là bao nhiêu. 
Việc bỏ room_name giúp câu lệnh tuân thủ đúng quy tắc GROUP BY.
Mệnh đề GROUP BY hotel_id: Đảm bảo dữ liệu được thu gọn lại thành từng dòng đại diện cho mỗi khách sạn duy nhất.
Hàm MIN(price_per_night): Tìm ra mức giá nhỏ nhất trong tất cả các phòng thuộc về khách sạn đó để hiển thị lên nhãn "Giá chỉ từ".
Kết quả: Hệ thống sẽ trả về danh sách gồm ID khách sạn và mức giá rẻ nhất tương ứng, không còn lỗi "đỏ rực" từ MySQL Strict Mode.
*/
SELECT hotel_id, MIN(price_per_night) AS min_price
FROM Rooms
GROUP BY hotel_id;