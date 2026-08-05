<#
.SYNOPSIS
  将本仓库推送到 Gitee，做国内代码镜像。

.NOTES
  Gitee Pages（*.gitee.io）已于 2024 年下线，无法再托管静态网站。
  本脚本只同步代码；国内在线阅读请用 scripts/deploy-aliyun-oss.ps1。

.USAGE
  powershell -ExecutionPolicy Bypass -File scripts/deploy-gitee-pages.ps1 -UserName wenyaoyang -RepoName dgx-spark-guide
#>

param(
  [string]$UserName = 'wenyaoyang',
  [string]$RepoName = 'dgx-spark-guide'
)

$ErrorActionPreference = 'Stop'
$Root = Resolve-Path (Join-Path $PSScriptRoot '..')
Set-Location $Root

Write-Host @"

========== 重要说明 ==========
Gitee Pages（*.gitee.io）已下线，不能用来打开教程网页。
本脚本只把代码推到 Gitee 做镜像。
国内浏览器访问请改用：scripts/deploy-aliyun-oss.ps1
==============================

"@ -ForegroundColor Yellow

$RemoteUrl = "https://gitee.com/$UserName/$RepoName.git"

Write-Host @"

目标远程：$RemoteUrl
仓库页：https://gitee.com/$UserName/$RepoName

推送需要本机已配置 Gitee 凭据或私人令牌。
若交互式输入密码卡住，请到 https://gitee.com/profile/personal_access_tokens 创建令牌，
用令牌当密码。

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
1. 未登录 / 密码或私人令牌不对
2. 用户名或仓库名写错（当前：$UserName / $RepoName）

代码若已通过网页「从 URL 导入」同步过，可忽略本脚本，直接去开阿里云 OSS。

"@ -ForegroundColor Red
  exit $LASTEXITCODE
}

Write-Host @"

代码已推送到 Gitee 镜像。
仓库：https://gitee.com/$UserName/$RepoName

下一步（国内在线阅读）：配置 deploy/aliyun.env 后运行
  powershell -ExecutionPolicy Bypass -File scripts/deploy-aliyun-oss.ps1

"@ -ForegroundColor Green
