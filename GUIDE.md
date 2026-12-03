# Hướng dẫn cài đặt và sử dụng SDLC Kit

Bộ khung phát triển phần mềm cho coding agent (Cursor + Claude Code): làm mới (`greenfield`) hoặc bảo trì (`maintain` / `hotfix`).

## 1. Bộ kit gồm gì

| Thành phần | Đường dẫn | Vai trò |
| --- | --- | --- |
| Process (nguồn chuẩn) | `process/` | Standards, rules, checklist từng công đoạn, gates, adapters theo ngôn ngữ |
| Cursor | `AGENTS.md`, `.cursor/rules/`, `.cursor/skills/` | Rule + skill native của Cursor |
| Claude Code | `CLAUDE.md`, `.claude/rules/`, `.claude/skills/`, `.claude/agents/` | Rule, skill, subagent native của Claude Code |
| Installer | `install/install-into-repo.sh` | Copy kit vào repo dự án khác |

`process/` là nguồn sự thật (checklist/gate). `.cursor/` và `.claude/` chỉ là lớp gắn vào từng tool.

## 2. Share cho member trong dự án

### Cách khuyến nghị: commit vào git repo dự án

1. Cài kit vào repo dự án (mục 3)
2. Commit các file đã cài
3. Member khác chỉ cần `git pull` / clone — **không cần cài lại từng máy**

### Cách gửi nhanh: zip

Từ root repo kit (`my_skill`):

```bash
zip -r sdlc-kit.zip process .cursor .claude AGENTS.md CLAUDE.md install README.md GUIDE.md
```

**Zip những gì**

- Bắt buộc: `process/`, `.cursor/`, `.claude/`, `AGENTS.md`, `CLAUDE.md`, `install/`
- Nên có: `README.md`, `GUIDE.md`
- Không cần: `.git/`, file tạm, artifact build

**Không zip** secret, `.env`, credential, dữ liệu production.

## 3. Cài đặt vào repo dự án

### Cách A — Script (khuyến nghị)

1. Giải nén `sdlc-kit.zip` (hoặc clone repo kit)
2. Chạy:

```bash
# Cài đủ Cursor + Claude + process
./install/install-into-repo.sh /path/to/project-repo

# Chỉ Cursor
./install/install-into-repo.sh /path/to/project-repo --cursor

# Chỉ Claude Code
./install/install-into-repo.sh /path/to/project-repo --claude

# Chỉ process/
./install/install-into-repo.sh /path/to/project-repo --process-only
```

3. Commit các file vừa được copy trong repo dự án
4. Chỉnh `process/adapters/<lang>/adapter.yml` cho khớp lệnh test/lint/CI thật của dự án

Script **ghi đè** file trùng tên trong pack; không xóa rule/skill khác không cùng tên. `process/` được merge: file kit ghi đè đúng path, file dự án tự thêm (adapter riêng, ghi chú) được giữ. `adapter.yml` trùng tên vẫn bị ghi đè — xem diff trước khi commit.

### Cách B — Copy tay

Copy vào **root** repo dự án:

```text
process/
.cursor/
.claude/
AGENTS.md
CLAUDE.md
```

### Cách C — Dùng trực tiếp repo kit

Mở chính repo `my_skill` trong Cursor/Claude Code để dùng ngay (phù hợp thử nghiệm, chưa gắn vào app).

## 4. Sử dụng hàng ngày

### Bước chung

1. Mở **repo dự án đã cài kit** bằng Cursor hoặc Claude Code
2. Bắt đầu bằng skill `/sdlc-orchestrate`
3. Chọn profile:
   - `greenfield` — làm mới / tính năng mới (full checklist)
   - `maintain` — sửa hệ thống lớn (thêm impact analysis + regression)
   - `hotfix` — vá nóng (rút gọn mục không chặn; vẫn bắt buộc an toàn/test/rollback)
4. Làm lần lượt theo công đoạn; **chỉ sang bước sau khi gate required đã pass có evidence**
5. Dùng adapter ngôn ngữ tương ứng trong `process/adapters/` để chạy test/lint/sast/smoke

### Cursor

- Rules trong `.cursor/rules/` tự áp dụng
- Gõ `/sdlc-orchestrate` hoặc nhờ agent bắt đầu quy trình SDLC
- Skill từng giai đoạn:
  - `/sdlc-specify`
  - `/sdlc-design`
  - `/sdlc-tdd-red`
  - `/sdlc-implement`
  - `/sdlc-refactor`
  - `/sdlc-review`
  - `/sdlc-verify`
  - `/sdlc-release`

### Claude Code

- `CLAUDE.md` + `.claude/rules/` load khi mở session
- Skill: cùng tên như Cursor (`/sdlc-orchestrate`, …)
- Có thể dùng subagent trong `.claude/agents/` khi cần tách ngữ cảnh (review độc lập với implement, v.v.)

### Thứ tự công đoạn + gate

| Công đoạn | Skill | Gate |
| --- | --- | --- |
| Orchestrate | `sdlc-orchestrate` | điều phối |
| Specify | `sdlc-specify` | `G1-spec-ready` |
| Design | `sdlc-design` | `G2-design-ready` |
| TDD Red | `sdlc-tdd-red` | `G3-tests-defined` |
| Implement | `sdlc-implement` | `G4-implementation-green` |
| Refactor | `sdlc-refactor` | giữ G4 xanh |
| Review | `sdlc-review` | `G5-review-approved` |
| Verify | `sdlc-verify` | `G6-nfr-verified` |
| Release | `sdlc-release` | `G7-release-ready` |

Checklist chi tiết nằm ở `process/skills/*/SKILL.md`.  
Gate chi tiết nằm ở `process/gates/*.yml`.

## 5. Quy tắc chất lượng cần nhớ

1. Không chuyển stage khi gate **required** đang đỏ
2. Không tick checklist khi chưa có evidence (log test, review approve, artifact, CI…) — xem `process/rules/evidence.md`
3. Mặc định TDD: test đỏ → code xanh → refactor; bug fix phải reproduce fail trước; mỗi AC cần cover **normal / abnormal / edge / error flow / exception** (N/A phải có lý do) — xem `process/rules/testing.md` và `process/skills/03-tdd-red/SKILL.md`
3b. Coding phải tuân thủ `process/standards/coding-standards.md` + `process/rules/coding-conventions.md` + `process/rules/secure-coding.md` + style/lint local của repo. Bắt buộc: naming (biến/hàm/class), đúng package structure, tách file khi cần, design system (UI), clean/maintainable/extensible, chống SQL/HTML injection & OWASP; **complexity ≤ 12**, **nesting if/for/while ≤ 2**, **cấm query trong vòng lặp (N+1)**; lint/format xanh trước gate G4
3c. Spec/Design phải “đẩy” ràng buộc chất lượng sớm: AC có ID, security expectations, scale assumptions, anti-N+1 data-access plan, decomposition cho complexity/nesting, map design system — xem `requirements-quality` / `design-quality`
3d. Review/Verify/Release: design conformance, case-class còn đủ, cấm flaky mới, backup trước migration rủi ro, version/tag, canary cho high-risk, post-release verification có owner
4. Không commit secret; không log token/PII thô
5. NFR bắt buộc khi đụng flow liên quan: security, logging, tracing, metrics, timeout/retry/idempotency
6. Maintain/hotfix trên module dùng chung: bắt buộc impact analysis
7. Đụng dữ liệu nhạy cảm: theo `process/rules/data-privacy.md`
8. Thêm/upgrade dependency: theo `process/rules/dependencies.md`
9. AC đổi giữa chừng: quay lại Specify và mở lại gate downstream
10. Thay đổi hành vi lộ ra ngoài: cập nhật docs/contracts/changelog trong cùng delivery
11. Artifact từng stage phải là file đã điền trong `process/templates/` theo `process/rules/output-quality.md`. Không nộp bản copy checklist, không dùng câu mơ hồ ("works", "handle errors", "TBD" không có owner)
12. Lệnh adapter còn chữ `UNCONFIGURED` (secrets, SAST, audit, CI status) là **fail** cho đến khi thay bằng lệnh thật của repo. `gofmt -l` có file là format chưa đạt

Xem thêm: `process/rules/`, `process/standards/definition-of-done.md` (process version hiện tại trong `process/VERSION`)

## 6. Checklist onboarding member mới

- [ ] Đã clone/pull repo dự án có sẵn kit **hoặc** nhận `sdlc-kit.zip` và chạy installer
- [ ] Mở project bằng Cursor và/hoặc Claude Code thành công
- [ ] Chạy thử `/sdlc-orchestrate` trên một thay đổi nhỏ
- [ ] Biết chọn đúng profile (`greenfield` / `maintain` / `hotfix`)
- [ ] Đã xem `process/adapters/<lang>/` khớp CI dự án
- [ ] Biết không bypass gate khi thiếu evidence

## 7. Cập nhật kit sau này

Khi kit gốc có version mới:

1. Lấy bản mới (git pull / zip mới)
2. Chạy lại `./install/install-into-repo.sh /path/to/project-repo`
3. Review diff (đặc biệt `process/adapters/` nếu repo đã customize)
4. Commit cập nhật vào repo dự án

Giữ customize adapter/CI ở repo dự án; tránh sửa checklist lõi trừ khi team thống nhất nâng `process/VERSION`.
