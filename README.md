# claude-kit

Bộ skill, plugin và rule dùng chung cho mọi dự án làm với Claude Code.

Tra skill theo việc cần làm: xem [WIKI.md](WIKI.md).

## Cài trên máy mới (một lần)

Cần có: Claude Code CLI (đã đăng nhập), Git, Node.js. Đặt kit ở chỗ cố định, vì skill tự viết được đọc thẳng từ đây.

```powershell
git clone <repo-cua-ban> D:\claude-kit
cd D:\claude-kit
powershell -ExecutionPolicy Bypass -File .\setup.ps1
```

## Quy trình cho một dự án

Claude chat lo ý tưởng và kiến trúc, Claude Code lo code. Hai bên không chung bộ nhớ, nên mọi thứ đã chốt phải nằm trong `docs/`.

### 1. Tạo khung

```powershell
cd D:\claude-kit
powershell -ExecutionPolicy Bypass -File .\new-project.ps1 -Path D:\projects\ten-du-an
```

Tạo `CLAUDE.md`, `docs/ARCHITECTURE.md`, `docs/SPEC.md`, `.claude/rules/` và `.claude/WIKI.md`. File đã có thì giữ nguyên, riêng wiki luôn được ghi mới.

Thêm tùy loại dự án, dùng chung được:

| Tham số | Tạo thêm |
|---|---|
| `-Backend` | `docs/DATABASE.md`, `docs/API.md`, `docs/SECURITY.md` |
| `-Frontend` | `docs/DESIGN.md` |
| `-Deploy` | `docs/DEPLOYMENT.md` |
| `-Game` | `docs/ART-BIBLE.md` (quy ước hình ảnh game) |

Chỉ tạo file sẽ thật sự điền. File trống hoặc cũ làm Claude hiểu sai.

### 2. Chat chốt thiết kế và chọn plugin

1. Bàn ý tưởng, rồi nhờ chat điền các file mẫu trong `docs/`.
2. Gửi chat `.claude/WIKI.md`, `docs/SPEC.md` và prompt ở mục "Chọn cho dự án mới" của wiki.

### 3. Cài thứ đã chọn

Chạy các lệnh chat đưa ra **trong thư mục dự án**, rồi chạy lại lệnh ở bước 1 (kèm tham số chat đề xuất) để tạo tài liệu còn thiếu và để wiki ghi nhận. Nhờ chat điền các file mới tạo.

### 4. Claude Code chuẩn bị

Mở phiên mới tại dự án:

1. Chạy `/setup-matt-pocock-skills` (một lần mỗi repo).
2. Khi repo đã build và test được, giao:

```text
Điền CLAUDE.md theo mẫu có sẵn. Lấy lệnh build, chạy, test từ repo và chạy thử để xác nhận. Chỗ nào không chắc thì hỏi tôi. Không commit.
```

3. Đọc lại rồi commit `CLAUDE.md` và `docs/`.

### 5. Lặp lại cho từng task

1. Mở phiên mới: "Làm Task 1 trong docs/SPEC.md. Lên kế hoạch trước, chờ tôi duyệt."
2. Duyệt kế hoạch, để Claude code và chạy test.
3. Xem diff. Phần đăng nhập, phân quyền, upload thì gọi thêm `security-review`.
4. Commit.

### Khi có thay đổi

| Chuyện gì | Làm gì |
|---|---|
| Claude mắc cùng một lỗi lần thứ hai | Thêm một dòng vào `CLAUDE.md` |
| Đổi kiến trúc, API, dữ liệu | Cập nhật file trong `docs/`, gửi lại cho chat |
| Cài hoặc gỡ plugin | Chạy lại `new-project.ps1` |
| Sửa skill, rule, wiki của kit | Sửa trong kit, chạy `setup.ps1`, push. Máy khác: `git pull` rồi chạy `setup.ps1` |

## Cái gì nằm ở đâu

| Thứ | Vị trí thật |
|---|---|
| Plugin tải về | `~/.claude/plugins/` |
| Skill tự viết | `plugins/kit-*/skills/` trong kit này |
| Rule chung | sửa ở `rules/`, `setup.ps1` chép sang `~/.claude/rules/claude-kit/` |
| Rule riêng dự án | `.claude/rules/` trong dự án |

## Plugin

Đổi `State` trong `setup.ps1` rồi chạy lại: `on` (bật), `off` (cài nhưng ẩn), `skip` (không cài).

Danh sách plugin và công dụng: xem [WIKI.md](WIKI.md).

`skip` không gỡ plugin đã cài. Muốn gỡ: `claude plugin uninstall <ten>`.

## Plugin chỉ dùng cho một dự án

Để `skip` trong `setup.ps1`, rồi chạy trong thư mục dự án đó. Ví dụ dự án game:

```powershell
claude plugin install kit-game@claude-kit --scope local
```

Dự án game có phong cách hình ảnh riêng thì chạy thêm `new-project.ps1` với `-Game`, rồi điền `docs/ART-BIBLE.md`. Các skill `ps1-modeling`, `ps1-scene-qa` đọc file này trước khi làm.

## Thêm skill tự viết

1. Tạo `plugins/kit-backend/skills/<ten-skill>/SKILL.md`, xem mẫu `api-endpoint`.
2. Kiểm tra: `claude plugin validate .\plugins\kit-backend`
3. Chạy lại `setup.ps1`, mở phiên mới, gọi bằng `/kit-backend:<ten-skill>`.

## Thêm nhóm mới (ví dụ kit-ai)

1. Chép thư mục `kit-backend` thành `kit-ai`, sửa `name` và `description` trong `plugin.json`.
2. Thêm một mục vào `.claude-plugin/marketplace.json`.
3. Thêm một dòng vào `$plugins` trong `setup.ps1` với `Source = $PSScriptRoot`.

Nguồn và license của skill lấy từ bên ngoài: xem [THIRD_PARTY.md](THIRD_PARTY.md).

Không để API key, mật khẩu, cookie trong repo này.
