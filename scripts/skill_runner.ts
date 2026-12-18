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
  "id": "130",
  "slug": "ads-tiktok-shop-gmv-max",
  "title": "Vận hành TikTok Shop Ads và chiến dịch GMV Max",
  "description": "Hướng dẫn thiết lập, phân bổ ngân sách, đặt mục tiêu ROI và quản trị kho video (Creative Pool) cho chiến dịch TikTok Shop GMV Max (Product GMV Max & LIVE GMV Max) nhằm tối đa hóa tổng GMV toàn gian hàng.",
  "category": "Quảng cáo Trả phí Đa kênh (Paid Ads & Growth)",
  "language": "vi",
  "nd30Compliant": false,
  "inputsRequired": [
    {
      "field": "Danh mục sản phẩm & Giá vốn (COGS)",
      "detail": "Top SKU chủ lực, giá bán niêm yết, giá sau voucher, chi phí sàn + affiliate + vận hành để tính ROI hòa vốn."
    },
    {
      "field": "Lịch sử GMV & Số lượng Creative",
      "detail": "Tổng GMV 7-30 ngày gần nhất của từng SKU, số lượng video gắn giỏ hàng (từ shop và KOC) hiện có."
    },
    {
      "field": "Lịch Livestream (nếu chạy LIVE GMV Max)",
      "detail": "Khung giờ live cố định, thời lượng mỗi phiên live và doanh thu trung bình/giờ."
    },
    {
      "field": "Ngân sách & Mục tiêu ROI",
      "detail": "Ngân sách ngày dự kiến và ngưỡng ROI (Gross Merchandise Value / Ad Spend) mục tiêu."
    }
  ],
  "workflowSteps": [
    {
      "stepTitle": "Tính toán ROI hòa vốn và ROI mục tiêu cho từng SKU",
      "actions": [
        "Tính Biên lợi nhuận gộp trước quảng cáo = (Giá bán thực thu - Giá vốn - Phí sàn - Phí ship/hoàn - Hoa hồng Affiliate) / Giá bán thực thu.",
        "Đặt ROI Target trong GMV Max hợp lý (thường bằng 70%-85% mức ROI thực tế của tuần trước khi khởi tạo để hệ thống có không gian học và cắn tiền)."
      ]
    },
    {
      "stepTitle": "Chuẩn bị kho Video đầu vào (Creative Pool) trước khi bật GMV Max",
      "actions": [
        "Đảm bảo mỗi sản phẩm chạy Product GMV Max có tối thiểu 10-20 video gắn giỏ hàng chất lượng (kết hợp video shop tự quay và xin mã Spark Ads từ KOC/Affiliate có tỷ lệ chuyển đổi tốt).",
        "Tắt các chiến dịch VSA/PSA thủ công đang chạy cùng SKU trước khi kích hoạt GMV Max để tránh xung đột phân phối."
      ]
    },
    {
      "stepTitle": "Thiết lập chiến dịch Product GMV Max và LIVE GMV Max",
      "actions": [
        "Với Product GMV Max: gom các SKU có cùng biên lợi nhuận/ROI mục tiêu vào 1 chiến dịch (hoặc tách riêng SKU Hero để cấp ngân sách riêng).",
        "Với LIVE GMV Max: bật trước phiên live hoặc chạy xuyên suốt các phiên live cố định, chọn chế độ tối ưu Gross Revenue kèm ROI Target."
      ]
    },
    {
      "stepTitle": "Quản trị biến động ROI và mở rộng ngân sách (Scaling)",
      "actions": [
        "Giữ nguyên cấu hình trong 3-5 ngày đầu (Learning Phase), không hạ/tăng ROI Target liên tục quá 10%/lần.",
        "Khi chiến dịch ổn định và muốn tăng doanh thu: nới nhẹ ROI Target xuống 5%-10% (ví dụ từ 5.0 xuống 4.5) hoặc tăng ngân sách ngày thêm 20%-30%."
      ]
    },
    {
      "stepTitle": "Bơm Creative mới liên tục và loại bỏ video kém hiệu quả",
      "actions": [
        "Theo dõi bảng Creative Performance trong GMV Max mỗi tuần, bổ sung 5-10 video mới từ KOC hoặc đội in-house cho các SKU chủ lực.",
        "Kiểm tra sức khỏe gian hàng (Shop Health Rating) và tồn kho SKU Hero để tránh đứt gãy phân phối giữa chừng."
      ]
    }
  ],
  "rules": [
    "ROI hòa vốn = 1 / Biên lợi nhuận gộp trước quảng cáo. (Ví dụ: biên lãi trước ads là 25% -> ROI hòa vốn = 4.0).",
    "Công thức ROI trong GMV Max = Tổng GMV của sản phẩm/Live được chọn (gồm Ads + Organic + Affiliate) / Chi phí quảng cáo GMV Max.",
    "Ngưỡng tối thiểu Creative Pool: >= 10 video active/SKU để thuật toán GMV Max không bị cạn tệp hiển thị sau 5-7 ngày."
  ],
  "pitfalls": [
    "Đặt ROI Target quá cao ngay từ đầu (cao hơn cả ROI trung bình lịch sử) khiến chiến dịch GMV Max không cắn nổi 10% ngân sách.",
    "Chạy song song VSA thủ công và Product GMV Max cho cùng 1 sản phẩm, gây cạnh tranh nội bộ và sai lệch phân bổ.",
    "Phó mặc hoàn toàn cho GMV Max mà không sản xuất thêm video mới hoặc booking KOC gắn giỏ hàng hàng tuần."
  ],
  "checklist": [
    "Bảng tính ROI hòa vốn và ROI Target đề xuất cho từng nhóm SKU / Phiên Live.",
    "Kế hoạch cấu trúc chiến dịch Product GMV Max & LIVE GMV Max.",
    "Danh sách kiểm tra kho Creative (tối thiểu 10 video/SKU, mã Spark Ads KOC đã duyệt).",
    "Lịch theo dõi và điều chỉnh ROI Target / Ngân sách theo chu kỳ 3-5 ngày."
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
