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

## Dùng cho một dự án (một lần mỗi dự án)

```powershell
powershell -ExecutionPolicy Bypass -File .\new-project.ps1 -Path D:\projects\ten-du-an
```

Script tạo `CLAUDE.md`, `docs/ARCHITECTURE.md`, `docs/SPEC.md`, `.claude/rules/` và chép `WIKI.md` vào `.claude/`. File đã có thì giữ nguyên, riêng wiki luôn được thay bằng bản mới trong kit, kèm danh sách thứ đang cài cho dự án. Cài hoặc gỡ plugin xong thì chạy lại script để cập nhật.

Dự án có database và API thì thêm `-Backend` để có thêm `docs/DATABASE.md` và `docs/API.md`.

Sau đó mở Claude Code trong dự án và chạy `/setup-matt-pocock-skills`.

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
