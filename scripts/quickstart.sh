#!/usr/bin/env bash
set -euo pipefail

SKILL_ID="130"
SKILL_SLUG="ads-tiktok-shop-gmv-max"
REPO_URL="https://github.com/vbc-official/ads-tiktok-shop-gmv-max.git"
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
  printf '  - %s: %s\n' "Danh mục sản phẩm & Giá vốn (COGS)" "Top SKU chủ lực, giá bán niêm yết, giá sau voucher, chi phí sàn + affiliate + vận hành để tính ROI hòa vốn."
  printf '  - %s: %s\n' "Lịch sử GMV & Số lượng Creative" "Tổng GMV 7-30 ngày gần nhất của từng SKU, số lượng video gắn giỏ hàng (từ shop và KOC) hiện có."
  printf '  - %s: %s\n' "Lịch Livestream (nếu chạy LIVE GMV Max)" "Khung giờ live cố định, thời lượng mỗi phiên live và doanh thu trung bình/giờ."
  printf '  - %s: %s\n' "Ngân sách & Mục tiêu ROI" "Ngân sách ngày dự kiến và ngưỡng ROI (Gross Merchandise Value / Ad Spend) mục tiêu."
}

show_checklist() {
  printf 'Verification checklist for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. [ ] Bảng tính ROI hòa vốn và ROI Target đề xuất cho từng nhóm SKU / Phiên Live."
  printf '%s\n' "2. [ ] Kế hoạch cấu trúc chiến dịch Product GMV Max & LIVE GMV Max."
  printf '%s\n' "3. [ ] Danh sách kiểm tra kho Creative (tối thiểu 10 video/SKU, mã Spark Ads KOC đã duyệt)."
  printf '%s\n' "4. [ ] Lịch theo dõi và điều chỉnh ROI Target / Ngân sách theo chu kỳ 3-5 ngày."
}

MODE="${1:---info}"
case "${MODE}" in
  --help|-h) show_help ;;
  --info) show_info ;;
  --inputs) show_inputs ;;
  --checklist) show_checklist ;;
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
