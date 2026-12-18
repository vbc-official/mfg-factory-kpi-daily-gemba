#!/usr/bin/env bash
set -euo pipefail

SKILL_ID="300"
SKILL_SLUG="mfg-factory-kpi-daily-gemba"
REPO_URL="https://github.com/vbc-official/mfg-factory-kpi-daily-gemba.git"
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
  printf '  - %s: %s\n' "Mục tiêu chiến lược năm của nhà máy" "Các chỉ tiêu KPI cam kết của Ban giám đốc về doanh thu/sản lượng, tỷ lệ lỗi, giao hàng đúng hạn, chi phí và an toàn."
  printf '  - %s: %s\n' "Cơ cấu tổ chức phân xưởng" "Số lượng tổ/chuyền (Tier 1), số phân xưởng (Tier 2) và các phòng ban hỗ trợ (QC, Bảo trì, Kế hoạch, Kho, HSE)."
  printf '  - %s: %s\n' "Nguồn dữ liệu phát sinh hằng ngày" "Nhật ký sản xuất, báo cáo QC, phiếu bảo trì, bảng chấm công và sổ theo dõi sự cố an toàn."
  printf '  - %s: %s\n' "Lịch trình họp giao ban và lộ trình xưởng" "Khung giờ chuyển ca, lịch họp điều hành hiện tại và sơ đồ mặt bằng di chuyển cho Gemba Walk."
}

show_checklist() {
  printf 'Verification checklist for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. [ ] Bộ từ điển KPI nhà máy theo khung SQDCPE (công thức tính, nguồn dữ liệu, tần suất, ngưỡng Xanh/Đỏ)."
  printf '%s\n' "2. [ ] Mẫu thiết kế Bảng Quản lý hằng ngày trực quan (SQDCPE Board & Action Tracker) cho Tier 1, Tier 2, Tier 3."
  printf '%s\n' "3. [ ] Lịch và Quy trình họp đứng hằng ngày theo tầng (Tiered Meeting Agenda)."
  printf '%s\n' "4. [ ] Checklist và lịch trình đi hiện trường Gemba Walk cho Ban giám đốc và Quản lý cấp trung."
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
