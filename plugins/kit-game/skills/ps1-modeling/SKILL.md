---
name: ps1-modeling
description: Dựng model, đồ nội thất, prop low-poly kiểu PS1 bằng bpy chạy headless để model không bị giống hộp ghép. Dùng khi viết hoặc sửa script Blender tạo vật thể, phòng, cảnh cho game 3D retro. Không dùng cho game 2D hoặc model hiện đại nhiều poly.
---

# Dựng model PS1 low-poly bằng bpy

Lỗi hay gặp nhất của agent: **Primitive → Scale → Bevel → Xong**. Kết quả là đồ vật như hộp ghép, giống Minecraft. Skill này thay quy trình đó.

## Trước khi dựng

1. Đọc `docs/ART-BIBLE.md` của dự án. Nếu mâu thuẫn với skill này, ART-BIBLE thắng. Chưa có file thì dừng, nhờ người dùng tạo bằng `new-project.ps1 -Game`.
2. Với mỗi vật thể, ghi ngắn: kích thước thật (mét), vai trò trong cảnh, nhìn từ góc nào là chính, phần nào người chơi chạm vào.
3. Có ảnh tham chiếu thì lấy tỷ lệ từ ảnh, không đoán.

## Quy trình

Tham chiếu → Silhouette → Khối chính → Khối phụ → UV và texture → QA → Export.

1. **Silhouette trước.** Mỗi vật thể phải nhận ra được từ bóng đen. Nếu silhouette là một hộp chữ nhật, làm lại.
2. **Khối chính (2–5 khối).** Đúng tỷ lệ thật. Khối lớn ghép phải có chỗ đổi bề dày, chỗ thu hẹp, chỗ nghiêng nhẹ. Không để mọi khối cùng một độ dày.
3. **Khối phụ.** Tay vịn, chân, khe hở, núm, mép. Tách thành phần riêng thay vì dính liền thành một cục.
4. **Chi tiết nhỏ bằng texture hoặc vertex color**, không bằng geometry.
5. **Chạy `ps1-scene-qa`** trước khi báo xong.

## Quy tắc hình khối

| Làm | Tránh |
|---|---|
| Bevel chọn lọc, 1–2 segment, theo kích thước khối. Bỏ qua khối mỏng hơn khoảng 5 cm | Bevel mọi cạnh cùng một giá trị |
| Vật tròn (chai, cốc, đèn, cột, tay nắm): dựng từ profile 2D rồi spin/screw, hoặc cylinder nhiều đoạn có thu hẹp | Cylinder trơn 8 cạnh dựng cho mọi thứ |
| Vật mềm (sofa, nệm, gối, giường, ghế bành): silhouette cong, mặt đệm phồng, góc vát nhiều đoạn | Ghép hộp phẳng, cạnh sắc |
| Giữ faceting nhẹ đặc trưng PS1 | Subdivision nhiều, hoặc Decimate làm cách tạo hình chính |
| Đặt cụm đồ vật quanh điểm neo (bàn làm việc: màn hình nghiêng nhẹ, bàn phím, cốc, dây) | Bày từng món đều tăm tắp như catalogue |
| Dùng seed cố định cho mọi chỗ ngẫu nhiên để dựng lại ra cùng kết quả | `random` không seed |

## Texture

- Mặc định 64–128 px, palette giới hạn (ghi số màu trong ART-BIBLE), lọc `nearest`.
- Ưu tiên một atlas hoặc một material cho mỗi nhóm vật liệu, không mỗi object một texture.
- Kiểm tra texel density theo nhóm vật liệu. Poster và sofa không cần cùng mật độ.
- Nguồn texture ngoài (CC0, itch.io): đọc license, ghi nguồn vào `docs/ART-BIBLE.md`, rồi mới dùng.

## Quy ước và lỗi lặp lại

- Hướng "mặt trước" của đồ vật theo quy ước trong ART-BIBLE. Ghế, tủ, TV, sofa phải quay mặt đúng chỗ. Ghế quanh bàn phải quay mặt về phía bàn.
- Mọi script dựng phải chạy lại được (xóa phần của mình, dựng lại, không chồng lên).
- Sau mỗi lần sửa script, dựng lại và xem ảnh. Không báo xong chỉ vì script không báo lỗi.
- Thêm vào ART-BIBLE mục "Lỗi đã mắc" khi cùng một lỗi lặp lại lần hai.

## Không làm

- Không tự thêm thư viện hay addon. Hỏi trước.
- Không thêm chi tiết người dùng đã từ chối (ghi trong ART-BIBLE, mục "Cấm").
- Không báo "đẹp" hay "hoàn thiện". Nêu việc đã làm, lỗi còn thấy, và việc cần người dùng xem bằng mắt.
