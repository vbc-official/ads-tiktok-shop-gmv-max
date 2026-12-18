---
name: ads-tiktok-shop-gmv-max
description: >-
  Kích hoạt khi: Nhà bán hàng TikTok Shop muốn chuyển đổi từ Video Shopping Ads (VSA) / Live Shopping Ads (LSA) thủ công sang tự động hóa bằng GMV Max. Hướng dẫn thiết lập, phân bổ ngân sách, đặt mục tiêu ROI và quản trị kho video (Creative Pool) cho chiến dịch TikTok Shop GMV Max (Product GMV Max & LIVE GMV Max) nhằm tối đa hóa tổng GMV toàn gian hàng. Đầu ra: Bảng tính ROI hòa vốn và ROI Target đề xuất cho từng nhóm SKU / Phiên Live.
---

# Vận hành TikTok Shop Ads và chiến dịch GMV Max

> **Nhóm chuyên môn:** Quảng cáo Trả phí Đa kênh (Paid Ads & Growth) | **Repository:** `vbc-official/ads-tiktok-shop-gmv-max`

## 1. Khi nào kích hoạt
- Nhà bán hàng TikTok Shop muốn chuyển đổi từ Video Shopping Ads (VSA) / Live Shopping Ads (LSA) thủ công sang tự động hóa bằng GMV Max.
- Gian hàng gặp tình trạng quảng cáo có ROAS cao nhưng tổng doanh thu tự nhiên + affiliate bị chững hoặc tụt giảm.
- Cần kiểm soát ngưỡng ROI Target và xử lý tình trạng chiến dịch GMV Max không cắn tiền hoặc tụt ROI sau khi scale.

## 2. Căn cứ pháp lý & Chuẩn nghiệp vụ
- Tài liệu vận hành TikTok Shop Ads & GMV Max (tối ưu hóa dựa trên tổng GMV toàn kênh: Ads + Organic + Affiliate cho sản phẩm/Live được chọn).
- Nguyên tắc phân bổ Creative Pool của TikTok GMV Max: kết hợp Video tự sản xuất, Video KOC/Affiliate (Spark Ads) và Carousel.
- Chính sách bán hàng TikTok Shop Seller Center (điểm phạt gian hàng, tỷ lệ hủy đơn, tỷ lệ giao hàng chậm ảnh hưởng trực tiếp tới phân phối Ads).

## 3. Dữ liệu đầu vào cần thu thập
| Thông tin cần có | Mô tả & Yêu cầu cụ thể |
| :--- | :--- |
| **Danh mục sản phẩm & Giá vốn (COGS)** | Top SKU chủ lực, giá bán niêm yết, giá sau voucher, chi phí sàn + affiliate + vận hành để tính ROI hòa vốn. |
| **Lịch sử GMV & Số lượng Creative** | Tổng GMV 7-30 ngày gần nhất của từng SKU, số lượng video gắn giỏ hàng (từ shop và KOC) hiện có. |
| **Lịch Livestream (nếu chạy LIVE GMV Max)** | Khung giờ live cố định, thời lượng mỗi phiên live và doanh thu trung bình/giờ. |
| **Ngân sách & Mục tiêu ROI** | Ngân sách ngày dự kiến và ngưỡng ROI (Gross Merchandise Value / Ad Spend) mục tiêu. |

## 4. Quy trình thực hiện từng bước
### Bước 1: Tính toán ROI hòa vốn và ROI mục tiêu cho từng SKU
  - Tính Biên lợi nhuận gộp trước quảng cáo = (Giá bán thực thu - Giá vốn - Phí sàn - Phí ship/hoàn - Hoa hồng Affiliate) / Giá bán thực thu.
  - Đặt ROI Target trong GMV Max hợp lý (thường bằng 70%-85% mức ROI thực tế của tuần trước khi khởi tạo để hệ thống có không gian học và cắn tiền).

### Bước 2: Chuẩn bị kho Video đầu vào (Creative Pool) trước khi bật GMV Max
  - Đảm bảo mỗi sản phẩm chạy Product GMV Max có tối thiểu 10-20 video gắn giỏ hàng chất lượng (kết hợp video shop tự quay và xin mã Spark Ads từ KOC/Affiliate có tỷ lệ chuyển đổi tốt).
  - Tắt các chiến dịch VSA/PSA thủ công đang chạy cùng SKU trước khi kích hoạt GMV Max để tránh xung đột phân phối.

### Bước 3: Thiết lập chiến dịch Product GMV Max và LIVE GMV Max
  - Với Product GMV Max: gom các SKU có cùng biên lợi nhuận/ROI mục tiêu vào 1 chiến dịch (hoặc tách riêng SKU Hero để cấp ngân sách riêng).
  - Với LIVE GMV Max: bật trước phiên live hoặc chạy xuyên suốt các phiên live cố định, chọn chế độ tối ưu Gross Revenue kèm ROI Target.

### Bước 4: Quản trị biến động ROI và mở rộng ngân sách (Scaling)
  - Giữ nguyên cấu hình trong 3-5 ngày đầu (Learning Phase), không hạ/tăng ROI Target liên tục quá 10%/lần.
  - Khi chiến dịch ổn định và muốn tăng doanh thu: nới nhẹ ROI Target xuống 5%-10% (ví dụ từ 5.0 xuống 4.5) hoặc tăng ngân sách ngày thêm 20%-30%.

### Bước 5: Bơm Creative mới liên tục và loại bỏ video kém hiệu quả
  - Theo dõi bảng Creative Performance trong GMV Max mỗi tuần, bổ sung 5-10 video mới từ KOC hoặc đội in-house cho các SKU chủ lực.
  - Kiểm tra sức khỏe gian hàng (Shop Health Rating) và tồn kho SKU Hero để tránh đứt gãy phân phối giữa chừng.

## 5. Công thức & Quy tắc kiểm soát
- ROI hòa vốn = 1 / Biên lợi nhuận gộp trước quảng cáo. (Ví dụ: biên lãi trước ads là 25% -> ROI hòa vốn = 4.0).
- Công thức ROI trong GMV Max = Tổng GMV của sản phẩm/Live được chọn (gồm Ads + Organic + Affiliate) / Chi phí quảng cáo GMV Max.
- Ngưỡng tối thiểu Creative Pool: >= 10 video active/SKU để thuật toán GMV Max không bị cạn tệp hiển thị sau 5-7 ngày.

## 6. Lỗi thường gặp & Checklist nghiệm thu
### Lỗi thực tế cần tránh
- [!] Đặt ROI Target quá cao ngay từ đầu (cao hơn cả ROI trung bình lịch sử) khiến chiến dịch GMV Max không cắn nổi 10% ngân sách.
- [!] Chạy song song VSA thủ công và Product GMV Max cho cùng 1 sản phẩm, gây cạnh tranh nội bộ và sai lệch phân bổ.
- [!] Phó mặc hoàn toàn cho GMV Max mà không sản xuất thêm video mới hoặc booking KOC gắn giỏ hàng hàng tuần.

### Checklist đầu ra bắt buộc
- [ ] Bảng tính ROI hòa vốn và ROI Target đề xuất cho từng nhóm SKU / Phiên Live.
- [ ] Kế hoạch cấu trúc chiến dịch Product GMV Max & LIVE GMV Max.
- [ ] Danh sách kiểm tra kho Creative (tối thiểu 10 video/SKU, mã Spark Ads KOC đã duyệt).
- [ ] Lịch theo dõi và điều chỉnh ROI Target / Ngân sách theo chu kỳ 3-5 ngày.
