<#
.SYNOPSIS
PowerShell runner for standalone skill repository mfg-factory-kpi-daily-gemba.
#>
[CmdletBinding()]
param(
    [ValidateSet('Info', 'Checklist', 'Template', 'Validate', 'InstallLocal', 'Playbook')]
    [string]$Mode = 'Info',
    [string]$Path = '',
    [string]$TargetDir = '.agents/skills/mfg-factory-kpi-daily-gemba'
)

$ErrorActionPreference = 'Stop'
$SkillId = '300'
$SkillSlug = 'mfg-factory-kpi-daily-gemba'
$RepoUrl = 'https://github.com/vbc-official/mfg-factory-kpi-daily-gemba.git'

$RequiredInputs = @(
    @{ Field = 'Mục tiêu chiến lược năm của nhà máy'; Detail = 'Các chỉ tiêu KPI cam kết của Ban giám đốc về doanh thu/sản lượng, tỷ lệ lỗi, giao hàng đúng hạn, chi phí và an toàn.' },
    @{ Field = 'Cơ cấu tổ chức phân xưởng'; Detail = 'Số lượng tổ/chuyền (Tier 1), số phân xưởng (Tier 2) và các phòng ban hỗ trợ (QC, Bảo trì, Kế hoạch, Kho, HSE).' },
    @{ Field = 'Nguồn dữ liệu phát sinh hằng ngày'; Detail = 'Nhật ký sản xuất, báo cáo QC, phiếu bảo trì, bảng chấm công và sổ theo dõi sự cố an toàn.' },
    @{ Field = 'Lịch trình họp giao ban và lộ trình xưởng'; Detail = 'Khung giờ chuyển ca, lịch họp điều hành hiện tại và sơ đồ mặt bằng di chuyển cho Gemba Walk.' }
)
$Checklist = @(
    'Bộ từ điển KPI nhà máy theo khung SQDCPE (công thức tính, nguồn dữ liệu, tần suất, ngưỡng Xanh/Đỏ).',
    'Mẫu thiết kế Bảng Quản lý hằng ngày trực quan (SQDCPE Board & Action Tracker) cho Tier 1, Tier 2, Tier 3.',
    'Lịch và Quy trình họp đứng hằng ngày theo tầng (Tiered Meeting Agenda).',
    'Checklist và lịch trình đi hiện trường Gemba Walk cho Ban giám đốc và Quản lý cấp trung.'
)

$WorkflowSteps = @(
    @{ Step = 'Lựa chọn bộ chỉ số KPI cốt lõi theo khung SQDCPE cho từng cấp'; Actions = @('Chọn 1-2 chỉ số thiết thực nhất cho mỗi chữ cái SQDCPE ở cấp chuyền (Tier 1) và cấp nhà máy (Tier 3), ví dụ: S (Số ngày không tai nạn / Sự cố suýt xảy ra), Q (Tỷ lệ lỗi FTY% / Khiếu nại), D (Sản lượng đạt kế hoạch % / OTD%), C (Tỷ lệ phế phẩm % / OEE%), P (Tỷ lệ đi làm / Điểm 5S), E (Rò rỉ hóa chất / Điện năng).', 'Thiết lập ngưỡng Đạt (Xanh) và Không đạt (Đỏ) rõ ràng cho từng chỉ số.') },
    @{ Step = 'Thiết kế Bảng KPI Trực quan (SQDCPE Board) tại hiện trường'; Actions = @('Đặt bảng trắng/bảng từ ngay tại khu vực trung tâm của từng chuyền (Tier 1) và phòng họp đứng của xưởng (Tier 2).', 'Dùng biểu đồ chữ cái S-Q-D-C-P-E hoặc lịch 31 ngày tô màu Xanh/Đỏ để nhìn vào là biết ngay tình trạng trong vòng 5 giây; phía dưới bảng là khu vực ghi Vấn đề phát sinh & Hành động khắc phục (Action Tracker).') },
    @{ Step = 'Thiết lập lịch họp đứng hằng ngày theo tầng (Tiered Stand-up Meetings)'; Actions = @('Tier 1 (Đầu ca, 5-10 phút tại chuyền): Tổ trưởng điểm danh, kiểm tra mục tiêu ca mới, nhắc nhở điểm lỗi/an toàn hôm qua.', 'Tier 2 (8h30 sáng, 15 phút tại bảng xưởng): Quản đốc cùng QC, Bảo trì, Kế hoạch rà soát các ô màu Đỏ từ Tier 1 đưa lên và phân công xử lý trong ngày.', 'Tier 3 (9h00 sáng, 15 phút tại phòng điều hành): Giám đốc nhà máy xử lý các vấn đề vượt thẩm quyền cấp xưởng (thiếu vật tư lớn, hỏng máy nặng, khiếu nại khách).') },
    @{ Step = 'Chuẩn hóa quy trình đi hiện trường Gemba Walk cho cấp quản lý'; Actions = @('Lập lịch đi Gemba Walk cố định hằng ngày/tuần (ví dụ 30 phút mỗi sáng) theo lộ trình xuyên suốt từ Kho NVL -> Chuyền sản xuất -> Kho thành phẩm.', 'Thực hành 3 nguyên tắc Gemba: Quan sát thực tế (xem bảng KPI, tình trạng 5S, thao tác công nhân), Hỏi câu hỏi mở (không đổ lỗi, hỏi ''vì sao'' và ''cần hỗ trợ gì''), và Ghi nhận hành động cần tháo gỡ.') },
    @{ Step = 'Theo dõi đóng vấn đề (Escalation & Action Closure) và cải tiến'; Actions = @('Mọi ô màu Đỏ trên bảng KPI bắt buộc phải có dòng Action tương ứng (Ai làm - Xong ngày nào); vấn đề lặp lại 3 ngày liên tiếp phải chuyển sang quy trình CAPA.', 'Định kỳ hằng tháng rà soát lại bộ KPI để bỏ bớt chỉ số không còn phù hợp và điều chỉnh mục tiêu sát thực tế.') }
)
$Rules = @(
    'Quy tắc 5 giây trên Bảng KPI: Người quản lý đứng cách bảng 2 mét nhìn vào trong 5 giây phải biết ngay hôm nay chuyền đang Thắng (Xanh) hay Thua (Đỏ).',
    'Mỗi ô Đỏ = Một hành động (No Red without Action): Không bao giờ tô màu đỏ lên bảng rồi để đó mà không ghi người chịu trách nhiệm xử lý.',
    'Họp đứng (Stand-up Meeting): Tất cả các cuộc họp Tier 1-2-3 phải đứng quanh bảng KPI, không ngồi phòng lạnh, không mở laptop lan man và kết thúc đúng 15 phút.'
)

switch ($Mode) {
    'Info' {
        [PSCustomObject]@{
            Id = $SkillId
            Slug = $SkillSlug
            Title = 'Thiết lập bảng KPI nhà máy hằng ngày và quy trình đi hiện trường Gemba'
            Category = 'Sản xuất, Chất lượng, ISO & An toàn'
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
