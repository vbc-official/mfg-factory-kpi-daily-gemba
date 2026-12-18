import fs from "node:fs";
import path from "node:path";

export interface SkillInputSpec {
  field: string;
  detail: string;
}

export interface WorkflowStepSpec {
  stepTitle: string;
  actions: string[];
}

export interface SkillSpecification {
  id: string;
  slug: string;
  title: string;
  description: string;
  category: string;
  language: string;
  inputsRequired: SkillInputSpec[];
  workflowSteps: WorkflowStepSpec[];
  rules: string[];
  pitfalls: string[];
  checklist: string[];
}

export interface ValidationSummary {
  slug: string;
  ready: boolean;
  readinessPercent: number;
  presentFields: string[];
  missingFields: string[];
}

export const SKILL_SPEC: SkillSpecification = {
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
};

export function createInputTemplate(): Record<string, string> {
  const template: Record<string, string> = {};
  for (const item of SKILL_SPEC.inputsRequired) {
    template[item.field] = "";
  }
  return template;
}

export function validateSkillInput(payload: Record<string, unknown>): ValidationSummary {
  const presentFields: string[] = [];
  const missingFields: string[] = [];
  for (const item of SKILL_SPEC.inputsRequired) {
    const raw = payload[item.field];
    const hasValue = raw !== undefined && raw !== null && String(raw).trim().length > 0;
    if (hasValue) presentFields.push(item.field);
    else missingFields.push(item.field);
  }
  const total = SKILL_SPEC.inputsRequired.length;
  const readinessPercent = total > 0 ? Math.round((presentFields.length / total) * 1000) / 10 : 100;
  return { slug: SKILL_SPEC.slug, ready: missingFields.length === 0, readinessPercent, presentFields, missingFields };
}

function runCli(): void {
  const args = process.argv.slice(2);
  if (args.includes("--checklist")) {
    console.log(SKILL_SPEC.checklist.map((item, idx) => `${idx + 1}. [ ] ${item}`).join("\n"));
    return;
  }
  const tplIdx = args.indexOf("--template");
  if (tplIdx !== -1 && args[tplIdx + 1]) {
    const outPath = path.resolve(args[tplIdx + 1]);
    fs.writeFileSync(outPath, JSON.stringify(createInputTemplate(), null, 2) + "\n", "utf8");
    console.log("Wrote template:", outPath);
    return;
  }
  const valIdx = args.indexOf("--validate");
  if (valIdx !== -1 && args[valIdx + 1]) {
    const parsed = JSON.parse(fs.readFileSync(path.resolve(args[valIdx + 1]), "utf8")) as Record<string, unknown>;
    const result = validateSkillInput(parsed);
    console.log(JSON.stringify(result, null, 2));
    if (!result.ready) process.exitCode = 2;
    return;
  }
  console.log(JSON.stringify({
    id: SKILL_SPEC.id,
    slug: SKILL_SPEC.slug,
    title: SKILL_SPEC.title,
    category: SKILL_SPEC.category,
    inputs: SKILL_SPEC.inputsRequired.map((x) => x.field),
  }, null, 2));
}

if (process.argv[1] && process.argv[1].endsWith("skill_runner.ts")) {
  runCli();
}
