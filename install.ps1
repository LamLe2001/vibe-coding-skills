# Vibe Coding Skills - one-line installer for Windows PowerShell
# Usage:
#   iwr -useb https://raw.githubusercontent.com/LamLe2001/vibe-coding-skills/main/install.ps1 | iex

$ErrorActionPreference = 'Stop'

$RepoUrl   = 'https://github.com/LamLe2001/vibe-coding-skills.git'
$TargetDir = 'skill'

Write-Host ''
Write-Host '  +--------------------------------------------------+' -ForegroundColor Cyan
Write-Host '  |   Vibe Coding Skills - Installer                 |' -ForegroundColor Cyan
Write-Host '  +--------------------------------------------------+' -ForegroundColor Cyan
Write-Host ''

# 1. Clone the repo
if (Test-Path $TargetDir) {
    Write-Host "  [!] Folder .\$TargetDir\ already exists." -ForegroundColor Yellow
    $resp = Read-Host '  Overwrite? (y/N)'
    if ($resp -notmatch '^[Yy]$') {
        Write-Host '  Aborted. Nothing changed.' -ForegroundColor Yellow
        return
    }
    Remove-Item -Recurse -Force $TargetDir
}

Write-Host "  -> Cloning skill library into .\$TargetDir\ ..." -ForegroundColor White
& git clone --depth 1 --quiet $RepoUrl $TargetDir
if ($LASTEXITCODE -ne 0) {
    Write-Host '  [X] git clone failed. Is git installed?' -ForegroundColor Red
    return
}
Remove-Item -Recurse -Force "$TargetDir\.git" -ErrorAction SilentlyContinue
$count = (Get-ChildItem $TargetDir -File).Count
Write-Host "  [OK] Cloned $count files" -ForegroundColor Green

# 2. Create CLAUDE.md if not exists
$claudeMd = @'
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
'@

if (-not (Test-Path 'CLAUDE.md')) {
    Set-Content -Path 'CLAUDE.md' -Value $claudeMd -Encoding UTF8
    Write-Host '  [OK] Created CLAUDE.md' -ForegroundColor Green
} else {
    Write-Host '  [-] CLAUDE.md already exists - skipped' -ForegroundColor DarkGray
}

# 3. Create .cursorrules if not exists
$cursorRules = @'
Dự án này dùng bộ Vibe Coding Skills tại ./skill/.

Trước khi code bất cứ gì:
1. Đọc ./skill/README.md để chọn skill phù hợp
2. Đọc file skill đó, làm theo Phase 1 (hỏi user bằng tiếng Việt đời thường)
3. Chỉ code sau khi user xác nhận brief

Tất cả câu hỏi cho user phải bằng tiếng Việt, không dùng từ chuyên ngành.
'@

if (-not (Test-Path '.cursorrules')) {
    Set-Content -Path '.cursorrules' -Value $cursorRules -Encoding UTF8
    Write-Host '  [OK] Created .cursorrules' -ForegroundColor Green
} else {
    Write-Host '  [-] .cursorrules already exists - skipped' -ForegroundColor DarkGray
}

# 4. Done
Write-Host ''
Write-Host '  +--------------------------------------------------+' -ForegroundColor Cyan
Write-Host '  |   Cai dat xong!                                  |' -ForegroundColor Cyan
Write-Host '  +--------------------------------------------------+' -ForegroundColor Cyan
Write-Host ''
Write-Host "  Skill library:  .\$TargetDir\"
Write-Host '  AI rules:       .\CLAUDE.md, .\.cursorrules'
Write-Host ''
Write-Host '  Buoc tiep theo:' -ForegroundColor Yellow
Write-Host '    1. Mo Claude Code / Cursor / Continue trong thu muc nay'
Write-Host "    2. Go: 'Minh muon lam <y tuong cua ban>'"
Write-Host '    3. AI se tu dong hoi ban bang tieng Viet'
Write-Host ''
Write-Host "  Huong dan chi tiet:  .\$TargetDir\GUIDE.md"
Write-Host '  Repo:                https://github.com/LamLe2001/vibe-coding-skills'
Write-Host ''
