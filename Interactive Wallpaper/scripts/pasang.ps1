# Pasang wallpaper pegboard + sambungkan Google Calendar lewat alamat iCal rahasia.
# Alamat iCal hanya disimpan di komputermu sendiri (LOCALAPPDATA\DeskPegboard).
param([switch]$Refresh)

$ErrorActionPreference = 'Stop'
try { [Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12 } catch { }

$root   = Split-Path -Parent $PSScriptRoot
$data   = Join-Path $env:LOCALAPPDATA 'DeskPegboard'
$dest   = Join-Path $data 'wallpaper'
$cfg    = Join-Path $data 'calendar-url.txt'
$jsFile = Join-Path $dest 'calendar-data.js'
New-Item -ItemType Directory -Force -Path $dest | Out-Null

# ---------- 1. salin wallpaper ke lokasi tetap ----------
Copy-Item -Path (Join-Path $root 'wallpaper\index.html') -Destination $dest -Force
if (-not (Test-Path -LiteralPath $jsFile)) {
    Copy-Item -Path (Join-Path $root 'wallpaper\calendar-data.js') -Destination $dest -Force
}

# ---------- 2. kalender ----------
$url = $null
if (Test-Path -LiteralPath $cfg) { $url = (Get-Content -LiteralPath $cfg -Raw).Trim() }

if ($Refresh) {
    if (-not $url) { Write-Host 'Belum ada alamat kalender tersimpan. Jalankan 2-Pasang-Wallpaper.bat dulu.'; return }
} else {
    Write-Host ''
    Write-Host 'SAMBUNG GOOGLE CALENDAR (boleh dilewati)'
    Write-Host '  Cara ambil alamatnya: Google Calendar di browser > Setelan (ikon gerigi) >'
    Write-Host '  pilih kalendermu di kiri > "Integrasikan kalender" > salin'
    Write-Host '  "Alamat rahasia dalam format iCal". Jangan dibagikan ke siapa pun.'
    Write-Host ''
    if ($url) {
        $same = Read-Host 'Alamat kalender lama masih tersimpan. Pakai lagi? (Enter = ya, ketik n untuk ganti)'
        if ($same -match '^(n|N)') { $url = $null }
    }
    if (-not $url) {
        $url = (Read-Host 'Tempel alamat iCal di sini (kosongkan untuk lewati)').Trim()
    }
}

if ($url) {
    if ($url -match '^webcal://') { $url = $url -replace '^webcal://', 'https://' }
    if ($url -notmatch '^https://') {
        Write-Host 'Alamat harus diawali https:// . Kalender dilewati.'
        $url = $null
    }
}

if ($url) {
    try {
        Write-Host 'Mengunduh kalender...'
        $tmp = Join-Path $env:TEMP 'deskpegboard-cal.ics'
        Invoke-WebRequest -Uri $url -UseBasicParsing -OutFile $tmp -TimeoutSec 60
        $text = [System.IO.File]::ReadAllText($tmp, [System.Text.Encoding]::UTF8)
        Remove-Item -LiteralPath $tmp -Force -ErrorAction SilentlyContinue
        if ($text -notmatch 'BEGIN:VCALENDAR') { throw 'Isinya bukan data kalender iCal.' }
        $json = $text | ConvertTo-Json -Compress
        $js = "// Diisi otomatis oleh pasang.ps1`r`nwindow.ICS_TEXT = $json;`r`n"
        [System.IO.File]::WriteAllText($jsFile, $js, (New-Object System.Text.UTF8Encoding($false)))
        [System.IO.File]::WriteAllText($cfg, $url, (New-Object System.Text.UTF8Encoding($false)))
        $count = ([regex]::Matches($text, 'BEGIN:VEVENT')).Count
        Write-Host ("Kalender tersambung ({0} acara terbaca)." -f $count)
    } catch {
        Write-Host ('Gagal mengambil kalender: ' + $_.Exception.Message)
        Write-Host 'Periksa alamatnya dan koneksi internet, lalu jalankan skrip ini lagi.'
    }
}

if ($Refresh) {
    Write-Host 'Selesai. Wallpaper akan membaca data baru saat dimuat ulang (di Lively: klik kanan wallpaper > Reload).'
    return
}

# ---------- 3. petunjuk Lively ----------
$index   = Join-Path $dest 'index.html'
$fileUrl = ([Uri]$index).AbsoluteUri
try { Set-Clipboard -Value $fileUrl; $clip = 'Alamat di bawah sudah disalin ke clipboard.' } catch { $clip = '' }

Write-Host ''
Write-Host '=============================================================='
Write-Host ' WALLPAPER SIAP. Tinggal pasang di Lively Wallpaper:'
Write-Host '=============================================================='
Write-Host ' 1. Buka Lively Wallpaper (unduh gratis dari lively wallpaper / Microsoft Store).'
Write-Host ' 2. Klik tombol + (Add Wallpaper) > "Enter URL".'
Write-Host ' 3. Tempel alamat ini, lalu OK:'
Write-Host ''
Write-Host "      $fileUrl"
Write-Host ''
Write-Host ("      (atau path biasa: {0})" -f $index)
Write-Host "      $clip"
Write-Host ''
Write-Host ' 4. Supaya timer, to-do, dan jurnal bisa diklik / diketik, buka pengaturan'
Write-Host '    Lively > Wallpaper > Input, lalu pilih Mouse + Keyboard.'
Write-Host ''
Write-Host ' Update agenda kapan saja: jalankan 3-Update-Kalender.bat.'
Write-Host ' Jangan hapus folder: ' $dest
