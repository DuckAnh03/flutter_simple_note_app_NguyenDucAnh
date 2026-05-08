# Flutter Simple Note App

Ứng dụng ghi chú đơn giản được xây dựng bằng Flutter.

## Tính năng

- Tạo ghi chú mới
- Chỉnh sửa ghi chú
- Xóa ghi chú (swipe trái hoặc sử dụng nút xóa)
- Xem danh sách ghi chú
- Lưu trữ cục bộ bằng SQLite
- Hiển thị ngày cập nhật ghi chú

## Demo
![](screenshots/home_screen.png)
![](screenshots/add_new_note.png)
![](screenshots/home_screeen_with_new_note.png)
![](screenshots/edit_note.png)
![](screenshots/delete_note.png)
## 🛠 Yêu cầu

- Flutter SDK (phiên bản 3.0 trở lên)
- Dart 2.19+

## 📦 Dependencies

```yaml
provider: ^6.0.0
sqflite: ^2.0.0
path: ^1.8.0
```

## 🚀 Cách chạy

1. **Clone hoặc tải project**
   ```bash
   git clone <repo_url>
   cd flutter_simple_note_app
   ```

2. **Cài đặt dependencies**
   ```bash
   flutter pub get
   ```

3. **Chạy ứng dụng**
   ```bash
   flutter run
   ```

## 📂 Cấu trúc Project

```
lib/
├── main.dart                 # Điểm bắt đầu ứng dụng
├── models/
│   └── note.dart            # Model ghi chú
├── database/
│   └── db_helper.dart       # Xử lý SQLite
├── providers/
│   └── note_provider.dart   # Quản lý state với Provider
├── screens/
│   ├── home_page.dart       # Màn hình chính
│   └── note_editor_screen.dart  # Màn hình tạo/sửa ghi chú
└── widgets/
    └── note_card.dart       # Widget thẻ ghi chú
```

## 💡 Cách sử dụng

- **Thêm ghi chú**: Nhấn nút `+` ở góc dưới phải
- **Sửa ghi chú**: Nhấn vào ghi chú cần sửa
- **Xóa ghi chú**: 
  - Vuốt trái trên ghi chú, hoặc
  - Mở ghi chú và nhấn nút xóa ở thanh công cụ

