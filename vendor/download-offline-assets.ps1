$ErrorActionPreference = 'Stop'
$ProgressPreference = 'SilentlyContinue'

$downloads = @(
    @{ Name = 'pdf.min.js'; Url = 'https://cdnjs.cloudflare.com/ajax/libs/pdf.js/3.11.174/pdf.min.js' },
    @{ Name = 'pdf.worker.min.js'; Url = 'https://cdnjs.cloudflare.com/ajax/libs/pdf.js/3.11.174/pdf.worker.min.js' },
    @{ Name = 'pdf-lib.min.js'; Url = 'https://cdn.jsdelivr.net/npm/pdf-lib@1.17.1/dist/pdf-lib.min.js' },
    @{ Name = 'fontkit.umd.min.js'; Url = 'https://cdn.jsdelivr.net/npm/@pdf-lib/fontkit@1.1.1/dist/fontkit.umd.min.js' },
    @{ Name = 'xlsx.full.min.js'; Url = 'https://cdn.sheetjs.com/xlsx-0.20.3/package/dist/xlsx.full.min.js' },
    @{ Name = 'bwip-js-min.js'; Url = 'https://cdn.jsdelivr.net/npm/bwip-js@4.7.0/dist/bwip-js-min.js' }
)

$licenses = @(
    @{ Name = 'pdfjs-LICENSE'; Url = 'https://cdn.jsdelivr.net/npm/pdfjs-dist@3.11.174/LICENSE' },
    @{ Name = 'pdf-lib-LICENSE.md'; Url = 'https://cdn.jsdelivr.net/npm/pdf-lib@1.17.1/LICENSE.md' },
    @{ Name = 'xlsx-LICENSE'; Url = 'https://cdn.sheetjs.com/xlsx-0.20.3/package/LICENSE' },
    @{ Name = 'bwip-js-LICENSE'; Url = 'https://cdn.jsdelivr.net/npm/bwip-js@4.7.0/LICENSE' }
)

$licenseDirectory = Join-Path $PSScriptRoot 'licenses'
New-Item -ItemType Directory -Force -Path $licenseDirectory | Out-Null

foreach ($download in $downloads) {
    Write-Host "Downloading $($download.Name)..."
    Invoke-WebRequest -UseBasicParsing -Uri $download.Url -OutFile (Join-Path $PSScriptRoot $download.Name)
}

foreach ($license in $licenses) {
    Write-Host "Downloading $($license.Name)..."
    Invoke-WebRequest -UseBasicParsing -Uri $license.Url -OutFile (Join-Path $licenseDirectory $license.Name)
}

Write-Host 'Offline libraries are ready. Keep the vendor folder beside PDF-Bulk-Studio.html.'
