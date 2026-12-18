#!/usr/bin/env python3
"""Python runner and input validator for mfg-factory-kpi-daily-gemba."""

import argparse
import json
import sys
from pathlib import Path
from typing import Any, Dict, List

SKILL_SPEC: Dict[str, Any] = json.loads(r"""{
  "id": "300",
  "slug": "mfg-factory-kpi-daily-gemba",
  "title": "Thiết lập bảng KPI nhà máy hằng ngày và quy trình đi hiện trường Gemba",
  "description": "Xây dựng hệ thống Quản lý hằng ngày theo tầng (Tiered Daily Management) với bộ chỉ số SQDCPE (Safety, Quality, Delivery, Cost, People, Environment), thiết kế bảng KPI trực quan tại xưởng và quy trình đi hiện trường Gemba Walk hiệu quả.",
  "category": "Sản xuất, Chất lượng, ISO & An toàn",
  "language": "vi",
  "nd30Compliant": false,
  "inputsRequired": [
    {
      "field": "Mục tiêu chiến lược năm của nhà máy",
      "detail": "Các chỉ tiêu KPI cam kết của Ban giám đốc về doanh thu/sản lượng, tỷ lệ lỗi, giao hàng đúng hạn, chi phí và an toàn."
    },
    {
      "field": "Cơ cấu tổ chức phân xưởng",
      "detail": "Số lượng tổ/chuyền (Tier 1), số phân xưởng (Tier 2) và các phòng ban hỗ trợ (QC, Bảo trì, Kế hoạch, Kho, HSE)."
    },
    {
      "field": "Nguồn dữ liệu phát sinh hằng ngày",
      "detail": "Nhật ký sản xuất, báo cáo QC, phiếu bảo trì, bảng chấm công và sổ theo dõi sự cố an toàn."
    },
    {
      "field": "Lịch trình họp giao ban và lộ trình xưởng",
      "detail": "Khung giờ chuyển ca, lịch họp điều hành hiện tại và sơ đồ mặt bằng di chuyển cho Gemba Walk."
    }
  ],
  "workflowSteps": [
    {
      "stepTitle": "Lựa chọn bộ chỉ số KPI cốt lõi theo khung SQDCPE cho từng cấp",
      "actions": [
        "Chọn 1-2 chỉ số thiết thực nhất cho mỗi chữ cái SQDCPE ở cấp chuyền (Tier 1) và cấp nhà máy (Tier 3), ví dụ: S (Số ngày không tai nạn / Sự cố suýt xảy ra), Q (Tỷ lệ lỗi FTY% / Khiếu nại), D (Sản lượng đạt kế hoạch % / OTD%), C (Tỷ lệ phế phẩm % / OEE%), P (Tỷ lệ đi làm / Điểm 5S), E (Rò rỉ hóa chất / Điện năng).",
        "Thiết lập ngưỡng Đạt (Xanh) và Không đạt (Đỏ) rõ ràng cho từng chỉ số."
      ]
    },
    {
      "stepTitle": "Thiết kế Bảng KPI Trực quan (SQDCPE Board) tại hiện trường",
      "actions": [
        "Đặt bảng trắng/bảng từ ngay tại khu vực trung tâm của từng chuyền (Tier 1) và phòng họp đứng của xưởng (Tier 2).",
        "Dùng biểu đồ chữ cái S-Q-D-C-P-E hoặc lịch 31 ngày tô màu Xanh/Đỏ để nhìn vào là biết ngay tình trạng trong vòng 5 giây; phía dưới bảng là khu vực ghi Vấn đề phát sinh & Hành động khắc phục (Action Tracker)."
      ]
    },
    {
      "stepTitle": "Thiết lập lịch họp đứng hằng ngày theo tầng (Tiered Stand-up Meetings)",
      "actions": [
        "Tier 1 (Đầu ca, 5-10 phút tại chuyền): Tổ trưởng điểm danh, kiểm tra mục tiêu ca mới, nhắc nhở điểm lỗi/an toàn hôm qua.",
        "Tier 2 (8h30 sáng, 15 phút tại bảng xưởng): Quản đốc cùng QC, Bảo trì, Kế hoạch rà soát các ô màu Đỏ từ Tier 1 đưa lên và phân công xử lý trong ngày.",
        "Tier 3 (9h00 sáng, 15 phút tại phòng điều hành): Giám đốc nhà máy xử lý các vấn đề vượt thẩm quyền cấp xưởng (thiếu vật tư lớn, hỏng máy nặng, khiếu nại khách)."
      ]
    },
    {
      "stepTitle": "Chuẩn hóa quy trình đi hiện trường Gemba Walk cho cấp quản lý",
      "actions": [
        "Lập lịch đi Gemba Walk cố định hằng ngày/tuần (ví dụ 30 phút mỗi sáng) theo lộ trình xuyên suốt từ Kho NVL -> Chuyền sản xuất -> Kho thành phẩm.",
        "Thực hành 3 nguyên tắc Gemba: Quan sát thực tế (xem bảng KPI, tình trạng 5S, thao tác công nhân), Hỏi câu hỏi mở (không đổ lỗi, hỏi 'vì sao' và 'cần hỗ trợ gì'), và Ghi nhận hành động cần tháo gỡ."
      ]
    },
    {
      "stepTitle": "Theo dõi đóng vấn đề (Escalation & Action Closure) và cải tiến",
      "actions": [
        "Mọi ô màu Đỏ trên bảng KPI bắt buộc phải có dòng Action tương ứng (Ai làm - Xong ngày nào); vấn đề lặp lại 3 ngày liên tiếp phải chuyển sang quy trình CAPA.",
        "Định kỳ hằng tháng rà soát lại bộ KPI để bỏ bớt chỉ số không còn phù hợp và điều chỉnh mục tiêu sát thực tế."
      ]
    }
  ],
  "rules": [
    "Quy tắc 5 giây trên Bảng KPI: Người quản lý đứng cách bảng 2 mét nhìn vào trong 5 giây phải biết ngay hôm nay chuyền đang Thắng (Xanh) hay Thua (Đỏ).",
    "Mỗi ô Đỏ = Một hành động (No Red without Action): Không bao giờ tô màu đỏ lên bảng rồi để đó mà không ghi người chịu trách nhiệm xử lý.",
    "Họp đứng (Stand-up Meeting): Tất cả các cuộc họp Tier 1-2-3 phải đứng quanh bảng KPI, không ngồi phòng lạnh, không mở laptop lan man và kết thúc đúng 15 phút."
  ],
  "pitfalls": [
    "Tô màu Xanh giả tạo lên bảng KPI vì sợ bị cấp trên phê bình, khiến văn hóa che giấu lỗi hình thành và mất hoàn toàn ý nghĩa của Quản lý hằng ngày.",
    "Đi Gemba Walk biến thành cuộc 'đi tuần bắt lỗi, la mắng' khiến công nhân giấu giếm vấn đề mỗi khi thấy sếp đi xuống xưởng.",
    "Nhồi nhét 20-30 chỉ số lên một bảng KPI làm công nhân và tổ trưởng mất quá nhiều thời gian cập nhật số liệu."
  ],
  "checklist": [
    "Bộ từ điển KPI nhà máy theo khung SQDCPE (công thức tính, nguồn dữ liệu, tần suất, ngưỡng Xanh/Đỏ).",
    "Mẫu thiết kế Bảng Quản lý hằng ngày trực quan (SQDCPE Board & Action Tracker) cho Tier 1, Tier 2, Tier 3.",
    "Lịch và Quy trình họp đứng hằng ngày theo tầng (Tiered Meeting Agenda).",
    "Checklist và lịch trình đi hiện trường Gemba Walk cho Ban giám đốc và Quản lý cấp trung."
  ]
}""")


def build_template() -> Dict[str, str]:
    """Create starter JSON keyed by every required field."""
    return {item["field"]: "" for item in SKILL_SPEC["inputsRequired"]}


def validate_payload(payload: Dict[str, Any]) -> Dict[str, Any]:
    """Validate input JSON against required fields."""
    missing: List[str] = []
    present: List[str] = []
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        val = payload.get(field)
        if val is None or (isinstance(val, str) and not val.strip()):
            missing.append(field)
        else:
            present.append(field)
    total = len(SKILL_SPEC["inputsRequired"])
    score = round((len(present) / total) * 100, 1) if total else 100.0
    return {
        "skill": SKILL_SPEC["slug"],
        "ready": len(missing) == 0,
        "readinessPercent": score,
        "presentFields": present,
        "missingFields": missing,
    }


def render_runbook(payload: Dict[str, Any]) -> str:
    """Render structured Markdown runbook from supplied inputs."""
    lines = [
        f"# Runbook: [{SKILL_SPEC['id']}] {SKILL_SPEC['title']}",
        f"- Category: {SKILL_SPEC['category']}",
        "",
        "## Provided Inputs",
    ]
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        lines.append(f"- **{field}**: {payload.get(field, '<missing>')}")
    lines.append("")
    lines.append("## Workflow Steps")
    for idx, step in enumerate(SKILL_SPEC["workflowSteps"], start=1):
        lines.append(f"{idx}. **{step['stepTitle']}**")
        for act in step["actions"]:
            lines.append(f"   - {act}")
    lines.append("")
    lines.append("## Checklist")
    for chk in SKILL_SPEC["checklist"]:
        lines.append(f"- [ ] {chk}")
    return "\n".join(lines)


def main() -> int:
    parser = argparse.ArgumentParser(description=f"Runner for {SKILL_SPEC['slug']}")
    parser.add_argument("--info", action="store_true")
    parser.add_argument("--checklist", action="store_true")
    parser.add_argument("--template", metavar="FILE")
    parser.add_argument("--validate", metavar="FILE")
    parser.add_argument("--runbook", metavar="FILE")
    args = parser.parse_args()

    if args.template:
        out_path = Path(args.template)
        out_path.write_text(json.dumps(build_template(), indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
        print(f"Wrote starter input template to {out_path}")
        return 0
    if args.validate:
        data = json.loads(Path(args.validate).read_text(encoding="utf-8"))
        report = validate_payload(data)
        print(json.dumps(report, indent=2, ensure_ascii=False))
        return 0 if report["ready"] else 2
    if args.runbook:
        data = json.loads(Path(args.runbook).read_text(encoding="utf-8"))
        print(render_runbook(data))
        return 0
    if args.checklist:
        for idx, chk in enumerate(SKILL_SPEC["checklist"], start=1):
            print(f"{idx}. [ ] {chk}")
        return 0

    print(json.dumps({
        "id": SKILL_SPEC["id"],
        "slug": SKILL_SPEC["slug"],
        "title": SKILL_SPEC["title"],
        "category": SKILL_SPEC["category"],
        "requiredInputCount": len(SKILL_SPEC["inputsRequired"]),
        "workflowStepCount": len(SKILL_SPEC["workflowSteps"]),
    }, indent=2, ensure_ascii=False))
    return 0


if __name__ == "__main__":
    sys.exit(main())
