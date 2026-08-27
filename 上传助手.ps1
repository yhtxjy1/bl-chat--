# GitHub 自动化上传助手
# 本脚本将帮助你一键完成项目上传

Write-Host "╔════════════════════════════════════════════════════════════════╗" -ForegroundColor Cyan
Write-Host "║         bl-chat-plugin GitHub 上传助手                        ║" -ForegroundColor Cyan
Write-Host "╚════════════════════════════════════════════════════════════════╝" -ForegroundColor Cyan
Write-Host ""

# 检查是否在正确的目录
if (-not (Test-Path "README.md") -or -not (Test-Path "bl-chat-plugin-v0.2.0-release.zip")) {
    Write-Host "[错误] 请在项目根目录运行此脚本！" -ForegroundColor Red
    pause
    exit 1
}

Write-Host "✅ 文件检查完成" -ForegroundColor Green
Write-Host ""

# 检查 Git 是否安装
try {
    git --version | Out-Null
    Write-Host "✅ Git 已安装" -ForegroundColor Green
} catch {
    Write-Host "[警告] 未检测到 Git，将使用网页上传方式" -ForegroundColor Yellow
    Write-Host "下载 Git: https://git-scm.com/downloads" -ForegroundColor Yellow
    Write-Host ""
    Write-Host "请按以下步骤手动上传：" -ForegroundColor Cyan
    Write-Host "1. 打开 https://github.com/new 创建新仓库" -ForegroundColor White
    Write-Host "2. 仓库名: bl-chat-plugin" -ForegroundColor White
    Write-Host "3. 上传文件: README.md, LICENSE, .gitignore, CHANGELOG.md, CONTRIBUTING.md" -ForegroundColor White
    Write-Host "4. 创建 Release (tag: v0.2.0) 并上传部署包" -ForegroundColor White
    Write-Host ""
    Write-Host "详细步骤请查看: 上传指南.md" -ForegroundColor Cyan
    pause
    exit 0
}

Write-Host ""
Write-Host "═══════════════════════════════════════════════════════════════" -ForegroundColor Cyan
Write-Host "  准备上传到 GitHub" -ForegroundColor Cyan
Write-Host "═══════════════════════════════════════════════════════════════" -ForegroundColor Cyan
Write-Host ""

# 获取 GitHub 用户名
Write-Host "[1/5] 输入你的 GitHub 用户名:" -ForegroundColor Yellow
$username = Read-Host "用户名"

if ([string]::IsNullOrWhiteSpace($username)) {
    Write-Host "[错误] 用户名不能为空！" -ForegroundColor Red
    pause
    exit 1
}

Write-Host ""
Write-Host "仓库将创建为: https://github.com/$username/bl-chat-plugin" -ForegroundColor Cyan
Write-Host ""

# 确认
Write-Host "[2/5] 确认信息无误?" -ForegroundColor Yellow
$confirm = Read-Host "输入 Y 继续，其他键退出"

if ($confirm -ne "Y" -and $confirm -ne "y") {
    Write-Host "已取消" -ForegroundColor Yellow
    pause
    exit 0
}

Write-Host ""
Write-Host "[3/5] 初始化 Git 仓库..." -ForegroundColor Yellow

# 初始化 Git
if (Test-Path ".git") {
    Write-Host "Git 仓库已存在，跳过初始化" -ForegroundColor Gray
} else {
    git init
    Write-Host "✅ Git 初始化完成" -ForegroundColor Green
}

Write-Host ""
Write-Host "[4/5] 添加文件到 Git..." -ForegroundColor Yellow

# 添加文件（排除部署包，部署包在 Release 中上传）
git add README.md LICENSE .gitignore CHANGELOG.md CONTRIBUTING.md RELEASE_NOTES.md
git status --short

Write-Host "✅ 文件添加完成" -ForegroundColor Green
Write-Host ""

Write-Host "[5/5] 创建提交..." -ForegroundColor Yellow
git commit -m "Initial commit: v0.2.0 release

- 完整项目文档
- 一键部署工具  
- 表情包系统
- 175+ 表情包资源"

Write-Host "✅ 提交创建完成" -ForegroundColor Green
Write-Host ""

Write-Host "═══════════════════════════════════════════════════════════════" -ForegroundColor Cyan
Write-Host "  接下来的步骤" -ForegroundColor Cyan
Write-Host "═══════════════════════════════════════════════════════════════" -ForegroundColor Cyan
Write-Host ""

Write-Host "1️⃣  创建 GitHub 仓库:" -ForegroundColor Yellow
Write-Host "   访问: https://github.com/new" -ForegroundColor White
Write-Host "   - Repository name: bl-chat-plugin" -ForegroundColor Gray
Write-Host "   - Public (公开)" -ForegroundColor Gray
Write-Host "   - 不要勾选任何初始化选项" -ForegroundColor Gray
Write-Host ""

Write-Host "2️⃣  关联远程仓库:" -ForegroundColor Yellow
Write-Host "   复制以下命令在此窗口执行:" -ForegroundColor White
Write-Host ""
Write-Host "   git remote add origin https://github.com/$username/bl-chat-plugin.git" -ForegroundColor Cyan
Write-Host "   git branch -M main" -ForegroundColor Cyan
Write-Host "   git push -u origin main" -ForegroundColor Cyan
Write-Host "   git tag -a v0.2.0 -m "v0.2.0 - 一键部署版本"" -ForegroundColor Cyan
Write-Host "   git push origin v0.2.0" -ForegroundColor Cyan
Write-Host ""

Write-Host "3️⃣  创建 Release:" -ForegroundColor Yellow
Write-Host "   访问: https://github.com/$username/bl-chat-plugin/releases/new" -ForegroundColor White
Write-Host "   - Choose tag: v0.2.0" -ForegroundColor Gray
Write-Host "   - Release title: v0.2.0 - 一键部署版本" -ForegroundColor Gray
Write-Host "   - 描述: 复制 RELEASE_NOTES.md 的内容" -ForegroundColor Gray
Write-Host "   - 上传: bl-chat-plugin-v0.2.0-release.zip" -ForegroundColor Gray
Write-Host "   - 勾选: Set as the latest release" -ForegroundColor Gray
Write-Host ""

Write-Host "4️⃣  完成后更新链接:" -ForegroundColor Yellow
Write-Host "   在 README.md 中将所有 '你的用户名' 替换为: $username" -ForegroundColor White
Write-Host ""

Write-Host "═══════════════════════════════════════════════════════════════" -ForegroundColor Green
Write-Host ""
Write-Host "📋 详细步骤请查看: 上传指南.md" -ForegroundColor Cyan
Write-Host "📦 部署包位置: bl-chat-plugin-v0.2.0-release.zip (87.5 MB)" -ForegroundColor Cyan
Write-Host ""
Write-Host "准备就绪！按任意键开始上传..." -ForegroundColor Green
pause
