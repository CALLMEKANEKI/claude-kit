# Art bible

Quy ước hình ảnh của game. Claude đọc file này trước khi dựng model, cảnh, ánh sáng. Chỉ ghi điều đã chốt. Điều chưa chắc ghi ở "Câu hỏi mở".

## Cảm giác chung

- [Phong cách: ví dụ PS1 low-poly, mềm hay góc cạnh]
- [Tham chiếu: game, phim, ảnh. Ghi điều lấy từ mỗi tham chiếu, không chỉ ghi tên]
- [Không khí: một hai câu]

## Độ phân giải và hậu kỳ

| Mục | Giá trị |
|---|---|
| Độ phân giải nội bộ | [ví dụ 640×360] |
| Cỡ cửa sổ | [ví dụ 1280×720] |
| Số mức màu | [...] |
| Dither, grain, vignette | [...] |
| Lọc texture | nearest |

## Hình khối

- Bevel: [ví dụ mặc định mềm, 1–2 segment, bỏ khối mỏng hơn 5 cm]
- Vật mềm (sofa, giường, ghế bành): [yêu cầu về silhouette cong]
- Ngân sách tam giác tham khảo: prop nhỏ [...], nội thất [...], nhân vật [...], cảnh [...]

## Texture

- Cỡ: [ví dụ 64–128 px]
- Palette: [số màu]
- Nguồn texture ngoài đã dùng (ghi tên, link, license):
  - [...]

## Tỷ lệ và chiều cao

| Thứ | Giá trị |
|---|---|
| Cửa | [ví dụ 2,1 × 0,9 m] |
| Trần, nhà ở | [...] |
| Trần, nơi công cộng | [...] |
| Lối đi tối thiểu | [...] |
| Mắt người chơi | [...] |

## Ánh sáng

- Ánh sáng nền (ambient): [mức, hệ số]
- Nguồn sáng chính trong cảnh: [quy tắc]

## Quy ước tọa độ và hướng

- Hướng "mặt trước" của đồ vật: [...]
- Ghế quanh bàn quay mặt về: [...]
- Tên node đặc biệt (collision, spawn, đèn, tương tác): [...]
- Sau khi xuất model ngoài editor, chạy: `[lệnh import]`

## Quy trình kiểm tra

- Lệnh dựng một cảnh: `[...]`
- Lệnh chụp ảnh: `[...]`
- Góc chụp tối thiểu: [...]

## Được phép và cấm

**Được:** [ví dụ đồ lộn xộn tự nhiên quanh bàn, cáp, giấy]

**Cấm:** [thứ người dùng đã từ chối, ví dụ vết loang trên sàn. Ghi lý do ngắn]

## Cảnh chuẩn

[Cảnh nào là mẫu để các cảnh khác so theo, và vì sao]

## Lỗi đã mắc

- [Thêm một dòng khi cùng một lỗi hình ảnh lặp lại lần hai]

## Câu hỏi mở

- [...]
