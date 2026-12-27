# design-codebase

Skill giúp AI coding agent thiết kế codebase Java/Spring Boot, hoặc đánh giá codebase
có sẵn và đề xuất hướng mở rộng, rồi khóa thiết kế bằng ArchUnit test.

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
