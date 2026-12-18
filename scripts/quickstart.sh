#!/usr/bin/env bash
set -euo pipefail

SKILL_ID="259"
SKILL_SLUG="xnk-specialized-inspection-conformity"
REPO_URL="https://github.com/vbc-official/xnk-specialized-inspection-conformity.git"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

show_help() {
  cat <<EOF
Usage: bash scripts/quickstart.sh [--info | --inputs | --checklist | --template FILE | --validate FILE | --install DIR]
Skill: [${SKILL_ID}] ${SKILL_SLUG}
EOF
}

show_info() {
  printf 'Skill ID: %s\n' "${SKILL_ID}"
  printf 'Slug:     %s\n' "${SKILL_SLUG}"
  printf 'Repo:     %s\n' "${REPO_URL}"
}

show_inputs() {
  printf 'Required inputs for %s:\n' "${SKILL_SLUG}"
  printf '  - %s: %s\n' "Mã HS 8 số & Mô tả chi tiết" "Mã HS chính xác để tra cứu danh mục hàng hóa nhóm 2 của các Bộ."
  printf '  - %s: %s\n' "Công dụng & đối tượng sử dụng" "Dùng cho công nghiệp hay tiêu dùng trực tiếp, tiếp xúc thực phẩm hay không."
  printf '  - %s: %s\n' "Tài liệu kỹ thuật & Chứng nhận sẵn có" "Catalogue, Test Report từ nhà sản xuất (nếu có ISO/IEC 17025), CFS (Giấy chứng nhận lưu hành tự do)."
  printf '  - %s: %s\n' "Cửa khẩu nhập/xuất dự kiến" "Để xác định cơ quan kiểm tra tại địa phương (Chi cục Tiêu chuẩn Đo lường Chất lượng, Chi cục Kiểm dịch...)."
}

show_checklist() {
  printf 'Verification checklist for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. [ ] Bảng tra cứu nghĩa vụ kiểm tra chuyên ngành áp dụng cho mã HS của lô hàng."
  printf '%s\n' "2. [ ] Lộ trình thời gian (Timeline) thực hiện từng thủ tục trước khi tàu chạy - khi tàu cập - sau khi lấy mẫu."
  printf '%s\n' "3. [ ] Danh mục tài liệu cần yêu cầu nhà cung cấp nước ngoài chuẩn bị (CFS, COA, Test Report, Hun trùng ISPM 15)."
  printf '%s\n' "4. [ ] Checklist hồ sơ xin Mang hàng về bảo quản và hồ sơ Công bố hợp quy."
}

MODE="${1:---info}"
case "${MODE}" in
  --help|-h) show_help ;;
  --info) show_info ;;
  --inputs) show_inputs ;;
  --checklist) show_checklist ;;
  --playbook)
    printf 'Workflow Playbook for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. Sàng lọc danh mục hàng hóa quản lý chuyên ngành theo mã HS"
  printf '   - %s\n' "Kiểm tra mã HS có thuộc danh mục: Kiểm tra chất lượng nhà nước, Chứng nhận/Công bố hợp quy (CR), Dán nhãn năng lượng, Kiểm tra An toàn thực phẩm, Kiểm dịch thực vật/động vật, hoặc Giấy phép nhập khẩu (hóa chất tiền chất, mật mã dân sự...)."
  printf '   - %s\n' "Xác định Bộ quản lý chuyên ngành phụ trách (KH&CN, Công Thương, NN&PTNT, Y tế, TT&TT) và mức độ rủi ro của lô hàng."
  printf '%s\n' "2. Xác định hình thức kiểm tra và chuẩn bị trước khi tàu cập cảng"
  printf '   - %s\n' "Nếu là thực phẩm/tiếp xúc thực phẩm: Thực hiện Tự công bố sản phẩm trước khi hàng về hoặc đăng ký kiểm tra ATTP theo phương thức giảm/thông thường/chặt."
  printf '   - %s\n' "Nếu là kiểm dịch động/thực vật: Xin Giấy phép kiểm dịch (nếu thuộc diện phải xin phép trước) trước khi xếp hàng lên tàu tại nước xuất."
  printf '%s\n' "3. Đăng ký kiểm tra trên Cổng thông tin Một cửa Quốc gia (NSW)"
  printf '   - %s\n' "Tạo hồ sơ đăng ký kiểm tra chuyên ngành trực tuyến trên vnsw.gov.vn trước khi mở tờ khai hải quan."
  printf '   - %s\n' "Lấy số tiếp nhận hồ sơ để khai vào tiêu chí Giấy phép/Chứng từ trên tờ khai VNACCS."
  printf '%s\n' "4. Lấy mẫu thử nghiệm và xin đưa hàng về bảo quản (nếu cần)"
  printf '   - %s\n' "Nếu thời gian thử nghiệm kéo dài, làm đơn xin Đưa hàng về bảo quản tại kho doanh nghiệp (cam kết không tiêu thụ trước khi có kết quả đạt)."
  printf '   - %s\n' "Phối hợp trung tâm thử nghiệm được chỉ định (Vinacontrol, Quatest, SGS...) lấy mẫu tại cảng hoặc tại kho."
  printf '%s\n' "5. Hoàn tất Công bố hợp quy và Thông quan chính thức"
  printf '   - %s\n' "Nộp Chứng thư kết quả đạt chuẩn / Thông báo kết quả kiểm tra lên hệ thống NSW/Hải quan để chuyển trạng thái thông quan hoàn toàn."
  printf '   - %s\n' "Thực hiện gắn dấu hợp quy (CR) hoặc nhãn phụ tiếng Việt trước khi đưa hàng ra thị trường."
    printf '\nRules & Guardrails:\n'
  printf '  * %s\n' "Nguyên tắc 'Tiền kiểm trước - Thông quan sau': Nhiều mặt hàng (kiểm dịch, ATTP chặt, giấy phép) bắt buộc phải có kết quả đạt mới được thông quan."
  printf '  * %s\n' "Hàng hóa nhập khẩu để tiêu thụ trong nước bắt buộc phải có Nhãn phụ tiếng Việt đầy đủ nội dung theo Nghị định 43/2017/NĐ-CP và Nghị định 111/2021/NĐ-CP."
  printf '  * %s\n' "Thời hạn nộp bổ sung kết quả kiểm tra chuyên ngành khi xin mang hàng về bảo quản thường không quá 30 ngày (trừ trường hợp thử nghiệm dài hơn được cơ quan kiểm tra xác nhận)."
    ;;
  --template)
    OUT_FILE="${2:-input-template.json}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --template "${OUT_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --template "${OUT_FILE}"; fi
    ;;
  --validate)
    IN_FILE="${2:?Missing input JSON file path}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --validate "${IN_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --validate "${IN_FILE}"; fi
    ;;
  --install)
    TARGET_DIR="${2:-.agents/skills/${SKILL_SLUG}}"
    git clone "${REPO_URL}" "${TARGET_DIR}"
    ;;
  *)
    show_help
    exit 1
    ;;
esac
