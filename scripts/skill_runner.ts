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
