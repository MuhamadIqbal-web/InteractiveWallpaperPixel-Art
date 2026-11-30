# Rapikan Desktop: bikin folder bergaya + (opsional) pindahkan file lepas ke folder.
# Skrip ini TIDAK menghapus apa pun. Pemindahan file dicatat dan bisa diurungkan.
param([switch]$Undo)

$ErrorActionPreference = 'Stop'
$root    = Split-Path -Parent $PSScriptRoot
$desktop = [Environment]::GetFolderPath('Desktop')
$data    = Join-Path $env:LOCALAPPDATA 'DeskPegboard'
$iconDst = Join-Path $data 'icons'
$logFile = Join-Path $data 'pemindahan-log.csv'
New-Item -ItemType Directory -Force -Path $data | Out-Null

# ---------- URUNGKAN ----------
if ($Undo) {
    if (-not (Test-Path $logFile)) { Write-Host 'Tidak ada catatan pemindahan untuk diurungkan.'; return }
    $rows = Import-Csv $logFile
    $ok = 0; $skip = 0
    foreach ($r in $rows) {
        if ((Test-Path -LiteralPath $r.Dari) -and -not (Test-Path -LiteralPath $r.Ke)) {
            Move-Item -LiteralPath $r.Dari -Destination $r.Ke
            $ok++
        } else { $skip++ }
    }
    Remove-Item -LiteralPath $logFile -Force
    Write-Host ("Dikembalikan: {0} file. Dilewati: {1}." -f $ok, $skip)
    return
}

# ---------- 1. siapkan ikon ----------
New-Item -ItemType Directory -Force -Path $iconDst | Out-Null
Copy-Item -Path (Join-Path $root 'icons\*.ico') -Destination $iconDst -Force

$folders = @('Kuliah', 'Kerja', 'Proyek', 'Dokumen', 'Media', 'Arsip')

function Set-FolderIcon([string]$folder, [string]$ico) {
    $ini = Join-Path $folder 'desktop.ini'
    if (Test-Path -LiteralPath $ini) { (Get-Item -LiteralPath $ini -Force).Attributes = 'Normal' }
    $content = "[.ShellClassInfo]`r`nIconResource=$ico,0`r`n"
    [System.IO.File]::WriteAllText($ini, $content, [System.Text.Encoding]::Unicode)
    (Get-Item -LiteralPath $ini -Force).Attributes = 'Hidden,System'
    $f = Get-Item -LiteralPath $folder -Force
    $f.Attributes = $f.Attributes -bor [System.IO.FileAttributes]::ReadOnly
}

Write-Host ''
Write-Host "Desktop: $desktop"
Write-Host ''
foreach ($name in $folders) {
    $path = Join-Path $desktop $name
    if (-not (Test-Path -LiteralPath $path)) {
        New-Item -ItemType Directory -Path $path | Out-Null
        Write-Host "  [baru]  $name"
    } else {
        Write-Host "  [ada]   $name (isinya tidak diubah)"
    }
    Set-FolderIcon $path (Join-Path $iconDst "$name.ico")
}

# ---------- 2. rapikan file lepas (opsional) ----------
$map = @{
    'Dokumen' = @('.pdf', '.doc', '.docx', '.xls', '.xlsx', '.ppt', '.pptx', '.txt', '.csv', '.odt', '.md', '.rtf')
    'Media'   = @('.jpg', '.jpeg', '.png', '.gif', '.webp', '.svg', '.psd', '.mp4', '.mkv', '.mov', '.avi', '.mp3', '.wav')
    'Arsip'   = @('.zip', '.rar', '.7z', '.tar', '.gz', '.iso', '.exe', '.msi')
}
$plan = @()
Get-ChildItem -LiteralPath $desktop -File -Force | ForEach-Object {
    if ($_.Attributes -band ([System.IO.FileAttributes]::Hidden -bor [System.IO.FileAttributes]::System)) { return }
    $ext = $_.Extension.ToLower()
    foreach ($k in $map.Keys) {
        if ($map[$k] -contains $ext) {
            $plan += [pscustomobject]@{ File = $_; Folder = $k }
            break
        }
    }
}

Write-Host ''
if ($plan.Count -eq 0) {
    Write-Host 'Tidak ada file lepas di Desktop yang perlu dirapikan.'
} else {
    Write-Host ("Ditemukan {0} file lepas yang bisa dimasukkan ke folder:" -f $plan.Count)
    $plan | Select-Object -First 15 | ForEach-Object { Write-Host ("  {0}  ->  {1}" -f $_.File.Name, $_.Folder) }
    if ($plan.Count -gt 15) { Write-Host ("  ...dan {0} lainnya" -f ($plan.Count - 15)) }
    Write-Host 'Shortcut (.lnk) dan file lain tidak disentuh.'
    $ans = Read-Host 'Pindahkan file-file ini? (y/N)'
    if ($ans -match '^(y|Y)') {
        $log = @()
        foreach ($p in $plan) {
            $dst = Join-Path (Join-Path $desktop $p.Folder) $p.File.Name
            if (Test-Path -LiteralPath $dst) { Write-Host "  dilewati (nama sudah ada): $($p.File.Name)"; continue }
            Move-Item -LiteralPath $p.File.FullName -Destination $dst
            $log += [pscustomobject]@{ Dari = $dst; Ke = $p.File.FullName }
        }
        if ($log.Count -gt 0) {
            $log | Export-Csv -Path $logFile -NoTypeInformation -Encoding UTF8
            Write-Host ("Selesai: {0} file dipindahkan. Mau dibalikin? Jalankan Urungkan-Rapikan.bat" -f $log.Count)
        }
    } else {
        Write-Host 'Oke, file tidak dipindahkan.'
    }
}

# ---------- 3. segarkan ikon ----------
try { & ie4uinit.exe -show } catch { }

Write-Host ''
Write-Host 'Selesai. Kalau ikon folder belum berubah: klik desktop lalu tekan F5, atau restart Windows Explorer.'
Write-Host ''
Write-Host 'LANGKAH MANUAL (sekali saja):'
Write-Host '  1. Klik kanan desktop > View > matikan "Auto arrange icons".'
Write-Host '  2. Setelah wallpaper terpasang, seret 6 folder tadi ke panel FOLDER di wallpaper.'
