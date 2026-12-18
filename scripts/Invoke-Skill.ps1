<#
.SYNOPSIS
PowerShell runner for standalone skill repository xnk-specialized-inspection-conformity.
#>
[CmdletBinding()]
param(
    [ValidateSet('Info', 'Checklist', 'Template', 'Validate', 'InstallLocal')]
    [string]$Mode = 'Info',
    [string]$Path = '',
    [string]$TargetDir = '.agents/skills/xnk-specialized-inspection-conformity'
)

$ErrorActionPreference = 'Stop'
$SkillId = '259'
$SkillSlug = 'xnk-specialized-inspection-conformity'
$RepoUrl = 'https://github.com/vbc-official/xnk-specialized-inspection-conformity.git'

$RequiredInputs = @(
    @{ Field = 'Mã HS 8 số & Mô tả chi tiết'; Detail = 'Mã HS chính xác để tra cứu danh mục hàng hóa nhóm 2 của các Bộ.' },
    @{ Field = 'Công dụng & đối tượng sử dụng'; Detail = 'Dùng cho công nghiệp hay tiêu dùng trực tiếp, tiếp xúc thực phẩm hay không.' },
    @{ Field = 'Tài liệu kỹ thuật & Chứng nhận sẵn có'; Detail = 'Catalogue, Test Report từ nhà sản xuất (nếu có ISO/IEC 17025), CFS (Giấy chứng nhận lưu hành tự do).' },
    @{ Field = 'Cửa khẩu nhập/xuất dự kiến'; Detail = 'Để xác định cơ quan kiểm tra tại địa phương (Chi cục Tiêu chuẩn Đo lường Chất lượng, Chi cục Kiểm dịch...).' }
)
$Checklist = @(
    'Bảng tra cứu nghĩa vụ kiểm tra chuyên ngành áp dụng cho mã HS của lô hàng.',
    'Lộ trình thời gian (Timeline) thực hiện từng thủ tục trước khi tàu chạy - khi tàu cập - sau khi lấy mẫu.',
    'Danh mục tài liệu cần yêu cầu nhà cung cấp nước ngoài chuẩn bị (CFS, COA, Test Report, Hun trùng ISPM 15).',
    'Checklist hồ sơ xin Mang hàng về bảo quản và hồ sơ Công bố hợp quy.'
)

switch ($Mode) {
    'Info' {
        [PSCustomObject]@{
            Id = $SkillId
            Slug = $SkillSlug
            Title = 'Thực hiện kiểm tra chuyên ngành, công bố hợp quy và kiểm dịch XNK'
            Category = 'Xuất Nhập Khẩu, Hải quan & Logistics'
            RequiredInputs = $RequiredInputs.Count
            ChecklistItems = $Checklist.Count
            CloneCommand = "git clone $RepoUrl $TargetDir"
        } | Format-List
    }
    'Checklist' {
        for ($i = 0; $i -lt $Checklist.Count; $i++) {
            Write-Output ("{0}. [ ] {1}" -f ($i + 1), $Checklist[$i])
        }
    }
    'Template' {
        $outPath = if ($Path) { $Path } else { "$SkillSlug-input.json" }
        $tpl = [ordered]@{}
        foreach ($item in $RequiredInputs) { $tpl[$item.Field] = '' }
        $tpl | ConvertTo-Json -Depth 4 | Set-Content -Path $outPath -Encoding UTF8
        Write-Output "Created template at $outPath"
    }
    'Validate' {
        if (-not $Path -or -not (Test-Path $Path)) { throw "Provide an existing JSON file via -Path." }
        $payload = Get-Content -Path $Path -Raw -Encoding UTF8 | ConvertFrom-Json
        $missing = @()
        $present = @()
        foreach ($item in $RequiredInputs) {
            $f = $item.Field
            $val = $payload.$f
            if ($null -eq $val -or [string]::IsNullOrWhiteSpace([string]$val)) { $missing += $f } else { $present += $f }
        }
        [PSCustomObject]@{ Skill = $SkillSlug; Ready = ($missing.Count -eq 0); Present = $present; Missing = $missing } | ConvertTo-Json -Depth 4
        if ($missing.Count -gt 0) { exit 2 }
    }
    'InstallLocal' {
        git clone $RepoUrl $TargetDir
    }
}
