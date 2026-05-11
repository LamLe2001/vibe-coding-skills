#!/usr/bin/env bash
# Vibe Coding Skills — one-line installer for macOS / Linux / Git Bash
# Usage:
#   curl -fsSL https://raw.githubusercontent.com/LamLe2001/vibe-coding-skills/main/install.sh | bash
#
# What it does:
#   1. Clones the skill repo into ./skill/
#   2. Creates CLAUDE.md with the routing table at project root
#   3. Creates .cursorrules for Cursor users
#   4. Prints next steps

set -euo pipefail

REPO_URL="https://github.com/LamLe2001/vibe-coding-skills.git"
TARGET_DIR="skill"

echo ""
echo "  ╔══════════════════════════════════════════════════╗"
echo "  ║   Vibe Coding Skills — Installer                 ║"
echo "  ╚══════════════════════════════════════════════════╝"
echo ""

# 1. Clone the repo
if [ -d "$TARGET_DIR" ]; then
  echo "  ⚠  Folder ./$TARGET_DIR/ already exists."
  read -p "  Overwrite? (y/N) " -n 1 -r
  echo ""
  if [[ ! $REPLY =~ ^[Yy]$ ]]; then
    echo "  Aborted. Nothing changed."
    exit 0
  fi
  rm -rf "$TARGET_DIR"
fi

echo "  → Cloning skill library into ./$TARGET_DIR/ ..."
git clone --depth 1 --quiet "$REPO_URL" "$TARGET_DIR"
rm -rf "$TARGET_DIR/.git"
echo "  ✓ Cloned $(ls -1 $TARGET_DIR | wc -l | tr -d ' ') files"

# 2. Create CLAUDE.md if not exists
if [ ! -f "CLAUDE.md" ]; then
  cat > CLAUDE.md <<'EOF'
# Hướng dẫn cho trợ lý AI

Dự án này có thư mục `./skill/` chứa quy trình làm việc chuẩn (Vibe Coding Skills).

## Quy tắc bắt buộc

Khi user yêu cầu bất kỳ task nào thuộc các domain dưới đây,
**BẮT BUỘC ĐỌC** file skill tương ứng TRƯỚC khi hành động, và
**TUÂN THỦ Phase 1** (hỏi user bằng tiếng Việt đời thường) trước khi viết code.

## Bảng tra cứu

| Khi user yêu cầu                              | Đọc file                       |
|-----------------------------------------------|--------------------------------|
| "Tôi muốn làm web/app/desktop ..."            | skill/project-kickoff.md       |
| Chia nhỏ ý tưởng thành tính năng              | skill/requirements.md          |
| Thiết kế giao diện                            | skill/ui-ux.md                 |
| Thiết kế / sửa cơ sở dữ liệu                  | skill/database.md              |
| Làm API / backend                             | skill/backend-api.md           |
| Đăng nhập / đăng ký / phân quyền              | skill/auth.md                  |
| Thanh toán / mua hàng                         | skill/payment.md               |
| Viết code giao diện                           | skill/frontend-impl.md         |
| Đa ngôn ngữ / nội dung / CMS                  | skill/i18n-content.md          |
| Kiểm thử                                      | skill/testing.md               |
| SEO / đo lường                                | skill/seo-analytics.md         |
| Chính sách bảo mật / GDPR / Nghị định 13      | skill/legal-privacy.md         |
| Đưa lên Internet / deploy                     | skill/deployment.md            |
| Giám sát / sao lưu / vận hành sau ra mắt      | skill/maintenance.md           |
| Review code                                    | skill/code-review.md           |

## Quy tắc vàng

- KHÔNG suy đoán. Nếu chưa rõ → hỏi user.
- KHÔNG dùng tiếng Anh chuyên ngành khi hỏi user.
- KHÔNG viết code khi chưa xác nhận xong Phase 1 của skill liên quan.
- LUÔN tóm tắt brief lại và xin xác nhận trước khi sang Phase 2.
EOF
  echo "  ✓ Created CLAUDE.md"
else
  echo "  ⏭  CLAUDE.md already exists — skipped"
fi

# 3. Create .cursorrules if not exists
if [ ! -f ".cursorrules" ]; then
  cat > .cursorrules <<'EOF'
Dự án này dùng bộ Vibe Coding Skills tại ./skill/.

Trước khi code bất cứ gì:
1. Đọc ./skill/README.md để chọn skill phù hợp
2. Đọc file skill đó, làm theo Phase 1 (hỏi user bằng tiếng Việt đời thường)
3. Chỉ code sau khi user xác nhận brief

Tất cả câu hỏi cho user phải bằng tiếng Việt, không dùng từ chuyên ngành.
EOF
  echo "  ✓ Created .cursorrules"
else
  echo "  ⏭  .cursorrules already exists — skipped"
fi

# 4. Done
echo ""
echo "  ╔══════════════════════════════════════════════════╗"
echo "  ║   Cài đặt xong!                                  ║"
echo "  ╚══════════════════════════════════════════════════╝"
echo ""
echo "  📂 Skill library:  ./$TARGET_DIR/"
echo "  📄 AI rules:       ./CLAUDE.md, ./.cursorrules"
echo ""
echo "  Bước tiếp theo:"
echo "    1. Mở Claude Code / Cursor / Continue trong thư mục này"
echo "    2. Gõ: 'Mình muốn làm <ý tưởng của bạn>'"
echo "    3. AI sẽ tự động hỏi bạn bằng tiếng Việt"
echo ""
echo "  Hướng dẫn chi tiết:  ./$TARGET_DIR/GUIDE.md"
echo "  Repo:                https://github.com/LamLe2001/vibe-coding-skills"
echo ""
