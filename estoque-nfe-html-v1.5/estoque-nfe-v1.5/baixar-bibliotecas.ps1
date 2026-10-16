$ErrorActionPreference = 'Stop'
function Download($url, $path) { $dir = Split-Path $path -Parent; New-Item -ItemType Directory -Force -Path $dir | Out-Null; Write-Host "Baixando $url"; Invoke-WebRequest -Uri $url -OutFile $path }
# PDF.js 3.11.174
Download 'https://cdnjs.cloudflare.com/ajax/libs/pdf.js/3.11.174/pdf.min.js' 'libs/pdfjs/pdf.min.js'
Download 'https://cdnjs.cloudflare.com/ajax/libs/pdf.js/3.11.174/pdf.worker.min.js' 'libs/pdfjs/pdf.worker.min.js'
# Tesseract.js 5.1.1 browser bundle and worker
Download 'https://cdn.jsdelivr.net/npm/tesseract.js@5.1.1/dist/tesseract.min.js' 'libs/tesseract/tesseract.min.js'
Download 'https://cdn.jsdelivr.net/npm/tesseract.js@5.1.1/dist/worker.min.js' 'libs/tesseract/worker.min.js'
# Core assets required by Tesseract.js 5.1.1
$core = 'https://cdn.jsdelivr.net/npm/tesseract.js-core@5.1.1'
foreach ($f in @('tesseract-core.wasm.js','tesseract-core-simd.wasm.js','tesseract-core-lstm.wasm.js','tesseract-core-simd-lstm.wasm.js','tesseract-core.wasm','tesseract-core-simd.wasm','tesseract-core-lstm.wasm','tesseract-core-simd-lstm.wasm')) { Download "$core/$f" "libs/tesseract/core/$f" }
Download 'https://tessdata.projectnaptha.com/4.0.0/por.traineddata.gz' 'libs/tesseract/tessdata/por.traineddata.gz'
Write-Host 'Concluído. Mantenha a estrutura de pastas libs/ ao publicar.'
