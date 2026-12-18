---
name: mfg-factory-kpi-daily-gemba
description: >-
  Kích hoạt khi: Ban giám đốc và Quản đốc chỉ biết kết quả sản xuất, chất lượng vào cuối tháng khi đã quá muộn để điều chỉnh. Xây dựng hệ thống Quản lý hằng ngày theo tầng (Tiered Daily Management) với bộ chỉ số SQDCPE (Safety, Quality, Delivery, Cost, People, Environment), thiết kế bảng KPI trực quan tại xưởng và quy trình đi hiện trường Gemba Walk hiệu quả. Đầu ra: Bộ từ điển KPI nhà máy theo khung SQDCPE (công thức tính, nguồn dữ liệu, tần suất, ngưỡng Xanh/Đỏ).
---

# Thiết lập bảng KPI nhà máy hằng ngày và quy trình đi hiện trường Gemba

> **Nhóm chuyên môn:** Sản xuất, Chất lượng, ISO & An toàn | **Repository:** `vbc-official/mfg-factory-kpi-daily-gemba`

## 1. Khi nào kích hoạt
- Ban giám đốc và Quản đốc chỉ biết kết quả sản xuất, chất lượng vào cuối tháng khi đã quá muộn để điều chỉnh.
- Các cuộc họp giao ban nhà máy kéo dài lan man, không tập trung vào số liệu thực tế và không chốt được người chịu trách nhiệm giải quyết vấn đề.
- Cần xây dựng văn hóa quản lý trực quan (Visual Management) và gắn kết đội ngũ quản lý với thực tế hiện trường sản xuất (Gemba).

## 2. Căn cứ pháp lý & Chuẩn nghiệp vụ
- Hệ thống Quản lý hằng ngày theo tầng (Tiered Daily Management: Tier 1 Tổ/Chuyền -> Tier 2 Phân xưởng -> Tier 3 Ban giám đốc nhà máy) trong Lean Management.
- Khung chỉ số vận hành nhà máy chuẩn SQDCPE (Safety - Quality - Delivery - Cost - People - Environment).
- Triết lý Gemba Walk (Go see - Ask why - Show respect) trong Hệ thống sản xuất Toyota (TPS).

## 3. Dữ liệu đầu vào cần thu thập
| Thông tin cần có | Mô tả & Yêu cầu cụ thể |
| :--- | :--- |
| **Mục tiêu chiến lược năm của nhà máy** | Các chỉ tiêu KPI cam kết của Ban giám đốc về doanh thu/sản lượng, tỷ lệ lỗi, giao hàng đúng hạn, chi phí và an toàn. |
| **Cơ cấu tổ chức phân xưởng** | Số lượng tổ/chuyền (Tier 1), số phân xưởng (Tier 2) và các phòng ban hỗ trợ (QC, Bảo trì, Kế hoạch, Kho, HSE). |
| **Nguồn dữ liệu phát sinh hằng ngày** | Nhật ký sản xuất, báo cáo QC, phiếu bảo trì, bảng chấm công và sổ theo dõi sự cố an toàn. |
| **Lịch trình họp giao ban và lộ trình xưởng** | Khung giờ chuyển ca, lịch họp điều hành hiện tại và sơ đồ mặt bằng di chuyển cho Gemba Walk. |

## 4. Quy trình thực hiện từng bước
### Bước 1: Lựa chọn bộ chỉ số KPI cốt lõi theo khung SQDCPE cho từng cấp
  - Chọn 1-2 chỉ số thiết thực nhất cho mỗi chữ cái SQDCPE ở cấp chuyền (Tier 1) và cấp nhà máy (Tier 3), ví dụ: S (Số ngày không tai nạn / Sự cố suýt xảy ra), Q (Tỷ lệ lỗi FTY% / Khiếu nại), D (Sản lượng đạt kế hoạch % / OTD%), C (Tỷ lệ phế phẩm % / OEE%), P (Tỷ lệ đi làm / Điểm 5S), E (Rò rỉ hóa chất / Điện năng).
  - Thiết lập ngưỡng Đạt (Xanh) và Không đạt (Đỏ) rõ ràng cho từng chỉ số.

### Bước 2: Thiết kế Bảng KPI Trực quan (SQDCPE Board) tại hiện trường
  - Đặt bảng trắng/bảng từ ngay tại khu vực trung tâm của từng chuyền (Tier 1) và phòng họp đứng của xưởng (Tier 2).
  - Dùng biểu đồ chữ cái S-Q-D-C-P-E hoặc lịch 31 ngày tô màu Xanh/Đỏ để nhìn vào là biết ngay tình trạng trong vòng 5 giây; phía dưới bảng là khu vực ghi Vấn đề phát sinh & Hành động khắc phục (Action Tracker).

### Bước 3: Thiết lập lịch họp đứng hằng ngày theo tầng (Tiered Stand-up Meetings)
  - Tier 1 (Đầu ca, 5-10 phút tại chuyền): Tổ trưởng điểm danh, kiểm tra mục tiêu ca mới, nhắc nhở điểm lỗi/an toàn hôm qua.
  - Tier 2 (8h30 sáng, 15 phút tại bảng xưởng): Quản đốc cùng QC, Bảo trì, Kế hoạch rà soát các ô màu Đỏ từ Tier 1 đưa lên và phân công xử lý trong ngày.
  - Tier 3 (9h00 sáng, 15 phút tại phòng điều hành): Giám đốc nhà máy xử lý các vấn đề vượt thẩm quyền cấp xưởng (thiếu vật tư lớn, hỏng máy nặng, khiếu nại khách).

### Bước 4: Chuẩn hóa quy trình đi hiện trường Gemba Walk cho cấp quản lý
  - Lập lịch đi Gemba Walk cố định hằng ngày/tuần (ví dụ 30 phút mỗi sáng) theo lộ trình xuyên suốt từ Kho NVL -> Chuyền sản xuất -> Kho thành phẩm.
  - Thực hành 3 nguyên tắc Gemba: Quan sát thực tế (xem bảng KPI, tình trạng 5S, thao tác công nhân), Hỏi câu hỏi mở (không đổ lỗi, hỏi 'vì sao' và 'cần hỗ trợ gì'), và Ghi nhận hành động cần tháo gỡ.

### Bước 5: Theo dõi đóng vấn đề (Escalation & Action Closure) và cải tiến
  - Mọi ô màu Đỏ trên bảng KPI bắt buộc phải có dòng Action tương ứng (Ai làm - Xong ngày nào); vấn đề lặp lại 3 ngày liên tiếp phải chuyển sang quy trình CAPA.
  - Định kỳ hằng tháng rà soát lại bộ KPI để bỏ bớt chỉ số không còn phù hợp và điều chỉnh mục tiêu sát thực tế.

## 5. Công thức & Quy tắc kiểm soát
- Quy tắc 5 giây trên Bảng KPI: Người quản lý đứng cách bảng 2 mét nhìn vào trong 5 giây phải biết ngay hôm nay chuyền đang Thắng (Xanh) hay Thua (Đỏ).
- Mỗi ô Đỏ = Một hành động (No Red without Action): Không bao giờ tô màu đỏ lên bảng rồi để đó mà không ghi người chịu trách nhiệm xử lý.
- Họp đứng (Stand-up Meeting): Tất cả các cuộc họp Tier 1-2-3 phải đứng quanh bảng KPI, không ngồi phòng lạnh, không mở laptop lan man và kết thúc đúng 15 phút.

## 6. Lỗi thường gặp & Checklist nghiệm thu
### Lỗi thực tế cần tránh
- [!] Tô màu Xanh giả tạo lên bảng KPI vì sợ bị cấp trên phê bình, khiến văn hóa che giấu lỗi hình thành và mất hoàn toàn ý nghĩa của Quản lý hằng ngày.
- [!] Đi Gemba Walk biến thành cuộc 'đi tuần bắt lỗi, la mắng' khiến công nhân giấu giếm vấn đề mỗi khi thấy sếp đi xuống xưởng.
- [!] Nhồi nhét 20-30 chỉ số lên một bảng KPI làm công nhân và tổ trưởng mất quá nhiều thời gian cập nhật số liệu.

### Checklist đầu ra bắt buộc
- [ ] Bộ từ điển KPI nhà máy theo khung SQDCPE (công thức tính, nguồn dữ liệu, tần suất, ngưỡng Xanh/Đỏ).
- [ ] Mẫu thiết kế Bảng Quản lý hằng ngày trực quan (SQDCPE Board & Action Tracker) cho Tier 1, Tier 2, Tier 3.
- [ ] Lịch và Quy trình họp đứng hằng ngày theo tầng (Tiered Meeting Agenda).
- [ ] Checklist và lịch trình đi hiện trường Gemba Walk cho Ban giám đốc và Quản lý cấp trung.
