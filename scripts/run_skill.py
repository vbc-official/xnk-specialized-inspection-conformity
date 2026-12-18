#!/usr/bin/env python3
"""Python runner and input validator for xnk-specialized-inspection-conformity."""

import argparse
import json
import sys
from pathlib import Path
from typing import Any, Dict, List

SKILL_SPEC: Dict[str, Any] = json.loads(r"""{
  "id": "259",
  "slug": "xnk-specialized-inspection-conformity",
  "title": "Thực hiện kiểm tra chuyên ngành, công bố hợp quy và kiểm dịch XNK",
  "description": "Xác định danh mục hàng hóa thuộc diện kiểm tra chuyên ngành (kiểm tra chất lượng, hợp quy CR, an toàn thực phẩm, kiểm dịch động/thực vật, hiệu suất năng lượng, giấy phép bộ ngành) và lộ trình thực hiện trên Cổng thông tin một cửa quốc gia.",
  "category": "Xuất Nhập Khẩu, Hải quan & Logistics",
  "language": "vi",
  "nd30Compliant": true,
  "inputsRequired": [
    {
      "field": "Mã HS 8 số & Mô tả chi tiết",
      "detail": "Mã HS chính xác để tra cứu danh mục hàng hóa nhóm 2 của các Bộ."
    },
    {
      "field": "Công dụng & đối tượng sử dụng",
      "detail": "Dùng cho công nghiệp hay tiêu dùng trực tiếp, tiếp xúc thực phẩm hay không."
    },
    {
      "field": "Tài liệu kỹ thuật & Chứng nhận sẵn có",
      "detail": "Catalogue, Test Report từ nhà sản xuất (nếu có ISO/IEC 17025), CFS (Giấy chứng nhận lưu hành tự do)."
    },
    {
      "field": "Cửa khẩu nhập/xuất dự kiến",
      "detail": "Để xác định cơ quan kiểm tra tại địa phương (Chi cục Tiêu chuẩn Đo lường Chất lượng, Chi cục Kiểm dịch...)."
    }
  ],
  "workflowSteps": [
    {
      "stepTitle": "Sàng lọc danh mục hàng hóa quản lý chuyên ngành theo mã HS",
      "actions": [
        "Kiểm tra mã HS có thuộc danh mục: Kiểm tra chất lượng nhà nước, Chứng nhận/Công bố hợp quy (CR), Dán nhãn năng lượng, Kiểm tra An toàn thực phẩm, Kiểm dịch thực vật/động vật, hoặc Giấy phép nhập khẩu (hóa chất tiền chất, mật mã dân sự...).",
        "Xác định Bộ quản lý chuyên ngành phụ trách (KH&CN, Công Thương, NN&PTNT, Y tế, TT&TT) và mức độ rủi ro của lô hàng."
      ]
    },
    {
      "stepTitle": "Xác định hình thức kiểm tra và chuẩn bị trước khi tàu cập cảng",
      "actions": [
        "Nếu là thực phẩm/tiếp xúc thực phẩm: Thực hiện Tự công bố sản phẩm trước khi hàng về hoặc đăng ký kiểm tra ATTP theo phương thức giảm/thông thường/chặt.",
        "Nếu là kiểm dịch động/thực vật: Xin Giấy phép kiểm dịch (nếu thuộc diện phải xin phép trước) trước khi xếp hàng lên tàu tại nước xuất."
      ]
    },
    {
      "stepTitle": "Đăng ký kiểm tra trên Cổng thông tin Một cửa Quốc gia (NSW)",
      "actions": [
        "Tạo hồ sơ đăng ký kiểm tra chuyên ngành trực tuyến trên vnsw.gov.vn trước khi mở tờ khai hải quan.",
        "Lấy số tiếp nhận hồ sơ để khai vào tiêu chí Giấy phép/Chứng từ trên tờ khai VNACCS."
      ]
    },
    {
      "stepTitle": "Lấy mẫu thử nghiệm và xin đưa hàng về bảo quản (nếu cần)",
      "actions": [
        "Nếu thời gian thử nghiệm kéo dài, làm đơn xin Đưa hàng về bảo quản tại kho doanh nghiệp (cam kết không tiêu thụ trước khi có kết quả đạt).",
        "Phối hợp trung tâm thử nghiệm được chỉ định (Vinacontrol, Quatest, SGS...) lấy mẫu tại cảng hoặc tại kho."
      ]
    },
    {
      "stepTitle": "Hoàn tất Công bố hợp quy và Thông quan chính thức",
      "actions": [
        "Nộp Chứng thư kết quả đạt chuẩn / Thông báo kết quả kiểm tra lên hệ thống NSW/Hải quan để chuyển trạng thái thông quan hoàn toàn.",
        "Thực hiện gắn dấu hợp quy (CR) hoặc nhãn phụ tiếng Việt trước khi đưa hàng ra thị trường."
      ]
    }
  ],
  "rules": [
    "Nguyên tắc 'Tiền kiểm trước - Thông quan sau': Nhiều mặt hàng (kiểm dịch, ATTP chặt, giấy phép) bắt buộc phải có kết quả đạt mới được thông quan.",
    "Hàng hóa nhập khẩu để tiêu thụ trong nước bắt buộc phải có Nhãn phụ tiếng Việt đầy đủ nội dung theo Nghị định 43/2017/NĐ-CP và Nghị định 111/2021/NĐ-CP.",
    "Thời hạn nộp bổ sung kết quả kiểm tra chuyên ngành khi xin mang hàng về bảo quản thường không quá 30 ngày (trừ trường hợp thử nghiệm dài hơn được cơ quan kiểm tra xác nhận)."
  ],
  "pitfalls": [
    "Cho hàng lên tàu rồi mới phát hiện mặt hàng phải xin Giấy phép nhập khẩu trước (ví dụ: thiết bị phát sóng vô tuyến, hóa chất bảng, sản phẩm mật mã dân sự), dẫn đến lưu container cảng hàng tháng trời.",
    "Tự ý bán hàng ra thị trường khi hàng mới đang ở trạng thái 'Mang về bảo quản' chờ kết quả hợp quy, dẫn đến bị phạt nặng và thu hồi hàng.",
    "Pallet gỗ đóng hàng không có dấu hun trùng đạt chuẩn ISPM 15 nên bị cơ quan kiểm dịch thực vật từ chối cho nhập hoặc bắt tái xuất."
  ],
  "checklist": [
    "Bảng tra cứu nghĩa vụ kiểm tra chuyên ngành áp dụng cho mã HS của lô hàng.",
    "Lộ trình thời gian (Timeline) thực hiện từng thủ tục trước khi tàu chạy - khi tàu cập - sau khi lấy mẫu.",
    "Danh mục tài liệu cần yêu cầu nhà cung cấp nước ngoài chuẩn bị (CFS, COA, Test Report, Hun trùng ISPM 15).",
    "Checklist hồ sơ xin Mang hàng về bảo quản và hồ sơ Công bố hợp quy."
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
