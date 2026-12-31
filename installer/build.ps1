# Gera dist\GAMES-<versão>.msi. Requer os binários do WiX 3.14 (wix314-binaries.zip).
# Uso: .\installer\build.ps1 -Wix C:\caminho\do\wix
param([Parameter(Mandatory)][string]$Wix, [string]$Versao = '1.0.2')
$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName System.Drawing
Push-Location (Split-Path $PSScriptRoot)
try {
  New-Item -ItemType Directory -Force dist\obj | Out-Null
  $logo = [Drawing.Image]::FromFile("$PWD\assets\logo.png")
  function New-Tela($arquivo, $w, $h, $faixa, $x, $y, $lado) {
    $b = [Drawing.Bitmap]::new($w, $h, [Drawing.Imaging.PixelFormat]::Format24bppRgb)
    $g = [Drawing.Graphics]::FromImage($b)
    $g.InterpolationMode = 'HighQualityBicubic'
    $g.Clear([Drawing.Color]::White)
    $verde = [Drawing.SolidBrush]::new([Drawing.ColorTranslator]::FromHtml('#063d29'))
    $g.FillRectangle($verde, 0, 0, $faixa, $h)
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
