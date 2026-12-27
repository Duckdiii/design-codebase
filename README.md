# design-codebase

> Thiết kế và đánh giá codebase cho AI coding agent, với luật kiến trúc được kiểm tra bằng test.

## Giới thiệu

AI coding agent thường viết tiếp theo những gì đã có trong codebase. Nền móng gọn gàng
thì code sau dễ đi đúng hướng; nền móng lộn xộn thì sự lộn xộn dễ bị nhân lên.

`design-codebase` là một skill giúp làm đúng phần nền đó:

- **Dự án mới:** hỏi yêu cầu, đề xuất module, chờ bạn duyệt, dựng khung và một feature mẫu.
- **Dự án đã có:** đo và đọc code, chỉ ra vấn đề kèm bằng chứng, đề xuất lộ trình mở rộng.
- **Giữ thiết kế:** ghi vào `architecture.yml` và kiểm tra bằng ArchUnit.

Nguyên tắc: thiết kế đơn giản nhất đủ đáp ứng yêu cầu, nhận xét phải có bằng chứng,
và người quyết định là bạn.

## Stack hỗ trợ

| Stack | Công cụ kiểm tra | Tình trạng |
|---|---|---|
| TypeScript / JavaScript | dependency-cruiser | Template được kiểm tra tự động trên dự án mẫu (`tests/`) |
| Java / Spring Boot | ArchUnit | Template được kiểm tra tự động trên dự án mẫu (`tests/`) |
| Stack khác | Tùy ngôn ngữ | Thiết kế và đánh giá được, chưa có template |

## Hai chế độ

- **new:** từ yêu cầu đến module, khung dự án, một feature mẫu và luật kiến trúc.
- **assess:** đo và đọc codebase, viết báo cáo, lộ trình; chỉ chặn vi phạm mới.

## Cài trong Claude Code

```
/plugin marketplace add Duckdiii/design-codebase
/plugin install design-codebase@design-codebase
```

Sau đó yêu cầu, ví dụ: "Đánh giá codebase này để mở rộng thêm tính năng X".

Agent khác đọc được định dạng skill có thể dùng thư mục `skills/design-codebase/`.

## Khóa luật

Skill chỉ là lời hướng dẫn. Để AI không nới luật:

1. Dùng mẫu trong `skills/design-codebase/assets/ci/` (workflow CI chạy bằng luật của
   nhánh chính, và `CODEOWNERS`).
2. Bảo vệ nhánh chính, bắt buộc check này và yêu cầu code owner duyệt.

## Chưa có

- Workflow CI mẫu cho Java (mới có cho TypeScript).
- Hook tự chạy kiểm tra sau khi AI sửa file.
- Ví dụ báo cáo đánh giá.
- Đo xem skill có làm codebase tốt hơn thật không.
