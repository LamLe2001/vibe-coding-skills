# Vibe Coding Skills — Hướng dẫn sử dụng

> Bộ skill này biến trợ lý AI (Claude Code, Cursor, Copilot, Cline, Continue ...) thành một **đội phát triển sản phẩm hoàn chỉnh**: hỏi đúng câu, làm đúng việc, theo đúng quy trình — kể cả khi bạn không biết một dòng code nào.

---

## 🎯 Bộ skill này giải quyết vấn đề gì?

Khi bạn nhờ AI làm sản phẩm, thường gặp 3 vấn đề:

1. **AI suy đoán bừa** — bạn nói "làm cho tôi một trang bán hàng" và nó tự đoán mọi thứ → sai ý
2. **AI bỏ sót quan trọng** — quên hỏi về thanh toán, bảo mật, đa ngôn ngữ, deploy ...
3. **AI dùng từ chuyên ngành** — bạn không hiểu nó hỏi gì để trả lời

**Bộ skill này khắc phục cả 3:**

- ✅ AI **bắt buộc hỏi** user trước, không được code khi chưa rõ
- ✅ Có **15 skill** phủ kín toàn bộ vòng đời sản phẩm
- ✅ Tất cả câu hỏi đều bằng **tiếng Việt đời thường**, không jargon

---

## 📦 Bên trong có gì?

15 skill chia thành 5 nhóm:

| Nhóm | Skill | Vai trò |
|------|-------|---------|
| 🟢 **Khởi đầu** | `project-kickoff.md` | Hỏi ý tưởng → ra Project Brief 1 trang |
| | `requirements.md` | Chia nhỏ thành user story + danh sách màn hình |
| 🎨 **Thiết kế** | `ui-ux.md` | Thiết kế giao diện theo chuẩn Apple iOS HIG |
| ⚙️ **Lập trình** | `database.md` | Thiết kế cơ sở dữ liệu |
| | `backend-api.md` | API server-side |
| | `auth.md` | Đăng nhập / phân quyền |
| | `payment.md` | Tích hợp thanh toán (Stripe, VNPay, MoMo ...) |
| | `frontend-impl.md` | Viết giao diện thực tế |
| | `i18n-content.md` | Đa ngôn ngữ + nội dung |
| 🚀 **Ra mắt** | `testing.md` | Kiểm thử |
| | `seo-analytics.md` | SEO + đo lường |
| | `legal-privacy.md` | Chính sách bảo mật, điều khoản |
| | `deployment.md` | Đưa lên Internet |
| 🛠 **Vận hành** | `maintenance.md` | Giám sát, sao lưu, hỗ trợ |
| | `code-review.md` | Review code |

Toàn bộ workflow xem trong [README.md](./README.md).

---

## 🚀 Cách 1 — Cài vào dự án (khuyến nghị)

### Bước 1: Tải bộ skill về dự án của bạn

Mở Terminal trong thư mục dự án, chạy **một trong các lệnh sau**:

#### macOS / Linux / Git Bash trên Windows
```bash
# Clone toàn bộ
git clone --depth 1 https://github.com/LamLe2001/vibe-coding-skills.git skill
rm -rf skill/.git
```

#### Windows PowerShell
```powershell
git clone --depth 1 https://github.com/LamLe2001/vibe-coding-skills.git skill
Remove-Item -Recurse -Force skill\.git
```

#### Hoặc tải file ZIP
1. Vào https://github.com/LamLe2001/vibe-coding-skills
2. Bấm nút xanh **Code** → **Download ZIP**
3. Giải nén vào thư mục `skill/` trong dự án của bạn

### Bước 2: Báo cho AI biết phải dùng skill

Tạo (hoặc sửa) file `CLAUDE.md` ở **gốc dự án** với nội dung:

```markdown
# Hướng dẫn cho trợ lý AI

Dự án này có thư mục `./skill/` chứa quy trình làm việc chuẩn.
Khi user yêu cầu bất kỳ task nào thuộc các domain dưới đây,
BẮT BUỘC ĐỌC file skill tương ứng TRƯỚC khi hành động, và
TUÂN THỦ Phase 1 (hỏi user bằng tiếng Việt) trước khi viết code.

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
| SEO / đo lường / Google Analytics             | skill/seo-analytics.md         |
| Chính sách bảo mật / GDPR / Nghị định 13      | skill/legal-privacy.md         |
| Đưa lên Internet / deploy / hosting           | skill/deployment.md            |
| Giám sát / sao lưu / vận hành sau ra mắt      | skill/maintenance.md           |
| Review code                                    | skill/code-review.md           |

## Quy tắc vàng

- KHÔNG suy đoán. Nếu chưa rõ → hỏi user.
- KHÔNG dùng tiếng Anh chuyên ngành khi hỏi user.
- KHÔNG viết code khi chưa xác nhận xong Phase 1 của skill liên quan.
- LUÔN tóm tắt brief lại và xin xác nhận trước khi sang Phase 2.
```

### Bước 3: Bắt đầu

Mở Claude Code / Cursor / Continue trong dự án, gõ:

```
Tôi muốn làm một <ý tưởng của bạn>
```

AI sẽ tự động đọc `project-kickoff.md` và bắt đầu hỏi bạn bằng tiếng Việt.

---

## 🤖 Cách 2 — Lệnh tích hợp tự động (cho từng công cụ AI)

### 2.1 Claude Code

Tạo file `.claude/commands/vibe-init.md` trong dự án:

```markdown
---
description: Tải bộ Vibe Coding Skills về dự án và khởi tạo cấu hình
---

Hãy thực hiện các bước sau:

1. Kiểm tra thư mục `./skill/` đã tồn tại chưa. Nếu chưa, tạo bằng cách clone:
   ```bash
   git clone --depth 1 https://github.com/LamLe2001/vibe-coding-skills.git skill
   rm -rf skill/.git
   ```

2. Mở file `./skill/README.md` để hiểu toàn bộ workflow.

3. Tạo (hoặc cập nhật) file `CLAUDE.md` ở gốc dự án với hướng dẫn
   ánh xạ task → skill file (template trong `./skill/GUIDE.md` mục "Bước 2").

4. Báo cáo cho user:
   - Số lượng skill đã tải về
   - Danh sách 15 skill và vai trò
   - Hỏi user: "Bạn muốn bắt đầu xây dựng cái gì?"
   - Khi user trả lời → đọc `skill/project-kickoff.md` và bắt đầu Phase 1
```

Sau đó trong Claude Code chạy:
```
/vibe-init
```

### 2.2 Cursor

Mở **Cursor Settings → Rules → User Rules** và dán:

```
Project này dùng bộ Vibe Coding Skills tại thư mục ./skill/.

QUY TẮC BẮT BUỘC:
1. Khi user mô tả ý tưởng sản phẩm mới ("tôi muốn làm ...") → đọc ./skill/project-kickoff.md
2. Trước khi code bất kỳ thứ gì → kiểm tra ./skill/ xem có file phù hợp không
3. Tất cả câu hỏi cho user phải bằng tiếng Việt đời thường, không jargon
4. Luôn chạy Phase 1 (hỏi user) trước Phase 2 (code)

Nếu thư mục ./skill/ chưa có, gợi ý user chạy:
git clone --depth 1 https://github.com/LamLe2001/vibe-coding-skills.git skill
```

### 2.3 Continue.dev (VS Code / JetBrains)

Sửa `~/.continue/config.json`:

```json
{
  "customCommands": [
    {
      "name": "vibe-init",
      "prompt": "Clone https://github.com/LamLe2001/vibe-coding-skills.git về thư mục ./skill/ và đọc ./skill/README.md. Sau đó hỏi user bằng tiếng Việt: 'Bạn muốn xây dựng cái gì?' và bắt đầu chạy Phase 1 của project-kickoff.md.",
      "description": "Khởi tạo Vibe Coding Skills cho dự án"
    }
  ],
  "systemMessage": "Khi có thư mục ./skill/ trong dự án, luôn đọc file phù hợp trước khi code. Luôn hỏi user bằng tiếng Việt đời thường."
}
```

### 2.4 Aider

Thêm vào `.aider.conf.yml` ở gốc dự án:

```yaml
read:
  - skill/README.md
  - skill/project-kickoff.md

aider-instructions: |
  Dự án dùng bộ Vibe Coding Skills tại ./skill/. Khi user mô tả task mới,
  đọc file skill tương ứng và CHẠY Phase 1 (hỏi user bằng tiếng Việt)
  TRƯỚC KHI code.
```

### 2.5 Cline (VS Code)

Trong VS Code, mở **Cline → Settings → Custom Instructions**:

```
Dự án này có ./skill/ chứa quy trình chuẩn. Trước khi code bất kỳ thứ gì:
1. Đọc ./skill/README.md để chọn skill phù hợp
2. Đọc file skill đó, làm theo Phase 1 (hỏi user bằng tiếng Việt)
3. Chỉ code sau khi user xác nhận brief

Nếu chưa có ./skill/, đề xuất user clone:
git clone --depth 1 https://github.com/LamLe2001/vibe-coding-skills.git skill
```

---

## 🪄 Cách 3 — Một lệnh duy nhất (cho người lười nhất)

### 3.1 Windows PowerShell

```powershell
iwr -useb https://raw.githubusercontent.com/LamLe2001/vibe-coding-skills/main/install.ps1 | iex
```

### 3.2 macOS / Linux

```bash
curl -fsSL https://raw.githubusercontent.com/LamLe2001/vibe-coding-skills/main/install.sh | bash
```

Lệnh trên sẽ:
1. Clone bộ skill vào `./skill/`
2. Tạo file `CLAUDE.md` mẫu ở gốc dự án
3. Tạo `.cursorrules` cho Cursor
4. Tạo `.continuerc` cho Continue
5. In hướng dẫn bước tiếp theo

> ⚠️ **Cảnh báo:** Chạy script từ Internet luôn có rủi ro. Khuyến cáo đọc nội dung script trước khi chạy:
> https://github.com/LamLe2001/vibe-coding-skills/blob/main/install.sh

---

## 💬 Cách dùng thực tế

### Ví dụ 1 — Bắt đầu dự án mới

**Bạn gõ vào Claude / Cursor:**
```
Mình muốn làm một trang web bán giày sneaker cho sinh viên
```

**AI sẽ tự động:**
1. Đọc `project-kickoff.md`
2. Hỏi 17 câu tiếng Việt đời thường (chia thành 5-6 đợt nhỏ):
   - "Bạn muốn người dùng truy cập bằng cách nào?"
   - "Mục đích chính là gì?"
   - "Bạn có logo, màu sắc thương hiệu chưa?"
   - ...
3. Sau khi đủ thông tin → viết Project Brief 1 trang, xin bạn xác nhận
4. Tự động chuyển sang `requirements.md`, `ui-ux.md`, `database.md` ...

### Ví dụ 2 — Thêm tính năng vào dự án đang có

```
Mình muốn thêm tính năng thanh toán bằng MoMo và VNPay
```

**AI sẽ:**
1. Đọc `payment.md`
2. Hỏi: "Bạn đã có giấy phép kinh doanh chưa?", "Trung bình giao dịch bao nhiêu tiền?", "Có cần hoàn tiền không?" ...
3. Đề xuất gateway phù hợp + viết code tích hợp

### Ví dụ 3 — Review code

```
Review giúp file login.ts của mình
```

**AI sẽ:**
1. Đọc `code-review.md` + `auth.md`
2. Hỏi phạm vi & ưu tiên review
3. Đưa ra checklist có gán nhãn severity (🔴 BLOCKER → ✅ PRAISE)

---

## 🆘 FAQ

**Q: Tôi không biết code thì dùng được không?**
A: Được. Bộ này thiết kế chính cho người không biết code. AI hỏi tiếng Việt → bạn trả lời tiếng Việt → AI tự viết code.

**Q: Có miễn phí không?**
A: Miễn phí 100%, mã nguồn mở (MIT License). Bạn chỉ trả phí cho AI (Claude / ChatGPT / Cursor) và hosting.

**Q: Tôi có thể chỉnh sửa skill không?**
A: Hoàn toàn được. Sau khi clone về `./skill/`, bạn có thể sửa bất kỳ file nào để phù hợp với phong cách team mình.

**Q: Có cập nhật không?**
A: Có. Để cập nhật phiên bản mới nhất:
```bash
cd skill && git pull
```
(Hoặc xoá thư mục cũ rồi clone lại)

**Q: Tôi muốn đóng góp skill mới?**
A: Mở Pull Request tại https://github.com/LamLe2001/vibe-coding-skills/pulls. Theo template trong `README.md` mục "Extending the library".

**Q: AI thỉnh thoảng bỏ qua Phase 1 và viết code luôn?**
A: Nhắc nó: "Bạn phải hỏi tôi theo Phase 1 của skill `<tên file>.md` trước đã". Hoặc thêm dòng cứng vào `CLAUDE.md`: "Vi phạm Phase 1 là vi phạm quy tắc số 1 — phải dừng lại và hỏi user."

---

## 🤝 Đóng góp & liên hệ

- **Repo:** https://github.com/LamLe2001/vibe-coding-skills
- **Issues:** https://github.com/LamLe2001/vibe-coding-skills/issues
- **License:** MIT

---

> _Bộ skill này không phải để AI thay bạn — nó để AI hỏi bạn đúng câu, để bạn không phải nhớ tất cả mọi thứ cần hỏi khi xây sản phẩm._
