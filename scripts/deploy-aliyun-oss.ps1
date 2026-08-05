<#
.SYNOPSIS
  将本仓库静态 HTML 同步到阿里云 OSS（国内可访问），并可选刷新 CDN。

.USAGE
  1. 复制 deploy/aliyun.env.example → deploy/aliyun.env 并填写密钥
  2. 在阿里云控制台先建好 Bucket（见脚本打印的检查清单）
  3. 在仓库根目录执行：
       powershell -ExecutionPolicy Bypass -File scripts/deploy-aliyun-oss.ps1
#>

$ErrorActionPreference = 'Stop'
$Root = Resolve-Path (Join-Path $PSScriptRoot '..')
Set-Location $Root

$EnvFile = Join-Path $Root 'deploy\aliyun.env'
if (-not (Test-Path $EnvFile)) {
  Write-Host @"

缺少配置文件：deploy\aliyun.env

请先：
  1. 复制 deploy\aliyun.env.example 为 deploy\aliyun.env
  2. 填入 OSS_ACCESS_KEY_ID / OSS_ACCESS_KEY_SECRET / OSS_ENDPOINT / OSS_BUCKET
  3. 再重新运行本脚本

"@ -ForegroundColor Yellow
  exit 1
}

Get-Content $EnvFile | ForEach-Object {
  $line = $_.Trim()
  if (-not $line -or $line.StartsWith('#')) { return }
  $parts = $line -split '=', 2
  if ($parts.Count -eq 2) {
    [Environment]::SetEnvironmentVariable($parts[0].Trim(), $parts[1].Trim(), 'Process')
  }
}

$required = @('OSS_ACCESS_KEY_ID','OSS_ACCESS_KEY_SECRET','OSS_ENDPOINT','OSS_BUCKET')
foreach ($k in $required) {
  if ([string]::IsNullOrWhiteSpace([Environment]::GetEnvironmentVariable($k))) {
    throw "deploy/aliyun.env 缺少配置项：$k"
  }
}

$Bucket = $env:OSS_BUCKET
$Endpoint = $env:OSS_ENDPOINT
$Ak = $env:OSS_ACCESS_KEY_ID
$Sk = $env:OSS_ACCESS_KEY_SECRET
$CdnDomain = $env:CDN_DOMAIN

Write-Host @"

========== 控制台侧请先完成（只需一次）==========
1. 开通对象存储 OSS
2. 创建 Bucket：$Bucket
   - 地域与 OSS_ENDPOINT 对应
   - 读写权限：公共读（或私有 + CDN 私有回源；静态站新手建议先公共读）
3. Bucket → 数据管理 / 基础设置 → 静态页面：
   - 默认首页：index.html
   - 默认 404：index.html（或单独 404 页）
4. （推荐）CDN → 添加加速域名 → 源站选 OSS → 指向该 Bucket
   - 根路径重写：^/$ → /index.html
   - HTML 缓存时间设短（如 0 或 60 秒），避免更新后看到旧页
5. 若用国内自定义域名：域名需已 ICP 备案
=================================================

"@ -ForegroundColor Cyan

# 下载 ossutil（Windows amd64）
$Tools = Join-Path $Root 'tools'
New-Item -ItemType Directory -Force -Path $Tools | Out-Null
$Ossutil = Join-Path $Tools 'ossutil.exe'
if (-not (Test-Path $Ossutil)) {
  Write-Host '正在下载 ossutil...' -ForegroundColor Cyan
  $url = 'https://gosspublic.alicdn.com/ossutil/1.7.19/ossutil-v1.7.19-windows-amd64.zip'
  $zip = Join-Path $Tools 'ossutil.zip'
  Invoke-WebRequest -Uri $url -OutFile $zip -UseBasicParsing
  Expand-Archive -Path $zip -DestinationPath (Join-Path $Tools 'ossutil-extract') -Force
  $found = Get-ChildItem -Path (Join-Path $Tools 'ossutil-extract') -Recurse -Filter 'ossutil*.exe' |
    Select-Object -First 1
  if (-not $found) { throw '未能在下载包中找到 ossutil.exe' }
  Copy-Item $found.FullName $Ossutil -Force
  Write-Host "已安装：$Ossutil"
}

$config = Join-Path $Tools 'ossutil-config'
@"
[Credentials]
language=EN
accessKeyID=$Ak
accessKeySecret=$Sk
endpoint=$Endpoint
"@ | Set-Content -Path $config -Encoding ASCII

$OssUri = "oss://$Bucket/"
Write-Host "同步站点文件 → $OssUri" -ForegroundColor Green

# 只同步站点文件，排除 Git / 工具 / 密钥
$include = @(
  'index.html',
  'zero-basis-full-guide.html',
  'rag-productivity-tutorial.html',
  'enterprise.html',
  'reliability-audit.html',
  'checklist-print.html',
  'README.md',
  '.nojekyll',
  'images'
)

$staging = Join-Path $Tools 'site-staging'
if (Test-Path $staging) { Remove-Item $staging -Recurse -Force }
New-Item -ItemType Directory -Force -Path $staging | Out-Null
foreach ($name in $include) {
  $src = Join-Path $Root $name
  if (-not (Test-Path $src)) { continue }
  $dest = Join-Path $staging $name
  if (Test-Path $src -PathType Container) {
    Copy-Item $src $dest -Recurse -Force
  } else {
    Copy-Item $src $dest -Force
  }
}

& $Ossutil -c $config sync $staging $OssUri --delete --force --jobs 8
if ($LASTEXITCODE -ne 0) { throw "ossutil sync 失败，退出码 $LASTEXITCODE" }

# HTML 短缓存，避免 CDN/浏览器长时间缓存旧教程
Get-ChildItem $staging -Filter '*.html' -Recurse | ForEach-Object {
  $rel = $_.FullName.Substring($staging.Length).TrimStart('\','/').Replace('\','/')
  & $Ossutil -c $config set-meta ("oss://$Bucket/$rel") "Cache-Control:no-cache" --update -f | Out-Null
}

$websiteHost = ($Endpoint -replace '^oss-','oss-website-')
$websiteUrl = "https://$Bucket.$websiteHost/"
$cdnUrl = if ($CdnDomain) { "https://$CdnDomain/" } else { $null }

Write-Host @"

部署完成。

OSS 静态站（国内一般可直接打开）：
  $websiteUrl

GitHub Pages（海外 / 已能访问 GitHub 时）：
  https://ywyai.github.io/dgx-spark-manufacturing-guide/

"@ -ForegroundColor Green

if ($cdnUrl) {
  Write-Host "CDN 域名：$cdnUrl" -ForegroundColor Green
  Write-Host "若页面未更新：到 CDN 控制台对 /$ 和 /*.html 做一次刷新。" -ForegroundColor Yellow
} else {
  Write-Host "尚未配置 CDN_DOMAIN。要全国加速请在阿里云 CDN 绑定该 Bucket 后，把域名写入 deploy/aliyun.env。" -ForegroundColor Yellow
}

# 清理含密钥的本地配置副本（密钥仍保存在 aliyun.env）
Remove-Item $config -Force -ErrorAction SilentlyContinue
