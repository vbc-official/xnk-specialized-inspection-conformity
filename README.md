# Thực hiện kiểm tra chuyên ngành, công bố hợp quy và kiểm dịch XNK

> **Nhóm chuyên môn:** Xuất Nhập Khẩu, Hải quan & Logistics | **Kho độc lập:** `vbc-official/xnk-specialized-inspection-conformity` | **Giấy phép:** MIT

Xác định danh mục hàng hóa thuộc diện kiểm tra chuyên ngành (kiểm tra chất lượng, hợp quy CR, an toàn thực phẩm, kiểm dịch động/thực vật, hiệu suất năng lượng, giấy phép bộ ngành) và lộ trình thực hiện trên Cổng thông tin một cửa quốc gia.

---

## 1. Chức năng cốt lõi của Skill

Skill này giúp AI Agent và người dùng thực hiện trọn vẹn nghiệp vụ **Thực hiện kiểm tra chuyên ngành, công bố hợp quy và kiểm dịch XNK** theo quy trình chuẩn hóa:
1. **Kiểm tra & thu thập đủ đầu vào bắt buộc:** Tự động rà soát 4 trường dữ liệu đầu vào trước khi xử lý.
2. **Thực thi theo quy trình 5 bước chuẩn:** Dẫn dắt từng bước từ phân tích điều kiện, áp dụng căn cứ pháp lý đến hoàn thiện hồ sơ/kết quả đầu ra.
3. **Kiểm soát rủi ro & nghiệm thu:** Áp dụng các quy tắc kiểm soát bắt buộc, cảnh báo lỗi thường gặp và xuất checklist nghiệm thu 4 điểm.

## 2. Khi nào kích hoạt & Câu lệnh gọi mẫu

- Khi nhập khẩu hàng hóa lần đầu cần biết mặt hàng có vướng kiểm tra chuyên ngành hay không để tránh bị kẹt hàng tại cảng.
- Khi cần làm thủ tục xin Đưa hàng về bảo quản (Mang hàng về kho) trong thời gian chờ kết quả thử nghiệm/hợp quy.
- Khi xuất khẩu nông sản, thủy sản, thực phẩm cần Giấy chứng nhận kiểm dịch (Phytosanitary/Health Certificate).

**Ví dụ câu lệnh gọi AI Agent (Prompt mẫu):**
- *"Áp dụng skill `xnk-specialized-inspection-conformity` để thực hiện: Thực hiện kiểm tra chuyên ngành, công bố hợp quy và kiểm dịch XNK."*
- *"Kiểm tra dữ liệu đầu vào và lập checklist nghiệm thu cho nghiệp vụ Thực hiện kiểm tra chuyên ngành, công bố hợp quy và kiểm dịch XNK."*
- *"Hướng dẫn chi tiết từng bước và cảnh báo lỗi thường gặp khi làm Thực hiện kiểm tra chuyên ngành, công bố hợp quy và kiểm dịch XNK."*

## 3. Căn cứ pháp lý & Chuẩn nghiệp vụ

- Nghị định 74/2018/NĐ-CP và Nghị định 154/2018/NĐ-CP về quản lý chất lượng sản phẩm hàng hóa.
- Nghị định 15/2018/NĐ-CP về An toàn thực phẩm (Tự công bố sản phẩm, kiểm tra nhà nước về ATTP).
- Các Thông tư chuyên ngành của Bộ KH&CN, Bộ Công Thương (hiệu suất năng lượng), Bộ NN&PTNT (kiểm dịch), Bộ TT&TT (hợp quy ICT), Bộ Y tế.

## Quy chuẩn Kỹ thuật Trình bày Văn bản & Hợp đồng Chuẩn Nhà nước (Nghị định 30/2020/NĐ-CP)

Khi soạn thảo hoặc xuất bản in văn bản hành chính, hợp đồng, hồ sơ thủ tục hành chính, bắt buộc tuân thủ **Phụ lục I Nghị định 30/2020/NĐ-CP**:

| Thành phần kỹ thuật | Quy chuẩn bắt buộc |
| :--- | :--- |
| **Khổ giấy** | Khổ **A4 (210 mm x 297 mm)**, mặc định trình bày theo chiều dài (portrait); chỉ xoay ngang (landscape) khi có bảng, biểu rộng không làm phụ lục riêng. |
| **Định lề trang** | Lề trên: **20-25 mm** - Lề dưới: **20-25 mm** - Lề trái: **30-35 mm** - Lề phải: **15-20 mm**. |
| **Phông chữ & Bảng mã** | Phông **Times New Roman**, bảng mã **Unicode (TCVN 6909:2001)**, chữ **màu đen**. |
| **Cỡ chữ nội dung chính** | Cỡ **13 hoặc 14** (kiểu chữ đứng); lùi đầu dòng đoạn 1 cm hoặc 1,27 cm; khoảng cách đoạn tối thiểu 6 pt; giãn dòng đơn đến 1,5 lines. |
| **Đánh số trang** | Đánh bằng **chữ số Ả Rập** (cỡ 13-14, kiểu chữ đứng), **canh giữa lề trên** và **ẩn số trang 1**. |
| **Thể thức đầu trang** | Quốc hiệu (12-13 pt in hoa đậm) & Tiêu ngữ (13-14 pt đậm, gạch chân liền); Tên cơ quan (12-13 pt in hoa đậm, gạch dưới dài 1/3-1/2); Số/ký hiệu (13 pt đứng); Địa danh, ngày tháng năm (13-14 pt nghiêng, ngày < 10 và tháng 1, 2 thêm số 0). |

Mẫu HTML/CSS in A4 chuẩn đã được đính kèm sẵn tại `templates/mau-van-ban-a4-nd30.html`.


## 4. Dữ liệu đầu vào cần chuẩn bị

| Trường dữ liệu | Mô tả & Yêu cầu cụ thể |
| :--- | :--- |
| **Mã HS 8 số & Mô tả chi tiết** | Mã HS chính xác để tra cứu danh mục hàng hóa nhóm 2 của các Bộ. |
| **Công dụng & đối tượng sử dụng** | Dùng cho công nghiệp hay tiêu dùng trực tiếp, tiếp xúc thực phẩm hay không. |
| **Tài liệu kỹ thuật & Chứng nhận sẵn có** | Catalogue, Test Report từ nhà sản xuất (nếu có ISO/IEC 17025), CFS (Giấy chứng nhận lưu hành tự do). |
| **Cửa khẩu nhập/xuất dự kiến** | Để xác định cơ quan kiểm tra tại địa phương (Chi cục Tiêu chuẩn Đo lường Chất lượng, Chi cục Kiểm dịch...). |

**Mẫu JSON đầu vào (`input.json`):**
```json
{
  "Mã HS 8 số & Mô tả chi tiết": "<Mã HS chính xác để tra cứu danh mục hàng hóa nhó>",
  "Công dụng & đối tượng sử dụng": "<Dùng cho công nghiệp hay tiêu dùng trực tiếp, ti>",
  "Tài liệu kỹ thuật & Chứng nhận sẵn có": "<Catalogue, Test Report từ nhà sản xuất (nếu có I>",
  "Cửa khẩu nhập/xuất dự kiến": "<Để xác định cơ quan kiểm tra tại địa phương (Chi>"
}
```

## 5. Quy trình thực hiện chi tiết từng bước

### Bước 1: Sàng lọc danh mục hàng hóa quản lý chuyên ngành theo mã HS
  - Kiểm tra mã HS có thuộc danh mục: Kiểm tra chất lượng nhà nước, Chứng nhận/Công bố hợp quy (CR), Dán nhãn năng lượng, Kiểm tra An toàn thực phẩm, Kiểm dịch thực vật/động vật, hoặc Giấy phép nhập khẩu (hóa chất tiền chất, mật mã dân sự...).
  - Xác định Bộ quản lý chuyên ngành phụ trách (KH&CN, Công Thương, NN&PTNT, Y tế, TT&TT) và mức độ rủi ro của lô hàng.

### Bước 2: Xác định hình thức kiểm tra và chuẩn bị trước khi tàu cập cảng
  - Nếu là thực phẩm/tiếp xúc thực phẩm: Thực hiện Tự công bố sản phẩm trước khi hàng về hoặc đăng ký kiểm tra ATTP theo phương thức giảm/thông thường/chặt.
  - Nếu là kiểm dịch động/thực vật: Xin Giấy phép kiểm dịch (nếu thuộc diện phải xin phép trước) trước khi xếp hàng lên tàu tại nước xuất.

### Bước 3: Đăng ký kiểm tra trên Cổng thông tin Một cửa Quốc gia (NSW)
  - Tạo hồ sơ đăng ký kiểm tra chuyên ngành trực tuyến trên vnsw.gov.vn trước khi mở tờ khai hải quan.
  - Lấy số tiếp nhận hồ sơ để khai vào tiêu chí Giấy phép/Chứng từ trên tờ khai VNACCS.

### Bước 4: Lấy mẫu thử nghiệm và xin đưa hàng về bảo quản (nếu cần)
  - Nếu thời gian thử nghiệm kéo dài, làm đơn xin Đưa hàng về bảo quản tại kho doanh nghiệp (cam kết không tiêu thụ trước khi có kết quả đạt).
  - Phối hợp trung tâm thử nghiệm được chỉ định (Vinacontrol, Quatest, SGS...) lấy mẫu tại cảng hoặc tại kho.

### Bước 5: Hoàn tất Công bố hợp quy và Thông quan chính thức
  - Nộp Chứng thư kết quả đạt chuẩn / Thông báo kết quả kiểm tra lên hệ thống NSW/Hải quan để chuyển trạng thái thông quan hoàn toàn.
  - Thực hiện gắn dấu hợp quy (CR) hoặc nhãn phụ tiếng Việt trước khi đưa hàng ra thị trường.

## 6. Công thức, Định mức & Quy tắc kiểm soát

- Nguyên tắc 'Tiền kiểm trước - Thông quan sau': Nhiều mặt hàng (kiểm dịch, ATTP chặt, giấy phép) bắt buộc phải có kết quả đạt mới được thông quan.
- Hàng hóa nhập khẩu để tiêu thụ trong nước bắt buộc phải có Nhãn phụ tiếng Việt đầy đủ nội dung theo Nghị định 43/2017/NĐ-CP và Nghị định 111/2021/NĐ-CP.
- Thời hạn nộp bổ sung kết quả kiểm tra chuyên ngành khi xin mang hàng về bảo quản thường không quá 30 ngày (trừ trường hợp thử nghiệm dài hơn được cơ quan kiểm tra xác nhận).

## 7. Lỗi thường gặp & Checklist nghiệm thu

### Lỗi thực tế cần tránh
- [!] Cho hàng lên tàu rồi mới phát hiện mặt hàng phải xin Giấy phép nhập khẩu trước (ví dụ: thiết bị phát sóng vô tuyến, hóa chất bảng, sản phẩm mật mã dân sự), dẫn đến lưu container cảng hàng tháng trời.
- [!] Tự ý bán hàng ra thị trường khi hàng mới đang ở trạng thái 'Mang về bảo quản' chờ kết quả hợp quy, dẫn đến bị phạt nặng và thu hồi hàng.
- [!] Pallet gỗ đóng hàng không có dấu hun trùng đạt chuẩn ISPM 15 nên bị cơ quan kiểm dịch thực vật từ chối cho nhập hoặc bắt tái xuất.

### Checklist đầu ra bắt buộc
- [ ] Bảng tra cứu nghĩa vụ kiểm tra chuyên ngành áp dụng cho mã HS của lô hàng.
- [ ] Lộ trình thời gian (Timeline) thực hiện từng thủ tục trước khi tàu chạy - khi tàu cập - sau khi lấy mẫu.
- [ ] Danh mục tài liệu cần yêu cầu nhà cung cấp nước ngoài chuẩn bị (CFS, COA, Test Report, Hun trùng ISPM 15).
- [ ] Checklist hồ sơ xin Mang hàng về bảo quản và hồ sơ Công bố hợp quy.

## 8. Hướng dẫn Cài đặt & Cấu trúc Kho

### Cài đặt trực tiếp vào dự án / công cụ AI
```bash
git clone https://github.com/vbc-official/xnk-specialized-inspection-conformity.git
```

- **Antigravity Plugin:** chép thư mục này vào `%USERPROFILE%\.gemini\config\plugins\xnk-specialized-inspection-conformity` (Windows) hoặc `~/.gemini/config/plugins/xnk-specialized-inspection-conformity` (macOS/Linux).
- **Standalone Skill (Antigravity / Claude Code / Codex / Cursor / Gemini CLI):** chép `skills/xnk-specialized-inspection-conformity/` vào `.agents/skills/xnk-specialized-inspection-conformity` hoặc `.claude/skills/xnk-specialized-inspection-conformity`.

### Cấu trúc tệp trong Repository
```text
xnk-specialized-inspection-conformity/
├── SKILL.md                              # Hướng dẫn chuẩn cho AI Agent (YAML + 6 mục)
├── skills/xnk-specialized-inspection-conformity/SKILL.md         # Bản tương thích Plugin/Agents
├── plugin.json                           # Metadata Antigravity Plugin
├── README.md                             # Tài liệu hướng dẫn đầy đủ
├── templates/mau-van-ban-a4-nd30.html  # Mẫu in A4 chuẩn NĐ 30/2020/NĐ-CP
└── assets/icon.svg
```

## Giấy phép

MIT License - Copyright (c) 2026 Vietnam Enterprise Community Development Co., Ltd. (VBC).
