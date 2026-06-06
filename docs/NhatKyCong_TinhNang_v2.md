# NhậtKý Công — Tài liệu Tính Năng Đầy Đủ

> **Phiên bản:** 2.0 (Cập nhật sau nghiên cứu thị trường)
> **Nền tảng:** Mobile App (iOS & Android)
> **Mô hình:** Miễn phí hoàn toàn (giai đoạn đầu)
> **Đối tượng:** Cá nhân / Freelancer & Tổ chức (hộ kinh doanh → doanh nghiệp vừa ≤50 người)

---

## Ký hiệu phân loại

| Ký hiệu | Ý nghĩa |
|---------|---------|
| 🟣 Core | Tính năng cốt lõi, bắt buộc có ở MVP |
| 🔵 Cá nhân | Dành cho Freelancer / người dùng cá nhân |
| 🟠 Tổ chức | Dành cho doanh nghiệp / hộ kinh doanh |
| 🟢 Cả hai | Áp dụng cho cả 2 loại tài khoản |
| ⭐ Mới | Tính năng đề xuất thêm sau nghiên cứu |

---

## 1. Onboarding & Đăng nhập

| # | Tính năng | Đối tượng |
|---|-----------|-----------|
| 1.1 | Đăng nhập bằng Google | 🟣 Core |
| 1.2 | Đăng nhập bằng Zalo | 🟣 Core |
| 1.3 | Tiếp tục ẩn danh (Anonymous) — dữ liệu lưu local | 🟣 Core |
| 1.4 | Chọn loại tài khoản: Cá nhân hoặc Tổ chức | 🟣 Core |
| 1.5 | Nâng cấp tài khoản ẩn danh → Google / Zalo (giữ nguyên dữ liệu) | 🟢 Cả hai |
| 1.6 | ⭐ Onboarding tour hướng dẫn lần đầu (3–5 bước) | 🟢 Cả hai |
| 1.7 | ⭐ Hồ sơ cá nhân: ảnh đại diện, tên, nghề nghiệp, múi giờ | 🟢 Cả hai |
| 1.8 | ⭐ Đổi loại tài khoản Cá nhân ↔ Tổ chức sau khi đăng ký | 🟢 Cả hai |

---

## 2. Chấm công

### 2A. Cá nhân / Freelancer

| # | Tính năng | Đối tượng |
|---|-----------|-----------|
| 2A.1 | Check-in / Check-out thủ công bằng nút bấm lớn | 🟣 Core |
| 2A.2 | Chỉnh sửa giờ chấm công sau khi bấm (nếu quên) | 🔵 Cá nhân |
| 2A.3 | Ghi chú theo từng lần chấm công | 🔵 Cá nhân |
| 2A.4 | Tính tổng giờ làm theo ngày / tuần / tháng | 🔵 Cá nhân |
| 2A.5 | Quản lý nhiều dự án / khách hàng — gắn tag khi chấm công | 🔵 Cá nhân |
| 2A.6 | Tính thu nhập theo giờ (nhập rate/giờ cho từng dự án) | 🔵 Cá nhân |
| 2A.7 | ⭐ Bộ đếm giờ (Timer) chạy ngầm khi đang làm việc | 🔵 Cá nhân |
| 2A.8 | ⭐ Nghỉ giữa ca: ghi nhận giờ nghỉ trưa / break tự động | 🔵 Cá nhân |
| 2A.9 | ⭐ Mục tiêu giờ làm hàng ngày / tuần (goal setting) | 🔵 Cá nhân |
| 2A.10 | ⭐ Widget màn hình chính: check-in/out 1 chạm không mở app | 🔵 Cá nhân |

### 2B. Tổ chức

| # | Tính năng | Đối tượng |
|---|-----------|-----------|
| 2B.1 | Nhân viên tự check-in / check-out trên app | 🟣 Core |
| 2B.2 | Check-in bằng QR Code do admin tạo (chống gian lận) | 🟠 Tổ chức |
| 2B.3 | Xác minh vị trí GPS khi chấm công (bán kính tùy chỉnh) | 🟠 Tổ chức |
| 2B.4 | ⭐ Geofencing: tự động cảnh báo nếu chấm công ngoài vùng | 🟠 Tổ chức |
| 2B.5 | Quản lý danh sách nhân viên (thêm, sửa, xóa, phân nhóm) | 🟠 Tổ chức |
| 2B.6 | Theo dõi đi trễ / về sớm / vắng mặt theo quy định ca | 🟠 Tổ chức |
| 2B.7 | ⭐ Quản lý ca làm việc: ca sáng, ca chiều, ca tối, xoay ca | 🟠 Tổ chức |
| 2B.8 | ⭐ Lịch phân ca hàng tuần (drag & drop) | 🟠 Tổ chức |
| 2B.9 | ⭐ Nhân viên đăng ký đổi ca / xin người thay thế | 🟠 Tổ chức |
| 2B.10 | Bảng chấm công tháng cho từng nhân viên | 🟠 Tổ chức |
| 2B.11 | Xuất báo cáo chấm công dạng Excel / PDF | 🟠 Tổ chức |
| 2B.12 | ⭐ Thông báo realtime cho admin khi nhân viên trễ / vắng | 🟠 Tổ chức |
| 2B.13 | ⭐ Chấm công hộ / chấm công giúp (admin override có log) | 🟠 Tổ chức |

---

## 3. Quản lý nghỉ phép ⭐ (Nhóm mới)

| # | Tính năng | Đối tượng |
|---|-----------|-----------|
| 3.1 | ⭐ Nhân viên xin nghỉ phép / nghỉ ốm qua app | 🟠 Tổ chức |
| 3.2 | ⭐ Admin duyệt / từ chối đơn nghỉ trên app | 🟠 Tổ chức |
| 3.3 | ⭐ Theo dõi số ngày phép còn lại theo năm | 🟠 Tổ chức |
| 3.4 | ⭐ Các loại nghỉ: phép năm, nghỉ ốm, nghỉ không lương, nghỉ lễ | 🟠 Tổ chức |
| 3.5 | ⭐ Đồng bộ ngày nghỉ lễ quốc gia Việt Nam tự động | 🟢 Cả hai |
| 3.6 | ⭐ Cá nhân: ghi nhận ngày nghỉ / ngày không làm việc | 🔵 Cá nhân |

---

## 4. Lịch âm dương

| # | Tính năng | Đối tượng |
|---|-----------|-----------|
| 4.1 | Hiển thị đồng thời ngày âm + ngày dương trên mọi màn hình | 🟣 Core |
| 4.2 | Chuyển đổi qua lại âm lịch ↔ dương lịch | 🟢 Cả hai |
| 4.3 | Hiển thị ngày lễ Việt Nam, ngày nghỉ lễ quốc gia | 🟢 Cả hai |
| 4.4 | Hiển thị tiết khí 24 tiết trong năm | 🟢 Cả hai |
| 4.5 | Hiển thị ngày hoàng đạo / hắc đạo | 🟢 Cả hai |
| 4.6 | Nhắc ngày giỗ, lễ, cúng theo âm lịch hàng năm | 🟢 Cả hai |
| 4.7 | ⭐ Tra cứu Can Chi (Thiên Can / Địa Chi) của ngày, tháng, năm | 🟢 Cả hai |
| 4.8 | ⭐ Xem pha mặt trăng (New Moon, Full Moon) trực quan | 🟢 Cả hai |
| 4.9 | ⭐ Tháng nhuận âm lịch: cảnh báo và tính đúng ngày lặp lại | 🟢 Cả hai |
| 4.10 | ⭐ Chuyển đổi nhanh: nhập 1 ngày âm → hiện ngày dương và ngược lại | 🟢 Cả hai |
| 4.11 | ⭐ Mini widget lịch âm dương trên màn hình chính điện thoại | 🟢 Cả hai |

---

## 5. Đặt lịch hẹn & Thông báo

| # | Tính năng | Đối tượng |
|---|-----------|-----------|
| 5.1 | Tạo lịch hẹn theo ngày dương hoặc ngày âm | 🟣 Core |
| 5.2 | Lặp lại: 1 lần / hằng ngày / hằng tuần / hằng tháng / hằng năm | 🟣 Core |
| 5.3 | Lặp theo âm lịch (vd: mùng 1, rằm hàng tháng âm) | 🟢 Cả hai |
| 5.4 | Thông báo push trước sự kiện (5p / 15p / 30p / 1h / 1 ngày) | 🟢 Cả hai |
| 5.5 | Tùy chỉnh nội dung & âm thanh / rung thông báo | 🟢 Cả hai |
| 5.6 | Gắn nhãn màu / phân loại sự kiện (công việc, cá nhân, gia đình...) | 🟢 Cả hai |
| 5.7 | ⭐ Đính kèm file / ảnh / ghi chú vào sự kiện | 🟢 Cả hai |
| 5.8 | ⭐ Nhắc nhở thông minh: nhắc lại nếu chưa xác nhận đã xem | 🟢 Cả hai |
| 5.9 | ⭐ Liên kết sự kiện với dự án / khách hàng (cá nhân) | 🔵 Cá nhân |
| 5.10 | ⭐ Lịch hẹn nhóm: tạo sự kiện, mời thành viên tổ chức | 🟠 Tổ chức |
| 5.11 | ⭐ Nhắc nhở qua Zalo / SMS (tùy chọn kênh thông báo) | 🟢 Cả hai |
| 5.12 | ⭐ Lịch toàn bộ tổ chức: xem lịch chung của cả công ty | 🟠 Tổ chức |
| 5.13 | ⭐ Lặp lại tuỳ chỉnh: mỗi X ngày, mỗi X tuần, ngày cụ thể trong tuần | 🟢 Cả hai |

---

## 6. Thống kê & Báo cáo

### 6A. Cá nhân / Freelancer

| # | Tính năng | Đối tượng |
|---|-----------|-----------|
| 6A.1 | Tổng giờ làm theo ngày / tuần / tháng / năm | 🔵 Cá nhân |
| 6A.2 | Thu nhập ước tính theo giờ và theo dự án | 🔵 Cá nhân |
| 6A.3 | Biểu đồ năng suất: giờ làm theo tuần (bar chart) | 🔵 Cá nhân |
| 6A.4 | ⭐ So sánh năng suất tuần này vs tuần trước | 🔵 Cá nhân |
| 6A.5 | ⭐ Thống kê theo dự án / khách hàng (pie chart) | 🔵 Cá nhân |
| 6A.6 | Xuất báo cáo dạng PDF / CSV | 🔵 Cá nhân |
| 6A.7 | ⭐ Timesheet tuần gửi cho khách hàng (xuất PDF chuyên nghiệp) | 🔵 Cá nhân |

### 6B. Tổ chức

| # | Tính năng | Đối tượng |
|---|-----------|-----------|
| 6B.1 | Tổng hợp giờ làm toàn bộ nhân viên | 🟠 Tổ chức |
| 6B.2 | Thống kê đi trễ / vắng mặt theo tháng / quý | 🟠 Tổ chức |
| 6B.3 | ⭐ Tính lương sơ bộ: lương cơ bản + tăng ca + khấu trừ nghỉ | 🟠 Tổ chức |
| 6B.4 | ⭐ Dashboard realtime: ai đang làm, ai trễ, ai vắng hôm nay | 🟠 Tổ chức |
| 6B.5 | ⭐ Thống kê tăng ca (overtime) theo nhân viên / bộ phận | 🟠 Tổ chức |
| 6B.6 | ⭐ Báo cáo tuân thủ: đảm bảo đúng luật lao động Việt Nam | 🟠 Tổ chức |
| 6B.7 | Xuất báo cáo Excel / PDF | 🟠 Tổ chức |
| 6B.8 | ⭐ Gửi báo cáo tự động qua email / Zalo theo lịch (cuối tháng) | 🟠 Tổ chức |

---

## 7. Quản lý tổ chức ⭐ (Nhóm mới — tách riêng)

| # | Tính năng | Đối tượng |
|---|-----------|-----------|
| 7.1 | ⭐ Tạo / quản lý phòng ban, bộ phận | 🟠 Tổ chức |
| 7.2 | ⭐ Hồ sơ nhân viên: thông tin cá nhân, vị trí, ngày vào làm | 🟠 Tổ chức |
| 7.3 | ⭐ Mã nhân viên / mã chấm công riêng cho từng người | 🟠 Tổ chức |
| 7.4 | ⭐ Cài đặt quy định giờ làm: giờ vào, giờ ra, thời gian tính trễ | 🟠 Tổ chức |
| 7.5 | Phân quyền: Admin / Quản lý / Nhân viên | 🟠 Tổ chức |
| 7.6 | ⭐ Thông báo nội bộ: admin gửi thông báo đến toàn bộ nhân viên | 🟠 Tổ chức |
| 7.7 | ⭐ Mã mời (invite code) để nhân viên tham gia tổ chức | 🟠 Tổ chức |
| 7.8 | Quản lý thông tin tổ chức: tên công ty, logo, múi giờ, địa chỉ | 🟠 Tổ chức |

---

## 8. Cài đặt & Cá nhân hóa

| # | Tính năng | Đối tượng |
|---|-----------|---------|
| 8.1 | Giao diện sáng / tối (Dark mode / Light mode) | 🟢 Cả hai |
| 8.2 | Ngôn ngữ: Tiếng Việt / English | 🟢 Cả hai |
| 8.3 | Cài giờ nhắc check-in / check-out hàng ngày | 🟢 Cả hai |
| 8.4 | Thiết lập giờ làm việc mặc định | 🟢 Cả hai |
| 8.5 | Sao lưu & đồng bộ dữ liệu lên cloud | 🟢 Cả hai |
| 8.6 | Khóa app bằng PIN / Face ID / Fingerprint | 🟢 Cả hai |
| 8.7 | ⭐ Ngày bắt đầu tuần: Thứ 2 hoặc Chủ nhật | 🟢 Cả hai |
| 8.8 | ⭐ Định dạng giờ: 12h (AM/PM) hoặc 24h | 🟢 Cả hai |
| 8.9 | ⭐ Tùy chỉnh màu chủ đề (accent color) | 🟢 Cả hai |
| 8.10 | ⭐ Cỡ chữ: nhỏ / vừa / lớn (accessibility) | 🟢 Cả hai |
| 8.11 | ⭐ Chế độ không làm phiền: tắt thông báo theo khung giờ | 🟢 Cả hai |
| 8.12 | ⭐ Xóa tài khoản & toàn bộ dữ liệu (GDPR compliant) | 🟢 Cả hai |

---

## 9. Tiện ích & Tích hợp ⭐ (Nhóm mới)

| # | Tính năng | Đối tượng |
|---|-----------|-----------|
| 9.1 | ⭐ Widget màn hình chính iOS (Today widget) | 🟢 Cả hai |
| 9.2 | ⭐ Widget màn hình chính Android | 🟢 Cả hai |
| 9.3 | ⭐ Đồng bộ 2 chiều với Google Calendar | 🟢 Cả hai |
| 9.4 | ⭐ Chia sẻ lịch / sự kiện qua link / Zalo / Messenger | 🟢 Cả hai |
| 9.5 | ⭐ Siri / Google Assistant: "Check-in NhậtKý Công" | 🔵 Cá nhân |
| 9.6 | ⭐ Apple Watch / WearOS: check-in từ đồng hồ thông minh | 🔵 Cá nhân |
| 9.7 | ⭐ Chế độ offline hoàn toàn, đồng bộ khi có mạng | 🟢 Cả hai |
| 9.8 | ⭐ Import dữ liệu từ Excel / CSV (tổ chức nhập nhân viên hàng loạt) | 🟠 Tổ chức |

---

## 10. Bảo mật & Quyền riêng tư ⭐ (Nhóm mới)

| # | Tính năng | Đối tượng |
|---|-----------|-----------|
| 10.1 | ⭐ Mã hóa dữ liệu end-to-end trên cloud | 🟢 Cả hai |
| 10.2 | ⭐ Nhật ký hoạt động (audit log): ai thay đổi gì, khi nào | 🟠 Tổ chức |
| 10.3 | ⭐ Chống gian lận chấm công: phát hiện GPS giả / VPN | 🟠 Tổ chức |
| 10.4 | ⭐ Xác thực 2 bước (2FA) cho tài khoản tổ chức | 🟠 Tổ chức |
| 10.5 | ⭐ Chính sách quyền riêng tư rõ ràng, tuân thủ Nghị định 13/2023/NĐ-CP | 🟢 Cả hai |
| 10.6 | ⭐ Không bán dữ liệu người dùng cho bên thứ ba | 🟢 Cả hai |

---

## Tổng quan số lượng tính năng

| Nhóm | Tính năng hiện có | Tính năng mới đề xuất ⭐ | Tổng |
|------|:-----------------:|:----------------------:|:----:|
| 1. Onboarding & Đăng nhập | 5 | 3 | 8 |
| 2. Chấm công | 13 | 10 | 23 |
| 3. Quản lý nghỉ phép (mới) | 0 | 6 | 6 |
| 4. Lịch âm dương | 5 | 6 | 11 |
| 5. Đặt lịch hẹn & Thông báo | 7 | 6 | 13 |
| 6. Thống kê & Báo cáo | 8 | 7 | 15 |
| 7. Quản lý tổ chức (mới) | 0 | 8 | 8 |
| 8. Cài đặt & Cá nhân hóa | 6 | 6 | 12 |
| 9. Tiện ích & Tích hợp (mới) | 0 | 8 | 8 |
| 10. Bảo mật & Quyền riêng tư (mới) | 0 | 6 | 6 |
| **TỔNG CỘNG** | **44** | **66** | **~110 tính năng** |

---

## Lộ trình phát triển 3 Phase

### 🚀 Phase 1 — MVP (Tháng 1–2)
*Mục tiêu: Ra mắt được, dùng được ngay*

**Cá nhân:**
- Onboarding (Google, Zalo, Anonymous) + chọn loại tài khoản
- Check-in / Check-out thủ công + timer chạy ngầm
- Lịch âm dương đầy đủ (hiển thị, chuyển đổi, tiết khí)
- Đặt lịch hẹn cơ bản (1 lần + lặp lại hằng ngày/tuần/tháng/năm)
- Thông báo push
- Thống kê giờ làm cơ bản

**Tổ chức:**
- Check-in / Check-out nhân viên
- Quản lý danh sách nhân viên cơ bản
- Mã mời tham gia tổ chức

---

### ⚙️ Phase 2 — Hoàn thiện (Tháng 3–5)
*Mục tiêu: Chuyên nghiệp, đủ dùng cho doanh nghiệp nhỏ*

- QR Code check-in + GPS xác minh vị trí + Geofencing
- Quản lý ca làm việc, lịch phân ca
- Nghỉ phép: xin nghỉ, duyệt nghỉ, theo dõi số ngày phép
- Dashboard realtime cho admin
- Tính lương sơ bộ
- Widget màn hình chính iOS & Android
- Đồng bộ Google Calendar
- Xuất báo cáo Excel / PDF
- Chế độ offline

---

### 🌟 Phase 3 — Mở rộng (Tháng 6–9)
*Mục tiêu: Nổi bật trên thị trường, tính năng độc đáo*

- Lịch hẹn nhóm + thông báo qua Zalo / SMS
- Apple Watch / WearOS support
- Siri / Google Assistant integration
- Timesheet gửi khách hàng (freelancer)
- Audit log & chống gian lận chấm công
- Thống kê nâng cao: so sánh, xu hướng, biểu đồ
- Gửi báo cáo tự động cuối tháng
- Import/export hàng loạt
- Xác thực 2 bước (2FA)

---

## Điểm khác biệt cạnh tranh (USP)

| # | Điểm mạnh độc đáo |
|---|------------------|
| 1 | **Duy nhất** tích hợp âm lịch sâu vào chấm công & lịch hẹn |
| 2 | Lặp lịch theo ngày âm (mùng 1, rằm) — không app nào ở VN có |
| 3 | Giao diện tiếng Việt hoàn toàn, phù hợp văn hoá Việt |
| 4 | Đăng nhập Zalo — quen thuộc với 99% người dùng VN |
| 5 | Chạy offline hoàn toàn — không cần mạng vẫn chấm công được |
| 6 | Một app cho cả cá nhân lẫn doanh nghiệp nhỏ |

---

*Tài liệu NhậtKý Công v2.0 — Cập nhật sau nghiên cứu thị trường tháng 6/2026*
