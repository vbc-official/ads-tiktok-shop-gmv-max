#!/usr/bin/env python3
"""Python runner and input validator for ads-tiktok-shop-gmv-max."""

import argparse
import json
import sys
from pathlib import Path
from typing import Any, Dict, List

SKILL_SPEC: Dict[str, Any] = json.loads(r"""{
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
