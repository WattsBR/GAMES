# Gera dist\GAMES-<versão>.msi. Requer os binários do WiX 3.14 (wix314-binaries.zip).
# Uso: .\installer\build.ps1 -Wix C:\caminho\do\wix
param([Parameter(Mandatory)][string]$Wix, [string]$Versao)
$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName System.Drawing
Push-Location (Split-Path $PSScriptRoot)
try {
  # A versão vem do index.html, para o instalador e a atualização automática usarem o mesmo número.
  $noApp = [regex]::Match((Get-Content index.html -Raw), "const VERSAO = '([\d.]+)'").Groups[1].Value
  if (-not $Versao) { $Versao = $noApp }
  if (-not $noApp -or $Versao -ne $noApp) { throw "Versão $Versao diferente da indicada no index.html ($noApp)" }
  New-Item -ItemType Directory -Force dist\obj | Out-Null
  $logo = [Drawing.Image]::FromFile("$PWD\assets\logo.png")
  function New-Tela($arquivo, $w, $h, $faixa, $x, $y, $lado) {
    $b = [Drawing.Bitmap]::new($w, $h, [Drawing.Imaging.PixelFormat]::Format24bppRgb)
    $g = [Drawing.Graphics]::FromImage($b)
    $g.InterpolationMode = 'HighQualityBicubic'
    $g.Clear([Drawing.Color]::White)
    $fundo = [Drawing.SolidBrush]::new([Drawing.ColorTranslator]::FromHtml('#ffffff'))
    $g.FillRectangle($fundo, 0, 0, $faixa, $h)
    $g.DrawImage($logo, $x, $y, $lado, $lado)
    $b.Save("$PWD\dist\obj\$arquivo", [Drawing.Imaging.ImageFormat]::Bmp)
    $g.Dispose(); $b.Dispose()
  }
  New-Tela 'banner.bmp' 493 58 0 437 8 42
  New-Tela 'dialog.bmp' 493 312 164 34 108 96
  $logo.Dispose()

  & "$Wix\candle.exe" -nologo "-dVersao=$Versao" -out dist\obj\games.wixobj installer\games.wxs
  if ($LASTEXITCODE) { throw 'candle falhou' }
  & "$Wix\light.exe" -nologo -spdb -cultures:pt-BR -ext WixUIExtension -ext WixUtilExtension -out "dist\GAMES-$Versao.msi" dist\obj\games.wixobj
  if ($LASTEXITCODE) { throw 'light falhou' }
  Get-FileHash "dist\GAMES-$Versao.msi" | Format-List
} finally { Pop-Location }
