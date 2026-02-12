# 📚 CẤU TRÚC ỨNG DỤNG MOBILE APP ĐỌC TRUYỆN TIÊN HIỆP / HUYỀN HUYỄN
Công nghệ: Flutter (Mobile) + Laravel (Backend API)

---

# I. DANH SÁCH MÀN HÌNH & TÍNH NĂNG

---

# 1. Splash + Onboarding

## ✅ NÊN CÓ
- Hiển thị logo + loading cấu hình hệ thống
- Kiểm tra phiên bản app (force update nếu cần)
- Kiểm tra token đăng nhập (auto login nếu có)
- Điều hướng vào Home

## 💡 CÓ THỂ CÓ
- Slide giới thiệu tính năng nổi bật
- Chọn thể loại yêu thích ban đầu
- Chọn theme mặc định (Dark mode)
- Xin quyền notification

---

# 2. Home (Trang chủ)

## ✅ NÊN CÓ
- Section: Mới cập nhật
- Section: Truyện hot
- Section: Hoàn thành
- Danh sách truyện dạng grid/list (bìa + tên + tag)
- Infinite scroll / phân trang
- Pull to refresh
- Điều hướng sang Story Detail

## 💡 CÓ THỂ CÓ
- Banner slider truyện đề cử
- Section “Đọc tiếp”
- Nhãn HOT / NEW / FULL
- Top ngày / tuần / tháng
- Skeleton loading

---

# 3. Genres / Discover (Khám phá)

## ✅ NÊN CÓ
- Danh sách thể loại
- Danh sách truyện theo thể loại
- Bộ lọc:
  - Trạng thái (Đang ra / Hoàn thành)
  - Sắp xếp (Mới cập nhật / Lượt xem)

## 💡 CÓ THỂ CÓ
- Lọc theo số chương (100+, 500+, 1000+)
- Lọc theo tag phụ (Hệ thống, Trọng sinh, Dị giới…)
- Random truyện

---

# 4. Search (Tìm kiếm)

## ✅ NÊN CÓ
- Ô nhập tìm kiếm
- Debounce khi gọi API
- Hiển thị kết quả theo tên truyện
- Empty state khi không có kết quả

## 💡 CÓ THỂ CÓ
- Lịch sử tìm kiếm
- Gợi ý từ khóa hot
- Tìm theo tác giả
- Auto suggest khi đang gõ

---

# 5. Story Detail (Chi tiết truyện)

## ✅ NÊN CÓ
- Ảnh bìa
- Tên truyện
- Tác giả
- Mô tả (expand/collapse)
- Thể loại
- Trạng thái (Đang ra / Hoàn thành)
- Tổng số chương
- Nút:
  - Đọc từ đầu
  - Đọc tiếp
  - Theo dõi / Bỏ theo dõi
- Preview danh sách chương (10–20 chương gần nhất)

## 💡 CÓ THỂ CÓ
- Đánh giá sao
- Lượt xem
- Số người theo dõi
- Bình luận
- Truyện cùng thể loại
- Share truyện

---

# 6. Chapter List (Danh sách chương)

## ✅ NÊN CÓ
- Danh sách chương phân trang
- Đánh dấu chương đã đọc
- Nhảy chương theo số
- Sắp xếp tăng/giảm (Chương 1 → cuối hoặc ngược lại)

## 💡 CÓ THỂ CÓ
- Tìm theo tên chương
- Hiển thị ngày cập nhật
- Lọc chương chưa đọc
- Hiển thị chương VIP

---

# 7. Reader (Màn đọc – Quan trọng nhất)

## ✅ NÊN CÓ
- Hiển thị nội dung text sạch
- Scroll mượt
- Next / Prev chương
- Lưu tiến độ tự động
- Prefetch chương kế tiếp
- Tuỳ chỉnh:
  - Font size
  - Line height
  - Dark / Light mode

## 💡 CÓ THỂ CÓ
- Tự động chuyển chương khi scroll hết
- Thanh progress %
- Tap giữa màn mở menu
- Vuốt chuyển chương
- TTS đọc truyện
- Bookmark đoạn
- Offline tải chương

---

# 8. Library (Tủ sách)

## ✅ NÊN CÓ
- Tab Theo dõi
- Tab Lịch sử đọc
- Resume đọc tiếp
- Bỏ theo dõi

## 💡 CÓ THỂ CÓ
- Thông báo truyện có chương mới
- Sắp xếp theo mới cập nhật
- Nhóm theo trạng thái
- Tải offline từ tủ sách

---

# 9. Profile / Settings (Cá nhân)

## ✅ NÊN CÓ
- Đăng nhập / Đăng xuất
- Cài đặt font mặc định
- Cài đặt theme mặc định
- Điều khoản & Chính sách
- Version app
- Contact hỗ trợ

## 💡 CÓ THỂ CÓ
- Đồng bộ đa thiết bị
- Thống kê:
  - Số chương đã đọc
  - Tổng thời gian đọc
- Premium / Nạp coin

---

# II. LUỒNG NGƯỜI DÙNG CƠ BẢN

Splash → Home  
Home → Story Detail  
Story Detail → Chapter List  
Chapter List → Reader  
Reader → Library (Resume)  
Profile → Settings  

---

# III. PHẠM VI MVP ĐỂ PUBLIC STORE

BẮT BUỘC PHẢI MƯỢT:
- Home
- Story Detail
- Chapter List
- Reader
- Library
- Settings

Search và Discover có thể làm ở mức cơ bản.

---

# IV. GHI CHÚ TRIỂN KHAI

- Tập trung tối ưu Reader (trải nghiệm đọc quyết định giữ chân user)
- Phân trang tất cả danh sách lớn
- Cache nội dung chương để đọc mượt
- Lưu tiến độ đọc chính xác
- Chuẩn bị sẵn nền tảng để thêm monetization sau

---

**End of Document**
