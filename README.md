# design-codebase

> Thiết kế và đánh giá codebase Java/Spring Boot cho AI coding agent, với luật kiến trúc được kiểm tra bằng test.

## Giới thiệu

AI coding agent thường viết tiếp theo những gì đã có trong codebase. Nền móng gọn gàng
thì code sau dễ đi đúng hướng; nền móng lộn xộn thì sự lộn xộn dễ bị nhân lên.

`design-codebase` là một skill giúp làm đúng phần nền đó:

- **Dự án mới:** hỏi yêu cầu, đề xuất module, chờ bạn duyệt, dựng khung và một feature mẫu.
- **Dự án đã có:** đo và đọc code, chỉ ra vấn đề kèm bằng chứng, đề xuất lộ trình mở rộng.
- **Giữ thiết kế:** ghi vào `architecture.yml` và kiểm tra bằng ArchUnit.

Nguyên tắc: thiết kế đơn giản nhất đủ đáp ứng yêu cầu, nhận xét phải có bằng chứng,
và người quyết định là bạn.

Phạm vi hiện tại: Java 17+, Spring Boot, modular monolith.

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

## Trạng thái (0.1.0)

Đã có: skill cho hai chế độ và template `ArchitectureTest.java`.

Chưa có:

- **Chưa chạy thử `ArchitectureTest.java`** (chưa biên dịch, chưa test với ArchUnit).
- Thư viện đọc trực tiếp `architecture.yml` (hiện test giữ một bản sao).
- Hook tự chạy kiểm tra sau khi AI sửa file.
- Workflow CI mẫu.
- Đánh giá xem skill có làm codebase tốt hơn thật không.

Skill chỉ là lời hướng dẫn. Muốn luật không bị AI nới, cần bắt buộc test trong CI,
bảo vệ nhánh chính và yêu cầu người duyệt khi đổi file luật.
