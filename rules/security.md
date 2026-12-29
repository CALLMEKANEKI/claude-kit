# Bảo mật

- Không ghi secret, mật khẩu, token vào code, test, log hay commit. Dùng biến môi trường.
- Không commit `.env`. Cần thêm biến mới thì cập nhật `.env.example` với giá trị giả.
- Validate dữ liệu từ bên ngoài (request, socket, file) trước khi dùng.
- Truy vấn database luôn dùng tham số, không nối chuỗi.
- Kiểm tra quyền ở server, không chỉ ẩn nút ở giao diện.
- Không trả stack trace hoặc lỗi nội bộ cho client.
- Hỏi trước khi thêm thư viện mới.
