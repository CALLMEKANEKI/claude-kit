---
name: ui-polish
description: Rà và bổ sung các chi tiết UX nhỏ làm web/app mượt và chỉn chu hơn (loading, phản hồi, animation, cảm ứng, chữ số, form). Dùng khi người dùng muốn đánh bóng giao diện, làm app mượt hơn, hoặc kiểm tra trước khi ra mắt. Không dùng để đổi màu sắc, bố cục hay phong cách.
---

# Đánh bóng UI

## Quy trình

1. Xem app là web, mobile hay desktop, dùng framework gì, và màn hình nào được dùng nhiều nhất.
2. Rà theo ba nhóm bên dưới. Báo cáo bằng bảng: mục, tình trạng (đã có / thiếu / không áp dụng), vị trí file, lợi ích, công sức.
3. Đề xuất tối đa 5 mục đáng làm nhất rồi **chờ người dùng chọn**. Không làm cả danh sách.
4. Làm từng mục. Dùng thứ framework hoặc thư viện trong repo đã có, hỏi trước khi thêm thư viện.
5. Kiểm tra: dùng được bằng bàn phím, tôn trọng `prefers-reduced-motion`, thử mạng chậm và trường hợp lỗi.

## Nhóm 1: Nên có ở hầu hết app

| Mục | Cách làm | Tránh |
|---|---|---|
| Vùng chạm đủ lớn (hit slop) | Nút nhỏ vẫn có vùng bấm khoảng 44px, tối thiểu 24px. Nới bằng padding hoặc pseudo-element | Vùng bấm của hai nút đè lên nhau |
| Số đều cột (tabular numbers) | `font-variant-numeric: tabular-nums` cho bảng, giá, đồng hồ, số đang thay đổi | Áp dụng cho cả đoạn văn |
| Tiêu đề cân dòng (balanced headlines) | `text-wrap: balance` cho tiêu đề ngắn | Dùng cho đoạn văn dài |
| Khung chờ (skeleton) | Giống bố cục thật để không giật trang. Chỉ hiện khi tải lâu hơn khoảng 300ms | Nhấp nháy khi tải nhanh, hoặc hiện mãi khi lỗi |
| Hoàn tác thay vì hỏi xác nhận (undo toast) | Với thao tác đảo ngược được: làm ngay và hiện nút Hoàn tác. Toast dùng `aria-live` | Thao tác không thể hoàn tác: vẫn phải hỏi xác nhận |
| Tự điền mã OTP | Một ô nhập với `autocomplete="one-time-code"` và `inputmode="numeric"` | Sáu ô rời làm hỏng dán và tự điền |
| Chống gửi trùng (idempotency key) | Client tạo một key cho mỗi lần gửi và giữ nguyên khi thử lại. **Server** lưu key, gặp lại thì trả kết quả cũ | Chỉ khóa nút ở giao diện rồi coi là xong |

## Nhóm 2: Làm app nhanh và mượt hơn

| Mục | Cách làm | Tránh |
|---|---|---|
| Cập nhật trước (optimistic update) | Đổi giao diện ngay, lỗi thì trả lại như cũ và báo rõ | Thanh toán, đặt chỗ, việc server hay từ chối |
| Hiện dữ liệu cũ, tải mới ngầm (stale-while-revalidate) | Dùng cache sẵn có của thư viện fetch. Xóa cache khi đăng xuất | Số dư, tồn kho, cảnh báo mà không ghi rõ thời điểm cập nhật |
| Tải trước trang (pre-rendering) | Prefetch khi người dùng rê chuột hoặc sắp bấm | Link có tác dụng phụ như đăng xuất, thêm giỏ hàng |
| Ảnh mờ chờ tải (BlurHash) | Luôn đặt `width`/`height`. Màu chủ đạo của ảnh thường đã đủ | Tính hash ở client |
| Chuyển cảnh (view transitions) | `document.startViewTransition`, kiểm tra trình duyệt có hỗ trợ | Làm chậm thao tác lặp lại nhiều lần |
| Animation ngắt được | Dùng CSS transition hoặc spring để đổi hướng giữa chừng | Bắt người dùng chờ hết animation |

## Nhóm 3: Tùy loại app

| Mục | Chỉ làm khi | Cách làm |
|---|---|---|
| Bảng lệnh (command menu) | App có nhiều chức năng, người dùng thường xuyên | `Ctrl/Cmd + K`, tìm được bằng bàn phím |
| Gợi ý phím tắt | Đã có phím tắt thật | Hiện trong tooltip hoặc menu, đúng theo Windows/Mac |
| Vùng an toàn (safe area) | Web mobile tràn viền, app mobile | `viewport-fit=cover` và `env(safe-area-inset-*)` |
| Vuốt để đóng (swipe to dismiss) | Bottom sheet trên cảm ứng | Vẫn phải có nút đóng và phím Esc |
| Nút Back đúng ý (predictive back) | App Android, hoặc web có modal | Back đóng modal trước rồi mới rời trang |
| Tam giác an toàn cho menu con | Menu nhiều tầng mở bằng rê chuột | Giữ menu con mở khi chuột đi chéo tới nó. Nhiều thư viện menu có sẵn |
| Góc bo liên tục (continuous corners) | Muốn giống iOS | `corner-shape: squircle`, vẫn giữ `border-radius` cho trình duyệt chưa hỗ trợ |

## Không đánh đổi

Tính năng chạy đúng, xử lý lỗi và accessibility đi trước. Nếu các phần này còn thiếu thì báo trước khi đánh bóng.
