# Poke'Catch 实时攻略与模拟助手 — Windows PowerShell 一键拉取与更新脚本
# 用法（在 PowerShell 中直接粘贴运行）：
#   irm https://cdn.jsdelivr.net/gh/Sear-deku/pokecatch-dist@main/install.ps1 | iex
# 可选环境变量：
#   $env:POKECATCH_DIR = "D:\pokecatch-helper"  自定义目录（默认 %USERPROFILE%\pokecatch-helper）
#   $env:POKECATCH_FORCE = "1"                  强制重新覆盖当前版本

$ErrorActionPreference = "Stop"
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12

$DistRepo = "Sear-deku/pokecatch-dist"
$TargetDir = if ($env:POKECATCH_DIR) { $env:POKECATCH_DIR } else { Join-Path $env:USERPROFILE "pokecatch-helper" }
$Force = ($env:POKECATCH_FORCE -eq "1")
$CustomBase = $env:POKECATCH_DIST_BASE_URL

$ResolvedTarget = [System.IO.Path]::GetFullPath($TargetDir).TrimEnd('\', '/')
$UserRoot = [System.IO.Path]::GetFullPath($env:USERPROFILE).TrimEnd('\', '/')
if (-not $ResolvedTarget -or $ResolvedTarget -eq $UserRoot -or $ResolvedTarget.Length -le 3) {
  throw "安装目录不安全：$TargetDir，请指定独立子目录（例如 $env:USERPROFILE\pokecatch-helper）。"
}

Write-Host "🔎 正在获取 Poke'Catch 实时攻略助手最新版本信息..." -ForegroundColor Cyan

$MetaUrls = if ($CustomBase) {
  @("$($CustomBase.TrimEnd('/'))/version.json")
} else {
  @(
    "https://raw.githubusercontent.com/$DistRepo/main/version.json",
    "https://cdn.jsdelivr.net/gh/$DistRepo@main/version.json",
    "https://gcore.jsdelivr.net/gh/$DistRepo@main/version.json",
    "https://fastly.jsdelivr.net/gh/$DistRepo@main/version.json"
  )
}

$Meta = $null
foreach ($url in $MetaUrls) {
  try {
    $resp = Invoke-RestMethod -Uri $url -TimeoutSec 10 -UseBasicParsing
    if ($resp.latestVersion -match '^\d+\.\d+\.\d+$' -and $resp.zipSha256 -match '^[0-9a-f]{64}$') {
      $Meta = $resp
      break
    }
  } catch {
    continue
  }
}

if (-not $Meta) {
  throw "无法获取有效的最新版本清单，请检查网络后重试。"
}

$Version = [string]$Meta.latestVersion
$ExpectedSha = ([string]$Meta.zipSha256).ToLowerInvariant()

$LocalVer = ""
$LocalManifest = Join-Path $TargetDir "manifest.json"
if (Test-Path $LocalManifest) {
  try {
    $LocalVer = [string](Get-Content $LocalManifest -Raw -Encoding UTF8 | ConvertFrom-Json).version
  } catch {}
}

if (-not $Force -and $LocalVer -and $LocalVer -eq $Version) {
  Write-Host "✅ 当前已是最新版本 v$Version！" -ForegroundColor Green
  Write-Host "📁 扩展目录：$TargetDir"
  Write-Host "（如需强制覆盖，请先执行 `$env:POKECATCH_FORCE='1' 再运行）"
  return
}

if (-not $CustomBase) {
  try {
    $TagShaRaw = (Invoke-WebRequest -Uri "https://raw.githubusercontent.com/$DistRepo/v$Version/dist/pokecatch-extension.zip.sha256" -TimeoutSec 6 -UseBasicParsing).Content
    $TagSha = ($TagShaRaw.Trim() -split '\s+')[0].ToLowerInvariant()
    if ($TagSha -match '^[0-9a-f]{64}$' -and $TagSha -ne $ExpectedSha) {
      throw "版本清单与发布标签摘要不一致，已中止安装。"
    }
  } catch {
    if ($_.Exception.Message -like "*摘要不一致*") { throw }
  }
}

$TmpDir = Join-Path ([System.IO.Path]::GetTempPath()) ("pokecatch-install-" + [Guid]::NewGuid().ToString("N"))
New-Item -ItemType Directory -Path $TmpDir -Force | Out-Null

try {
  Write-Host "⬇️  正在下载 v$Version 安装包并校验 SHA-256..." -ForegroundColor Cyan
  $ZipFile = Join-Path $TmpDir "ext.zip"
  $ZipUrls = if ($CustomBase) {
    @("$($CustomBase.TrimEnd('/'))/dist/pokecatch-extension.zip")
  } else {
    @(
      "https://cdn.jsdelivr.net/gh/$DistRepo@v$Version/dist/pokecatch-extension.zip",
      "https://gcore.jsdelivr.net/gh/$DistRepo@v$Version/dist/pokecatch-extension.zip",
      "https://fastly.jsdelivr.net/gh/$DistRepo@v$Version/dist/pokecatch-extension.zip",
      "https://github.com/$DistRepo/releases/download/v$Version/pokecatch-extension-v$Version.zip"
    )
  }

  $ZipOk = $false
  foreach ($url in $ZipUrls) {
    if (Test-Path $ZipFile) { Remove-Item $ZipFile -Force }
    try {
      Invoke-WebRequest -Uri $url -OutFile $ZipFile -TimeoutSec 25 -UseBasicParsing
      $ActualSha = (Get-FileHash -Path $ZipFile -Algorithm SHA256).Hash.ToLowerInvariant()
      if ($ActualSha -eq $ExpectedSha) {
        $ZipOk = $true
        break
      } else {
        Write-Warning "镜像摘要不匹配，尝试下一个节点..."
      }
    } catch {
      continue
    }
  }

  if (-not $ZipOk) {
    throw "安装包下载或 SHA-256 校验失败，已保留原有目录未改动。"
  }

  $StageDir = Join-Path $TmpDir "stage"
  Expand-Archive -Path $ZipFile -DestinationPath $StageDir -Force
  $StageManifest = Join-Path $StageDir "manifest.json"
  if (-not (Test-Path $StageManifest)) {
    throw "解压后缺少 manifest.json，已中止。"
  }
  $StageVer = [string](Get-Content $StageManifest -Raw -Encoding UTF8 | ConvertFrom-Json).version
  if ($StageVer -ne $Version) {
    throw "安装包内部版本（$StageVer）与目标版本（$Version）不符，已中止。"
  }

  if (Test-Path $TargetDir) {
    $ExistingItems = Get-ChildItem -Path $TargetDir -Force -ErrorAction SilentlyContinue
    if (-not (Test-Path $LocalManifest) -and $ExistingItems.Count -gt 0) {
      throw "目标目录非空且不是本扩展目录：$TargetDir（已停止以防误删你的文件）"
    }
    Get-ChildItem -Path $TargetDir -Force | Remove-Item -Recurse -Force
  } else {
    New-Item -ItemType Directory -Path $TargetDir -Force | Out-Null
  }

  Copy-Item -Path (Join-Path $StageDir "*") -Destination $TargetDir -Recurse -Force

  Write-Host ""
  if ($LocalVer) {
    Write-Host "🎉 已从 v$LocalVer 升级至 v$Version！（SHA-256 校验通过）" -ForegroundColor Green
    Write-Host "📁 扩展目录：$TargetDir"
    Write-Host "👉 打开 Chrome（chrome://extensions）或 Edge（edge://extensions），在助手卡片上点一下「刷新」即可生效（战报与设置全部保留）。"
  } else {
    Write-Host "🎉 已拉取 Poke'Catch 实时攻略助手 v$Version！（SHA-256 校验通过）" -ForegroundColor Green
    Write-Host "📁 扩展目录：$TargetDir"
    Write-Host ""
    Write-Host "👉 首次加载步骤（只需做一次）：" -ForegroundColor Yellow
    Write-Host "   1. 打开 Chrome（chrome://extensions）或 Edge（edge://extensions）"
    Write-Host "   2. 打开右上角「开发者模式」"
    Write-Host "   3. 点击「加载已解压的扩展程序」，选择目录：$TargetDir"
    Write-Host ""
    Write-Host "🔄 以后有新版本时，再次运行同一条命令并在扩展页点「刷新」即可无损升级！"
  }
} finally {
  Remove-Item -Path $TmpDir -Recurse -Force -ErrorAction SilentlyContinue
}
