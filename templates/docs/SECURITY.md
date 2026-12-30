# Bảo mật: [Tên dự án]

Quy tắc chung đã có trong rule của kit. File này chỉ ghi điều riêng của dự án.

## Cần bảo vệ gì
| Dữ liệu / chức năng | Lộ hoặc bị sửa thì hại gì |
|---|---|
| | |

## Ai được làm gì
| Vai trò | Được xem | Được sửa | Không được |
|---|---|---|---|
| Khách | | | |
| Người dùng | | | |
| Admin | | | |

## Dữ liệu đi vào từ đâu
[Form web, API, socket, file upload, dịch vụ ngoài. Nguồn nào không tin được?]

## Nguy cơ chính
| Kẻ xấu có thể làm gì | Cách chặn | Đã có? |
|---|---|---|
| | | |

## Trước khi ra mắt
- [ ] Chạy `security-review` cho phần đăng nhập, phân quyền, upload
- [ ] Đổi mọi mật khẩu, token mặc định
- [ ] Không có secret trong lịch sử Git
- [ ] Bật HTTPS, tắt chế độ debug
- [ ] Đã thử truy cập dữ liệu của người dùng khác
- [ ] Đã quét thư viện có lỗ hổng

## Chấp nhận tạm thời
| Rủi ro | Vì sao chấp nhận | Khi nào sửa |
|---|---|---|
| | | |
