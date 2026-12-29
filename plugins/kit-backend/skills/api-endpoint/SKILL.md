---
name: api-endpoint
description: Thêm hoặc sửa một API endpoint (REST). Dùng khi người dùng yêu cầu tạo endpoint, đổi request/response, hoặc thêm bộ lọc, phân trang cho API có sẵn.
---

# Thêm hoặc sửa API endpoint

1. Đọc `docs/ARCHITECTURE.md` và `docs/API.md` nếu có, rồi mở một endpoint tương tự trong repo và làm theo đúng cách nó đang làm (đặt tên, tầng service, xử lý lỗi).
2. Trước khi code, nêu ngắn gọn và chờ duyệt:
   - method, đường dẫn, tham số, ví dụ response
   - mã lỗi có thể trả về
   - ai được phép gọi
3. Validate mọi input ở biên. Truy vấn database phải dùng tham số, không nối chuỗi.
4. Viết test cho: trường hợp đúng, input sai, không có quyền, không tìm thấy.
5. Chạy test. Chỉ báo xong khi đã pass, kèm lệnh đã chạy.
6. Endpoint làm thay đổi hợp đồng API thì cập nhật `docs/API.md` hoặc tài liệu API của repo. Đổi ý nghĩa hoặc ràng buộc dữ liệu thì cập nhật `docs/DATABASE.md` nếu có.
