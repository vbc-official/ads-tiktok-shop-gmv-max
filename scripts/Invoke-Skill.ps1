<#
.SYNOPSIS
PowerShell runner for standalone skill repository ads-tiktok-shop-gmv-max.
#>
[CmdletBinding()]
param(
    [ValidateSet('Info', 'Checklist', 'Template', 'Validate', 'InstallLocal', 'Playbook')]
    [string]$Mode = 'Info',
    [string]$Path = '',
    [string]$TargetDir = '.agents/skills/ads-tiktok-shop-gmv-max'
)

$ErrorActionPreference = 'Stop'
$SkillId = '130'
$SkillSlug = 'ads-tiktok-shop-gmv-max'
$RepoUrl = 'https://github.com/vbc-official/ads-tiktok-shop-gmv-max.git'

$RequiredInputs = @(
    @{ Field = 'Danh mục sản phẩm & Giá vốn (COGS)'; Detail = 'Top SKU chủ lực, giá bán niêm yết, giá sau voucher, chi phí sàn + affiliate + vận hành để tính ROI hòa vốn.' },
    @{ Field = 'Lịch sử GMV & Số lượng Creative'; Detail = 'Tổng GMV 7-30 ngày gần nhất của từng SKU, số lượng video gắn giỏ hàng (từ shop và KOC) hiện có.' },
    @{ Field = 'Lịch Livestream (nếu chạy LIVE GMV Max)'; Detail = 'Khung giờ live cố định, thời lượng mỗi phiên live và doanh thu trung bình/giờ.' },
    @{ Field = 'Ngân sách & Mục tiêu ROI'; Detail = 'Ngân sách ngày dự kiến và ngưỡng ROI (Gross Merchandise Value / Ad Spend) mục tiêu.' }
)
$Checklist = @(
    'Bảng tính ROI hòa vốn và ROI Target đề xuất cho từng nhóm SKU / Phiên Live.',
    'Kế hoạch cấu trúc chiến dịch Product GMV Max & LIVE GMV Max.',
    'Danh sách kiểm tra kho Creative (tối thiểu 10 video/SKU, mã Spark Ads KOC đã duyệt).',
    'Lịch theo dõi và điều chỉnh ROI Target / Ngân sách theo chu kỳ 3-5 ngày.'
)

$WorkflowSteps = @(
    @{ Step = 'Tính toán ROI hòa vốn và ROI mục tiêu cho từng SKU'; Actions = @('Tính Biên lợi nhuận gộp trước quảng cáo = (Giá bán thực thu - Giá vốn - Phí sàn - Phí ship/hoàn - Hoa hồng Affiliate) / Giá bán thực thu.', 'Đặt ROI Target trong GMV Max hợp lý (thường bằng 70%-85% mức ROI thực tế của tuần trước khi khởi tạo để hệ thống có không gian học và cắn tiền).') },
    @{ Step = 'Chuẩn bị kho Video đầu vào (Creative Pool) trước khi bật GMV Max'; Actions = @('Đảm bảo mỗi sản phẩm chạy Product GMV Max có tối thiểu 10-20 video gắn giỏ hàng chất lượng (kết hợp video shop tự quay và xin mã Spark Ads từ KOC/Affiliate có tỷ lệ chuyển đổi tốt).', 'Tắt các chiến dịch VSA/PSA thủ công đang chạy cùng SKU trước khi kích hoạt GMV Max để tránh xung đột phân phối.') },
    @{ Step = 'Thiết lập chiến dịch Product GMV Max và LIVE GMV Max'; Actions = @('Với Product GMV Max: gom các SKU có cùng biên lợi nhuận/ROI mục tiêu vào 1 chiến dịch (hoặc tách riêng SKU Hero để cấp ngân sách riêng).', 'Với LIVE GMV Max: bật trước phiên live hoặc chạy xuyên suốt các phiên live cố định, chọn chế độ tối ưu Gross Revenue kèm ROI Target.') },
    @{ Step = 'Quản trị biến động ROI và mở rộng ngân sách (Scaling)'; Actions = @('Giữ nguyên cấu hình trong 3-5 ngày đầu (Learning Phase), không hạ/tăng ROI Target liên tục quá 10%/lần.', 'Khi chiến dịch ổn định và muốn tăng doanh thu: nới nhẹ ROI Target xuống 5%-10% (ví dụ từ 5.0 xuống 4.5) hoặc tăng ngân sách ngày thêm 20%-30%.') },
    @{ Step = 'Bơm Creative mới liên tục và loại bỏ video kém hiệu quả'; Actions = @('Theo dõi bảng Creative Performance trong GMV Max mỗi tuần, bổ sung 5-10 video mới từ KOC hoặc đội in-house cho các SKU chủ lực.', 'Kiểm tra sức khỏe gian hàng (Shop Health Rating) và tồn kho SKU Hero để tránh đứt gãy phân phối giữa chừng.') }
)
$Rules = @(
    'ROI hòa vốn = 1 / Biên lợi nhuận gộp trước quảng cáo. (Ví dụ: biên lãi trước ads là 25% -> ROI hòa vốn = 4.0).',
    'Công thức ROI trong GMV Max = Tổng GMV của sản phẩm/Live được chọn (gồm Ads + Organic + Affiliate) / Chi phí quảng cáo GMV Max.',
    'Ngưỡng tối thiểu Creative Pool: >= 10 video active/SKU để thuật toán GMV Max không bị cạn tệp hiển thị sau 5-7 ngày.'
)

switch ($Mode) {
    'Info' {
        [PSCustomObject]@{
            Id = $SkillId
            Slug = $SkillSlug
            Title = 'Vận hành TikTok Shop Ads và chiến dịch GMV Max'
            Category = 'Quảng cáo Trả phí Đa kênh (Paid Ads & Growth)'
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
    'Playbook' {
        Write-Output "Playbook for $SkillSlug ($SkillId)"
        for ($i = 0; $i -lt $WorkflowSteps.Count; $i++) {
            Write-Output ("{0}. {1}" -f ($i + 1), $WorkflowSteps[$i].Step)
            foreach ($act in $WorkflowSteps[$i].Actions) { Write-Output "   - $act" }
        }
        Write-Output "Rules:"
        foreach ($r in $Rules) { Write-Output "  * $r" }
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
