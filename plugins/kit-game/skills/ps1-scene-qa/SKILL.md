---
name: ps1-scene-qa
description: Kiểm tra bằng ảnh chụp thật trước khi báo xong một cảnh hoặc model game 3D - dựng, import, chụp nhiều góc, xem ảnh, đối chiếu checklist, báo lỗi. Dùng sau khi sửa script Blender, scene Godot, ánh sáng hoặc layout phòng.
---

# Kiểm tra cảnh bằng ảnh

Số tam giác đúng và export không lỗi **không** có nghĩa là cảnh ổn. Model 200 tam giác vẫn có thể có silhouette tệ. Bắt buộc nhìn ảnh.

## Quy trình

1. **Dựng lại** cảnh hoặc model bằng lệnh build của dự án (xem `CLAUDE.md`).
2. **Import lại** vào engine nếu vừa đổi file model (với Godot: `godot --headless --path . --import`).
3. **Chụp tối thiểu 3 góc:** từ cửa vào hoặc điểm spawn, từ góc đối diện, và từ trên xuống. Với model lẻ: trước, sau, trái, phải, trên, thêm một góc gameplay. Lệnh chụp nằm trong `CLAUDE.md` hoặc `docs/ART-BIBLE.md`.
4. **Xem từng ảnh** bằng công cụ đọc ảnh. Không suy ra từ log.
5. **Đối chiếu checklist** bên dưới.
6. **Đọc log engine.** Có dòng `ERROR` thì sửa, không bỏ qua.
7. **Báo cáo** theo mẫu cuối trang.

## Checklist hình ảnh

| Nhóm | Hỏi |
|---|---|
| Hình khối | Có vật nào trông là hộp ghép? Sofa, giường, ghế có độ phồng chưa? Tay nắm, khe, mép có đủ dày để thấy ở khoảng cách chơi? |
| Tỷ lệ | Cửa khoảng 2,0–2,1 m, trần theo bảng trong ART-BIBLE, bàn khoảng 0,75 m, vật nào quá to hoặc quá nhỏ so với người? Xe, nhà có cân với nhau? |
| Hướng | Ghế quay mặt đúng chỗ? Tủ, TV, sofa quay đúng hướng? Cửa mở được về phía nào? |
| Vị trí | Có vật nào lơ lửng, chìm vào sàn, xuyên tường, che cửa, chắn lối đi? Còn lối đi tối thiểu khoảng 1,0–1,5 m? |
| Bố cục | Có điểm nhìn chính (focal point)? Có mảng tường hoặc sàn trống quá lớn? Có cụm đồ vật kể chuyện, hay chỉ bày đều? |
| Ánh sáng | Có quá sáng, mất không khí? Có vùng đen kịt không đọc được? Nguồn sáng có hợp lý với đèn trong cảnh? |
| Texture | Có bị kéo giãn, lặp lộ liễu, mờ? Lọc nearest còn giữ? Có vết hoặc chi tiết nằm trong mục "Cấm" của ART-BIBLE? |
| Hiệu ứng PS1 | Vertex snap, dither, độ phân giải thấp còn hoạt động? Có chụp thêm bản tắt hậu kỳ để so sánh nếu nghi ngờ? |

## Việc người dùng phải xem bằng tay

Những thứ không chụp được (chạy trong engine, đi bộ trong cảnh, va chạm, tương tác) thì ghi **từng bước và kết quả mong đợi**, ví dụ:

1. Mở cảnh bằng F5, chọn địa điểm trong menu. Mong đợi: vào cảnh, không có thông báo lỗi.
2. Đi tới `[vật thể]`. Mong đợi: gợi ý tương tác hiện khi đứng gần, biến mất khi đi ra xa.
3. Thử đi xuyên `[tường hoặc vật]`. Mong đợi: bị chặn.

## Mẫu báo cáo

```text
Đã làm: [...]
Lệnh đã chạy: [...] (nói rõ lệnh nào không chạy được)
Ảnh đã xem: [danh sách góc]
Lỗi còn thấy: [...]   <- luôn liệt kê trước, không bỏ trống để cho đẹp
Cần bạn kiểm tra tay: [các bước + kết quả mong đợi]
```

Không dùng các từ "hoàn hảo", "đẹp", "xong hoàn toàn". Không có lỗi nào còn thấy thì ghi "không thấy lỗi ở các góc đã chụp".
