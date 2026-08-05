<#
.SYNOPSIS
  将本仓库推送到 Gitee，并提示开启 Gitee Pages（国内访问）。

.NOTES
  - Gitee Pages 需账号完成实名认证
  - 免费版每次推送后，要在网页上点一次「更新」才会刷新站点
  - 需要本机已登录 Gitee（浏览器登录过，或已配置 git 凭据 / 私人令牌）

.USAGE
  powershell -ExecutionPolicy Bypass -File scripts/deploy-gitee-pages.ps1
  # 或指定用户名与仓库名：
  powershell -ExecutionPolicy Bypass -File scripts/deploy-gitee-pages.ps1 -UserName yourname -RepoName dgx-spark-manufacturing-guide
#>

param(
  [string]$UserName = '',
  [string]$RepoName = 'dgx-spark-manufacturing-guide'
)

$ErrorActionPreference = 'Stop'
$Root = Resolve-Path (Join-Path $PSScriptRoot '..')
Set-Location $Root

if (-not $UserName) {
  $UserName = $env:GITEE_USERNAME
}
if (-not $UserName) {
  Write-Host @"

请提供 Gitee 用户名，例如：
  powershell -ExecutionPolicy Bypass -File scripts/deploy-gitee-pages.ps1 -UserName 你的用户名

或先设置环境变量：
  `$env:GITEE_USERNAME = '你的用户名'

"@ -ForegroundColor Yellow
  exit 1
}

$RemoteUrl = "https://gitee.com/$UserName/$RepoName.git"
$PagesUrl = "https://$UserName.gitee.io/$RepoName/"

Write-Host @"

========== Gitee 控制台请先完成（约 2 分钟）==========
1. 打开 https://gitee.com/$UserName 登录（需已实名）
2. 右上角 + → 新建仓库
   - 仓库名：$RepoName
   - 不要勾选「使用 Readme 初始化」（避免与本地历史冲突）
   - 先私有也可，创建后到「仓库设置」改为「公开/开源」
3. 若要用 Pages：仓库页 → 服务 → Gitee Pages
   - 部署分支：main（或 master）
   - 部署目录：/
   - 点「启动」
4. 以后每次本脚本推送成功后，回到 Pages 页点一次「更新」
=======================================================

目标远程：$RemoteUrl
预计站点：$PagesUrl

"@ -ForegroundColor Cyan

$existing = git remote | Where-Object { $_ -eq 'gitee' }
if (-not $existing) {
  git remote add gitee $RemoteUrl
  Write-Host "已添加 remote：gitee → $RemoteUrl"
} else {
  git remote set-url gitee $RemoteUrl
  Write-Host "已更新 remote：gitee → $RemoteUrl"
}

Write-Host '推送到 Gitee（main）...' -ForegroundColor Green
git push -u gitee main
if ($LASTEXITCODE -ne 0) {
  Write-Host @"

推送失败。常见原因：
1. 仓库还没在 Gitee 网页上创建
2. 未登录 / 密码或私人令牌不对
   - 建议：Gitee → 设置 → 私人令牌，勾选 projects，用令牌当密码
3. 用户名写错（当前：$UserName）

"@ -ForegroundColor Red
  exit $LASTEXITCODE
}

Write-Host @"

代码已推送成功。

接下来请浏览器打开：
  https://gitee.com/$UserName/$RepoName/pages

操作：
  部署分支 = main
  部署目录 = /
  点「启动」或「更新」

站点地址（启动后约 1–3 分钟生效）：
  $PagesUrl

注意：Gitee 免费 Pages 不会在每次 git push 后自动刷新，改完内容要回该页再点「更新」。

"@ -ForegroundColor Green
