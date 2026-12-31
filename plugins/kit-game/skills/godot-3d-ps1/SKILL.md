---
name: godot-3d-ps1
description: Quy ước Godot 4 cho game 3D góc nhìn thứ nhất phong cách PS1 - độ phân giải thấp, lọc nearest, hậu kỳ, import GLB từ Blender, collision, chụp ảnh kiểm tra. Dùng khi dựng scene 3D, import model, chỉnh shader PS1 hoặc chụp ảnh kiểm tra trong Godot. Bổ sung cho godot-patterns, không thay thế.
---

# Godot 3D kiểu PS1

Bổ sung cho `godot-patterns` (nhiều ví dụ 2D). Dùng cả hai khi viết GDScript cho game 3D.

## Cài đặt dự án

- Renderer: **Compatibility** nếu dự án chọn GL Compatibility. Chạy được máy yếu và trình duyệt.
- Độ phân giải thấp: `display/window/stretch/mode = viewport`, `display/window/size/viewport_width/height` đặt thấp (ví dụ 640×360), cộng cài đè cỡ cửa sổ lớn hơn. Số cụ thể ghi trong `docs/ART-BIBLE.md`.
- Texture: Godot 4 **không có** tùy chọn lọc trong import, và material 3D mặc định là linear. Đặt `texture_filter = Nearest` trên `StandardMaterial3D`, hoặc `filter_nearest` trên `uniform sampler2D` của shader.
- Import texture: tắt mipmap, và đặt `detect_3d/compress_to=0`. Để mặc định thì editor có thể tự bật nén VRAM và mipmap khi texture được dùng trong cảnh 3D, làm hỏng texture nhỏ.
- Đổi độ phân giải là quyết định art, không đổi một mình. Báo người dùng.

## Shader và hậu kỳ

- Vertex snap, shading theo pixel, dither, giảm màu: viết thành shader riêng, tham số đặt ở `uniform` để chỉnh trong Inspector, không dán số cứng.
- Hậu kỳ toàn màn hình: một `ColorRect` phủ kín trong `CanvasLayer`, shader dạng `canvas_item` đọc ảnh màn hình qua `hint_screen_texture`. Kiểm tra nó chạy ở Compatibility trước khi dựa vào.
- Luôn có cờ hoặc phím bật/tắt hậu kỳ và material PS1 để chụp so sánh khi tìm lỗi.
- Đổi shader xong: chụp cả bản bật và tắt hậu kỳ.

## Import GLB từ Blender

- Quy ước tên node để Godot tự tạo collision khi import: hậu tố `-col` (trimesh tĩnh), `-convcol` (convex), `-colonly`, `-convcolonly`. Dùng đúng cách dự án đã chọn, ghi trong ART-BIBLE.
- Marker đặt bằng Empty có tên theo quy ước dự án (spawn, ánh sáng, điểm tương tác). Ghi quy ước vào ART-BIBLE, không để rải rác trong script.
- Trục: Blender Z lên, glTF và Godot Y lên. Exporter glTF tự đổi. Khi đặt tọa độ bằng tay giữa hai bên, kiểm tra lại bằng ảnh.
- **Sau khi xuất GLB ngoài editor, chạy `godot --headless --path . --import`** rồi mới chạy cảnh. Không chạy thì Godot dùng bản import cũ.
- Mỗi cảnh một file GLB, không gộp. Material dùng chung đặt ở thư viện chung.

## Nhân vật góc nhìn thứ nhất, tương tác

- Người chơi: `CharacterBody3D` với camera làm con, nhìn bằng chuột, di chuyển qua InputMap (không `KEY_*` cứng).
- Tương tác: `RayCast3D` hoặc `Area3D` nhỏ trước mặt. Vùng kích hoạt vừa đủ, không to đến mức hiện gợi ý từ xa. Gợi ý hiện khi đủ gần, mất khi ra xa.
- Collision: hình đơn giản (box, capsule) cho vật nhỏ. Trimesh chỉ dùng cho kiến trúc tĩnh. Kiểm tra người chơi không kẹt giữa bàn, ghế, tủ.

## Chụp ảnh để kiểm tra

Godot ghi từng khung hình ra PNG khi chạy với `--write-movie`:

```text
godot --path . res://scenes/x.tscn --resolution 960x540 --write-movie out.png --fixed-fps 30 --quit-after 12
```

- **Không thêm `--headless`:** chế độ đó không vẽ hình nên không ra ảnh và Godot sẽ crash. Lệnh này mở cửa sổ thật trong chốc lát.
- Với `stretch/mode = viewport`, ảnh ra theo độ phân giải nội bộ (ví dụ 640×360), không theo `--resolution`.
- Tên file có đuôi số khung (ví dụ `out00000009.png`). Lấy khung sau vài khung đầu để ánh sáng ổn định.
- Truyền góc nhìn hoặc cờ tắt hậu kỳ qua tham số sau `--`, rồi đọc bằng `OS.get_cmdline_user_args()`.
- Dùng bản console của Godot trên Windows để thấy log. Tìm dòng `ERROR` sau mỗi lần chạy.
- Việc này là một phần của `ps1-scene-qa`.

## Hiệu năng

Chỉ tối ưu khi đo được vấn đề. Cảnh PS1 ít poly nên thường nghẽn ở số draw call, đèn động và shader hậu kỳ, không phải số tam giác. Gộp material trước khi cắt poly.
