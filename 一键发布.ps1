$ErrorActionPreference = "Stop"
[Console]::OutputEncoding = [System.Text.UTF8Encoding]::new($false)

$projectDirectory = Split-Path -Parent $MyInvocation.MyCommand.Path
$siteUrl = "https://yezhanshuo91-arch.github.io/yzs-personal-site/"
$requiredFiles = @("index.html", "styles.css", "script.js", ".nojekyll", ".github\workflows\pages.yml")

function Invoke-Git {
    param([Parameter(Mandatory = $true)][string[]]$Arguments)
    & git -C $projectDirectory @Arguments
    if ($LASTEXITCODE -ne 0) {
        throw "Git 命令执行失败：git $($Arguments -join ' ')"
    }
}

try {
    Write-Host "========================================" -ForegroundColor DarkGray
    Write-Host "        YZS 个人网站一键发布工具" -ForegroundColor Cyan
    Write-Host "========================================" -ForegroundColor DarkGray
    Write-Host ""

    if (-not (Get-Command git -ErrorAction SilentlyContinue)) {
        throw "找不到 Git。请先安装 Git 或 GitHub Desktop。"
    }

    if (-not (Test-Path -LiteralPath (Join-Path $projectDirectory ".git"))) {
        throw "当前文件夹还不是 Git 仓库：$projectDirectory"
    }

    foreach ($fileName in $requiredFiles) {
        if (-not (Test-Path -LiteralPath (Join-Path $projectDirectory $fileName))) {
            throw "缺少网站文件：$fileName"
        }
    }

    $branch = (& git -C $projectDirectory branch --show-current).Trim()
    if ($branch -ne "main") {
        throw "当前分支是 '$branch'，预期分支是 'main'。请在 GitHub Desktop 中切换到 main 后重试。"
    }

    $remote = (& git -C $projectDirectory remote get-url origin 2>$null).Trim()
    if (-not $remote) {
        throw "没有配置 origin 远程仓库。"
    }

    Write-Host "正在检查网站文件……" -ForegroundColor Cyan
    Invoke-Git -Arguments @("add", "-A")

    & git -C $projectDirectory diff --cached --quiet
    if ($LASTEXITCODE -eq 0) {
        Write-Host ""
        Write-Host "没有检测到新的修改，网站无需重新发布。" -ForegroundColor Yellow
        Write-Host "当前网址：$siteUrl" -ForegroundColor Green
        Start-Process $siteUrl
        exit 0
    }

    $commitMessage = "update: publish YZS site $(Get-Date -Format 'yyyy-MM-dd HH:mm')"
    Write-Host "正在提交修改……" -ForegroundColor Cyan
    Invoke-Git -Arguments @("commit", "-m", $commitMessage)

    Write-Host "正在发布到 GitHub Pages，请稍候……" -ForegroundColor Cyan
    Invoke-Git -Arguments @("push", "origin", "main")

    Write-Host ""
    Write-Host "发布成功！" -ForegroundColor Green
    Write-Host "GitHub Pages 通常会在 1-2 分钟内更新。" -ForegroundColor Green
    Write-Host "网站地址：$siteUrl" -ForegroundColor Green
    Start-Process $siteUrl
}
catch {
    Write-Host ""
    Write-Host "发布失败：$($_.Exception.Message)" -ForegroundColor Red
    Write-Host "请确认 GitHub Desktop 已登录，并且网站仓库可以正常同步。" -ForegroundColor Yellow
    exit 1
}
