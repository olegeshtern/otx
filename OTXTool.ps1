<# OTXTool - https://github.com/olegeshtern/otx #>
& {
$ErrorActionPreference = 'Stop'
$workspace = {
$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName PresentationFramework, PresentationCore, WindowsBase
if (-not ('OTX.GlassWindow' -as [type])) {
    Add-Type -Namespace OTX -Name GlassWindow -MemberDefinition @'
[DllImport("dwmapi.dll")] public static extern int DwmSetWindowAttribute(IntPtr hwnd, int attribute, ref int value, int bytes);
'@
}

$otxBase = 'https://raw.githubusercontent.com/olegeshtern/otx/main'
$dlBase = $otxBase
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12

$app = 'OTXTool'
$n = [Environment]::NewLine

if ($PSUICulture -eq "ru-RU") {
    $strings = @("Активация",
    "Скачивание",
    "Другие функции",
    "Решение проблем",
    "Информация",
    "Активация Windows 10 или 11 (в том числе LTSC) по HWID",
    "Конвертировать пробную версию Windows 10 LTSC (Evaluation) в полноценную LTSC",
    "Активация Windows Server 2025, Windows Server Standard, Windows Server Datacenter, 2022, 2019, 2016, 2012, 2012 R2, 1803, 1709",
    ("Через KM" + "S, будет активирован как %p% 2021 (более старые версии обновятся)"),
    ("Активация Office %v% путём добавления файла sppc.dll$n" + "%info%" + "Активация сработает и для Office %otherv%. Office потом автоматически конвертируется в %v%."),
    "Office 365 — всегда самая актуальная версия Office, лучше выбрать этот вариант.$n",
    "И всё-таки, я бы порекомендовал выбрать Office 365.$n",
    "Активация Office 2013 с помощью добавления файла sppc.dll",
    ("Разрешить создание автономного аккаунта Minecraft в Prism Launcher без добавления аккаунта Microsoft.$n" + "Не запускайте, если вы уже добавили аккаунт! Это действие удалит все аккаунты в лаунчере!"),
    "Премиум-аккаунт в TL, вы сможете отключить добавление рекламных серверов в его настройках",
    "Автономный аккаунт в Prism Launcher разблокирован!",
    "%p% не найден!",
    "Premium аккаунт в TL активирован! Теперь зайдите в настройки TL для отключения рекламных серверов!",
    "Ни один аккаунт не доблавен в TL!",
    "ISO образ последней версии Windows %v% с официального сайта Microsoft",
    "Онлайн-установщик Office с официального сайта Microsoft.",
    "ISO архив Office с официального сайта Microsoft. Запустите в нём setup.exe",
    " Следуйте инструкциям $app после запуска установщика.",
    "Не рекомендуется, устаревшая версия. ",
    "инструмент для записи ISO образов на флешку",
    "Не удалось получить ссылку. Открыть репозиторий OTX на GitHub?",
    "Скачанному файлу нужно будет дописать формат .iso!",
    "рекомендуется",
    'Для онлайн-установки нужно обойти гео-ограничения. Для этого: запустите exe-файл, дождитесь ошибки "Сбой установки", нажмите "Да" в этом окне. После этого перезапустите файл установщика!',
    "Узнать пароли от сохранённых Wi-Fi сетей",
    "Перед запуском убедитесь, что Wi-Fi сейчас включен",
    "Отображать расширения файлов в проводнике",
    "Установить ",
    "Для LTSC-версий Windows без установленного Microsoft Store",
    "Резервное копирование драйверов",
    'Перед переустановкой Windows лучше сделать резервную копию всех драйверов, чтобы потом не мучаться с ними после переустановки, а просто выбрать "Восстановление" здесь',
    "Восстановление драйверов",
    "Полностью удалить Microsoft Edge",
    "Удалить системные шпионские программы",
    "Удалить CompatTelRunner.exe и wsqmcons.exe",
    "Установить Spicetify",
    "Модификация приложения Spotify",
    "Обойти блокировки через hosts",
    ("Установить hosts файл из dns.malw.link.$n" + "Будут работать ChatGPT, Gemini, NotebookLM, Copilot, Spotify, Codeium, GitHub Copilot, Claude, Notion, Canva, TikTok и многое другое"),
    "Выберите директорию, куда будет сохранена резервная копия драйверов",
    "Выберите директорию с резервной копией драйверов",
    "Очистить лицензии Office16",
    ("Только для KM" + "S активации. Не очистит активацию от $app."),
    "Инструмент удаления Office",
    ("Сброс KM" + "S-активации Windows"),
    "Проверить системные файлы на целостность",
    "Через 60 секунд будет перезагрузка для проверки системного диска!",
    "Отсутствует папка Office16",
    "Проверка системы",
    "У меня другая проблема!",
    "Даже если проблема не связана с $app, всё равно напишите",
    "Папка Office16 не найдена!",
    "убираю лицензии Office16",
    "Очищаю активацию Windows",
    "Выберите путь к Telegram.exe",
    "Статья на Malw.ru",
    "Тема на Lolzteam",
    "Есть вопросы? ",
    "Написать в Telegram",
    "Написать в теме Lolzteam",
    "Написать в GitHub Issues",
    "Активировать!",
    "https://archive.org/download/windows10_ltsc_2021_ru/ru-ru_windows_10_enterprise_ltsc_2021_x64_dvd_5044a1e7.iso",
    "https://archive.org/download/windows11_ltsc_2024_ru/ru-ru_windows_11_enterprise_ltsc_2024_x64_dvd_f9af5773.iso",
    "https://archive.org/download/ru-ru_windows_server_2025_updated_march_2026_x64_dvd_8e06425a/ru-ru_windows_server_2025_updated_march_2026_x64_dvd_8e06425a.iso",
    "https://archive.org/download/ru-ru_windows_server_2022_updated_march_2026_x64_dvd_3f772967/ru-ru_windows_server_2022_updated_march_2026_x64_dvd_3f772967.iso",
    "https://archive.org/download/ru-ru_windows_server_2019_x64_dvd_e02b76ba/ru-ru_windows_server_2019_x64_dvd_e02b76ba.iso",
    "В текущей версии MalwTool нет ссылки на ISO Windows Server 2016.",
    "В текущей версии MalwTool нет ссылки на ISO Windows Server 2012 R2.",
    "https://c2rsetup.officeapps.live.com/c2r/download.aspx?ProductreleaseID=ProPlus2024Retail&platform=x64&language=ru-ru&version=O16GA",
    "https://officecdn.microsoft.com/db/492350f6-3a01-4f97-b9c0-c7c6ddf67d60/media/ru-ru/ProPlus2024Retail.img",
    "https://c2rsetup.officeapps.live.com/c2r/download.aspx?ProductreleaseID=ProPlus2021Retail&platform=x64&language=ru-ru&version=O16GA",
    "https://officecdn.microsoft.com/db/492350f6-3a01-4f97-b9c0-c7c6ddf67d60/media/ru-ru/ProPlus2021Retail.img",
    "https://c2rsetup.officeapps.live.com/c2r/download.aspx?ProductreleaseID=ProPlus2019Retail&platform=x64&language=ru-ru&version=O16GA",
    "https://officecdn.microsoft.com/db/492350f6-3a01-4f97-b9c0-c7c6ddf67d60/media/ru-ru/ProPlus2019Retail.img",
    "https://c2rsetup.officeapps.live.com/c2r/download.aspx?ProductreleaseID=ProPlusRetail&platform=x64&language=ru-ru&version=O16GA",
    "https://officecdn.microsoft.com/db/492350f6-3a01-4f97-b9c0-c7c6ddf67d60/media/ru-ru/ProPlusRetail.img",
    "https://c2rsetup.officeapps.live.com/c2r/download.aspx?ProductreleaseID=ProPlusRetail&platform=x64&language=ru-ru&version=O15GA",
    "https://officecdn.microsoft.com/db/39168d7e-077b-48e7-872c-b232c3e72675/media/ru-ru/ProfessionalRetail.img",
    "Нужно, чтобы приложение Техническая поддержка (Get Help) было установлено! Выберите Да и дождитесь завершения процесса",
    "https://archive.org/download/windows8_1_ru/Win8.1_Russian_x64.iso",
    "Теперь снова запустите установщик Office!",
    "Папка на месте!",
    "⚠!!! Сейчас нажмите Y и Enter для проверки диска!!!",
    "Microsoft Store устанавливается! Подождите пару минут, и он должен появиться в Пуске!",
    "https://officecdn.microsoft.com/db/492350f6-3a01-4f97-b9c0-c7c6ddf67d60/media/en-us/VisioPro2024Retail.img",
    "https://officecdn.microsoft.com/db/492350f6-3a01-4f97-b9c0-c7c6ddf67d60/media/en-us/ProjectPro2024Retail.img",
    "Резервная копия драйверов",
    "Восстановление драйверов",
    "Удаление CompatTelRunner.exe и wsqmcons.exe",
    "Редактирую hosts файл",
    "Скачиваю папку Office16",
    ("Активация Windows 10 или 11 (в том числе LTSC) через KM" + "S"),
    "Windows Server 2025, 2022, 2019, 2016, 2012 — серверные версии Windows",
    "Показывает расширения файлов (.exe, .docx, .jpg и т.д.) в проводнике Windows",
    "Менеджер пакетов для установки программ через командную строку",
    "Полное удаление Microsoft Edge — встроенного браузера Windows",
    "Необходимо установленное приложение Техническая поддержка (Get Help)",
    "Скачает и восстановит папку Office16 для активации через ospp.vbs",
    "Сменить DNS",
    "Сменить DNS-сервер на Google (8.8.8.8), Cloudflare (1.1.1.1) или сбросить на стандартный")
} else {
    $strings = @("Activation",
    "Download",
    "Other functions",
    "Troubleshooting",
    "Info",
    "Windows 10 or 11 (including LTSC) activation by HWID",
    "Convert evaluation version of Windows 10 LTSC to full LTSC",
    "Activation of Windows Server 2025, Windows Server Standard, Windows Server Datacenter, 2022, 2019, 2016, 2012, 2012 R2, 1803, 1709",
    ("Via KM" + "S, will be activated as %p% 2021 (older versions will be updated)"),
    ("Office %v% activation via sppc.dll file$n" + "%info%" + "The activation will also work for Office %otherv%. Office will then be automatically converted to %v%."),
    "Office 365 is always the latest version of Office, it is better to choose this option.$n",
    "Anyway, I would recommend selecting Office 365.$n",
    "Office 2013 activation via sppc.dll file.",
    ("Allow creation of an offline Minecraft account in Prism Launcher without Microsoft account.$n" + "Do not start if you have already added an account! This action will delete all accounts in the launcher!"),
    "Premium account in TL, you will be able to disable adding advertised servers in its settings",
    "Offline account in Prism Launcher unlocked!",
    "%p% not found!",
    "Premium account in TL is activated! Now open its settings to disable advertised servers!",
    "No account has been added to TL!",
    "ISO image of the latest version of Windows %v% from the official Microsoft website",
    "Office online installer from the official Microsoft website.",
    "ISO archive of Office from the official Microsoft website. Run setup.exe in it.",
    " Follow the instructions of $app after starting the installer.",
    "Not recommended, outdated version. ",
    "tool for writing ISO images to a flash drive",
    "Could not get the link. Open the OTX GitHub repository?",
    "Downloaded file needs to be appended with .iso!",
    "recommended",
    'To install online, you need to bypass geo-restrictions. To do this: run the exe-file, wait for the "Command not supported" error, click "Yes" in this window. After this, restart the installer file!',
    "Get passwords from saved Wi-Fi networks",
    "Before starting, make sure that Wi-Fi is currently enabled",
    "Show file extensions in the explorer",
    "Install ",
    "For LTSC versions of Windows without installed Microsoft Store!",
    "Backup drivers",
    ("Before reinstalling Windows, it's best to back up all drivers so you don't have to struggle with them afterward—just select " + '"restore" here.'),
    "Restore drivers",
    "Completely uninstall Microsoft Edge",
    "Delete system spy programs",
    "Delete CompatTelRunner.exe and wsqmcons.exe",
    "Install Spicetify",
    "Spotify mod",
    "Bypass geo-blocks via hosts",
    ("Install hosts file from dns.malw.link$n" + "A lot of websites will work: ChatGPT, Gemini, NotebookLM, Copilot, Spotify, Codeium, GitHub Copilot, Claude, Notion, Canva, TikTok and many others"),
    "Select directory for drivers backup",
    "Select directory with drivers backup",
    "Clear Office16 licenses",
    ("Only for KM" + "S activation, won't clear activation from $app"),
    "Office uninstall tool",
    ("Clear Windows KM" + "S-activation"),
    "Check system files for integrity",
    "In 60 seconds there will be a reboot to check the system disk!",
    "Office16 folder is missing",
    "Checking system",
    "I have another problem!",
    "Contact me, even if the problem is unrelated to $app",
    "Office16 folder not found!",
    "removing Office16 licenses",
    "Clearing Windows activation",
    "Select path to Telegram.exe",
    "Post on Malw.ru",
    "Lolzteam thread",
    "Questions? ",
    "Message in Telegram",
    "Write in Lolzteam thread",
    "Write in GitHub Issues",
    "Activate!",
    "https://archive.org/download/en-us_windows_10_iot_enterprise_ltsc_2021_x64_dvd_257ad90f_20260322/en-us_windows_10_iot_enterprise_ltsc_2021_x64_dvd_257ad90f.iso",
    "https://archive.org/download/en-us_windows_11_iot_enterprise_ltsc_2024_x64_dvd_f6b14814_202603/en-us_windows_11_iot_enterprise_ltsc_2024_x64_dvd_f6b14814.iso",
    "https://archive.org/download/en-us_windows_server_2025_updated_march_2026_x64_dvd_8e06425a/en-us_windows_server_2025_updated_march_2026_x64_dvd_8e06425a.iso",
    "https://archive.org/download/en-us_windows_server_2022_updated_march_2026_x64_dvd_3f772967/en-us_windows_server_2022_updated_march_2026_x64_dvd_3f772967.iso",
    "https://archive.org/download/en-us_windows_server_2019_x64_dvd_f9475476_202603/en-us_windows_server_2019_x64_dvd_f9475476.iso",
    "The current version of MalwTool has no Windows Server 2016 ISO link.",
    "The current version of MalwTool has no Windows Server 2012 R2 ISO link.",
    "https://c2rsetup.officeapps.live.com/c2r/download.aspx?ProductreleaseID=ProPlus2024Retail&platform=x64&language=en-us&version=O16GA",
    "https://officecdn.microsoft.com/db/492350f6-3a01-4f97-b9c0-c7c6ddf67d60/media/en-us/ProPlus2024Retail.img",
    "https://c2rsetup.officeapps.live.com/c2r/download.aspx?ProductreleaseID=ProPlus2021Retail&platform=x64&language=en-us&version=O16GA",
    "https://officecdn.microsoft.com/db/492350f6-3a01-4f97-b9c0-c7c6ddf67d60/media/en-us/ProPlus2021Retail.img",
    "https://c2rsetup.officeapps.live.com/c2r/download.aspx?ProductreleaseID=ProPlus2019Retail&platform=x64&language=en-us&version=O16GA",
    "https://officecdn.microsoft.com/db/492350f6-3a01-4f97-b9c0-c7c6ddf67d60/media/en-us/ProPlus2019Retail.img",
    "https://c2rsetup.officeapps.live.com/c2r/download.aspx?ProductreleaseID=ProPlusRetail&platform=x64&language=en-us&version=O16GA",
    "https://officecdn.microsoft.com/db/492350f6-3a01-4f97-b9c0-c7c6ddf67d60/media/en-us/ProPlusRetail.img",
    "https://c2rsetup.officeapps.live.com/c2r/download.aspx?ProductreleaseID=ProPlusRetail&platform=x64&language=en-us&version=O15GA",
    "https://officecdn.microsoft.com/db/39168d7e-077b-48e7-872c-b232c3e72675/media/en-us/ProfessionalRetail.img",
    "You will need Get Help app installed! When it opens, select Yes and wait for it to complete!",
    "https://archive.org/download/en_windows_8.1_with_update_x64_dvd_6051480_202603/en_windows_8.1_with_update_x64_dvd_6051480.iso",
    "Now start Office setup again!",
    "Folder already exists!",
    "⚠!!! Now press Y and Enter for checking disk!!!",
    "Microsoft Office is installing! Wait a few minutes, it will appear in Start!",
    "https://officecdn.microsoft.com/db/492350f6-3a01-4f97-b9c0-c7c6ddf67d60/media/en-us/VisioPro2024Retail.img",
    "https://officecdn.microsoft.com/db/492350f6-3a01-4f97-b9c0-c7c6ddf67d60/media/en-us/ProjectPro2024Retail.img",
    "Backup drivers",
    "Restore drivers",
    "Deleting CompatTelRunner.exe and wsqmcons.exe",
    "Editing hosts file",
    "Downloading Office16 folder",
    ("Activate Windows 10 or 11 (including LTSC) via KM" + "S"),
    "Windows Server 2025, 2022, 2019, 2016, 2012 — server editions of Windows",
    "Show file extensions (.exe, .docx, .jpg etc.) in Windows Explorer",
    "Package manager for installing programs via command line",
    "Completely remove Microsoft Edge — the built-in Windows browser",
    "Requires Get Help app to be installed",
    "Download and restore Office16 folder for activation via ospp.vbs",
    "Change DNS",
    "Change DNS server to Google (8.8.8.8), Cloudflare (1.1.1.1) or reset to default")
}

$gstrings = @("irm $dlBase/Activators", " | iex", "$env:ProgramFiles\Microsoft Office\root\vfs\System", "${env:ProgramFiles(x86)}\Microsoft Office\root\vfs\SystemX86")
$activators = @{"Win10" = "HWID.ps1"; "WinKM" = ("KM" + "S10.ps1"); "ConvertEvaluationToFull" = "LTSCEvaluationToFull.ps1"; "WinServer" = ("ServerKM" + "S.ps1"); "OfficeVisio" = "VisioProject.ps1"; "OfficeProject" = "VisioProject.ps1"; "MobaXterm" = "MXT.ps1"; "Office 365" = "Osppcs.ps1"; "Office 2024" = "Osppcs.ps1"; "Office 2021" = "Osppcs.ps1"; "Office 2019" = "Osppcs.ps1"; "Office 2016" = "Osppcs.ps1"; "Office 2013" = ("KM" + "S2013.ps1")}
$paths = @{"Office 365" = @($gstrings[2], $gstrings[3]); "Office 2024" = @($gstrings[2], $gstrings[3]); "Office 2021" = @($gstrings[2], $gstrings[3]); "Office 2019" = @($gstrings[2], $gstrings[3]); "Office 2016" = @($gstrings[2], $gstrings[3]); "Office 2013" = @("$env:ProgramFiles\Microsoft Office\Office15\ospp.vbs", "${env:ProgramFiles(x86)}\Microsoft Office\Office15\ospp.vbs"); "Prism Launcher" = @("$env:appdata\PrismLauncher"); "TL" = @("$env:appdata\.minecraft\TlauncherProfiles.json"); "MobaXterm" = @("${env:ProgramFiles(x86)}\Mobatek\MobaXterm\version.dat")}


$actionHelpers = {
function check_path ($paths, $prod) {
    foreach ($path in $paths) {
        if (Test-Path $path) { return $true }
    }
    $null = $mb.Invoke($strings[16].Replace('%p%', $prod))
    return $false
}

function bypass_office_geoblock {
    $result = $mb.Invoke($strings[28], $app, "YesNo", "Information")
    if ($result -eq [System.Windows.Forms.DialogResult]::Yes) {
        New-ItemProperty -Path "HKCU:\Software\Microsoft\Office\16.0\Common\ExperimentConfigs\Ecs" -Name "CountryCode" -PropertyType String -Value "std::wstring|US" -Force
        $mb.Invoke($strings[86], $app, "OK", "Information")
    }
}

function Open-WindowsDownload($version) {
    try {
        $products = Invoke-RestMethod "$otxBase/windl.json" -TimeoutSec 15 -ErrorAction Stop
        $ids = $products.$version
        $languageIndex = if ($PSUICulture -eq 'ru-RU') { 1 } else { 2 }
        $response = Invoke-RestMethod "https://api.gravesoft.dev/msdl/proxy?product_id=$($ids[0])&sku_id=$($ids[$languageIndex])" -TimeoutSec 20 -ErrorAction Stop
        $index = if ($version -eq '10') { -1 } else { 0 }
        $link = @($response.ProductDownloadOptions)[$index].Uri
        if (-not $link -or ([uri]$link).Scheme -ne 'https') { throw 'Missing download URL' }
        Start-Process $link -ErrorAction Stop
    } catch {
        if ($mb.Invoke($strings[25], $app, 'YesNo', 'Warning') -eq 'Yes') {
            Start-Process 'https://github.com/olegeshtern/otx'
        }
    }
}

}
$actions = @{
    Act = {
    $prod = $script:selectedProduct
    switch ($prod) {
        "Prism Launcher" {
            if (!(check_path $paths[$prod] $prod)) {break}
            '{"accounts": [{"entitlement": {"canPlayMinecraft": true, "ownsMinecraft": true}, "type": "MSA"}], "formatVersion": 3}' | Out-File (($paths[$prod])[0] + "\accounts.json") -Encoding ASCII
            $mb.Invoke($strings[15], $app, "OK", "Information")
        }
        "TL" {
            if (!(check_path $paths[$prod] $prod)) {break}
            $file = Get-Content -Path $paths[$prod] -Raw
            if ($file -match '"premiumAccount": false') {
                $file -replace '"premiumAccount": false', '"premiumAccount": true' | Set-Content -Path $paths[$prod]
                $mb.Invoke($strings[17], $app, "OK", "Information")
            } else { $mb.Invoke($strings[18], $app, "OK", "Warning") }
        }
        "ChangeDNS" {
            Start-Process powershell -ArgumentList @"
            `$host.UI.RawUI.WindowTitle = '$app — DNS'
            Write-Host '=== $($strings[104]) ===' -ForegroundColor Cyan
            Write-Host ''
            Write-Host '1. Google DNS (8.8.8.8 / 8.8.4.4)'
            Write-Host '2. Cloudflare DNS (1.1.1.1 / 1.0.0.1)'
            Write-Host '3. Yandex DNS (77.88.8.8 / 77.88.8.1)'
            Write-Host '4. DHCP (auto)'
            Write-Host ''
            `$choice = Read-Host 'Choose (1-4)'
            `$adapter = Get-NetAdapter | Where-Object { `$_.Status -eq 'Up' } | Select-Object -First 1
            if (!`$adapter) { Write-Host 'No active adapter!' -ForegroundColor Red; pause; exit }
            Write-Host "Adapter: `$(`$adapter.Name)" -ForegroundColor Yellow
            switch (`$choice) {
                '1' { Set-DnsClientServerAddress -InterfaceIndex `$adapter.ifIndex -ServerAddresses ('8.8.8.8','8.8.4.4'); Write-Host 'Google DNS set!' -ForegroundColor Green }
                '2' { Set-DnsClientServerAddress -InterfaceIndex `$adapter.ifIndex -ServerAddresses ('1.1.1.1','1.0.0.1'); Write-Host 'Cloudflare DNS set!' -ForegroundColor Green }
                '3' { Set-DnsClientServerAddress -InterfaceIndex `$adapter.ifIndex -ServerAddresses ('77.88.8.8','77.88.8.1'); Write-Host 'Yandex DNS set!' -ForegroundColor Green }
                '4' { Set-DnsClientServerAddress -InterfaceIndex `$adapter.ifIndex -ResetServerAddresses; Write-Host 'DNS reset to DHCP!' -ForegroundColor Green }
                default { Write-Host 'Invalid choice' -ForegroundColor Red }
            }
            ipconfig /flushdns
            pause
"@ -Verb RunAs
        }
        default {
            if ($paths[$prod] -and -not (check_path $paths[$prod] $prod)) { break }
            if ($prod -in @('WinKM', 'WinServer', 'OfficeVisio', 'OfficeProject', 'Office 2013', 'ConvertEvaluationToFull', 'MobaXterm')) {
                $url = "https://raw.githubusercontent.com/olegeshtern/otx/main/Activators/$($activators[$prod])"
                $command = "`$Product = '$prod'; [Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12; Invoke-RestMethod '$url' -ErrorAction Stop | Invoke-Expression"
                Start-Process powershell -ArgumentList "-NoProfile -Command $command" -Verb RunAs
                break
            }
            Start-Process powershell -ArgumentList ("`$Product = '$prod'; " + $gstrings[0] + "/" + $activators[$prod] + $gstrings[1]) -Verb RunAs
        }
    }
}
    DlWin10 = { Open-WindowsDownload '10' }
    DlWin11 = { Open-WindowsDownload '11' }
    DlWin10Ltsc = { Start-Process $strings[67] }
    DlWin11Ltsc = { Start-Process $strings[68] }
    DlServer2025 = { Start-Process $strings[69] }
    DlServer2022 = { Start-Process $strings[70] }
    DlServer2019 = { Start-Process $strings[71] }
    DlServer2016 = { $mb.Invoke($strings[72], $app, "OK", "Information") }
    DlServer2012 = { $mb.Invoke($strings[73], $app, "OK", "Information") }
    DlWin81 = { Start-Process $strings[85] }
    DlOffice2024Installer = { Start-Process $strings[74]; bypass_office_geoblock }
    DlOffice2024ISO = { Start-Process $strings[75] }
    DlOffice2021Installer = { Start-Process $strings[76]; bypass_office_geoblock }
    DlOffice2021ISO = { Start-Process $strings[77] }
    DlOffice2019Installer = { Start-Process $strings[78]; bypass_office_geoblock }
    DlOffice2019ISO = { Start-Process $strings[79] }
    DlOffice2016Installer = { Start-Process $strings[80]; bypass_office_geoblock }
    DlOffice2016ISO = { Start-Process $strings[81] }
    DlOffice2013Installer = { Start-Process $strings[82] }
    DlOffice2013ISO = { Start-Process $strings[83] }
    rufus = {
    try {
        $folder = New-Item -Path "$env:TEMP\$app" -ItemType Directory -Force -ErrorAction Stop
        $file = Join-Path $folder.FullName 'rufus-4.13.exe'
        $wc.DownloadFile('https://github.com/pbatard/rufus/releases/download/v4.13/rufus-4.13.exe', $file)
        Start-Process -FilePath $file -ErrorAction Stop
    } catch { $mb.Invoke($_.Exception.Message, $app, 'OK', 'Error') }
}
    DlVisio2024 = { Start-Process $strings[90] }
    DlProject2024 = { Start-Process $strings[91] }
    winwifipassman = { Start-Process powershell -ArgumentList "irm https://raw.githubusercontent.com/ImMALWARE/WinWiFiPassMan/main/WinWiFiPassMan.ps1 | Invoke-Expression" -Verb RunAs }
    explorerext = { Set-ItemProperty -Path "HKCU:\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" -Name "HideFileExt" -Value 0 -Force }
    winget = {
    Start-Process powershell -ArgumentList @"
    `$progressPreference = 'silentlyContinue'
    Install-PackageProvider -Name NuGet -Force
    Install-Module -Name Microsoft.WinGet.Client -Force -Repository PSGallery
    Repair-WinGetPackageManager
    Pause
"@ -Verb RunAs
}
    store = { Start-Process wsreset -ArgumentList "-i" -Verb RunAs -Wait; $mb.Invoke($strings[89], $app, "OK", "Information") }
    driversbackup = {
    $dialog = New-Object System.Windows.Forms.FolderBrowserDialog -Property @{ Description = $strings[44]; RootFolder = [System.Environment+SpecialFolder]::MyComputer }
    if ($dialog.ShowDialog() -eq 'OK') { Start-Process powershell -ArgumentList "`$host.UI.RawUI.WindowTitle = '$app — $($strings[92])'; pnputil /export-driver * '$($dialog.SelectedPath)'; pause" -Verb RunAs }
}
    driversrestore = {
    $dialog = New-Object System.Windows.Forms.FolderBrowserDialog -Property @{ Description = $strings[45]; RootFolder = [System.Environment+SpecialFolder]::MyComputer }
    if ($dialog.ShowDialog() -eq 'OK') { Start-Process powershell -ArgumentList "`$host.UI.RawUI.WindowTitle = '$app — $($strings[93])'; pnputil /add-driver '$($dialog.SelectedPath)\*' /subdirs /install; pause" -Verb RunAs }
}
    edgeuninstall = {
    New-Item -Force -Path "$env:temp\$app" -ItemType Directory > $null
    $wc.DownloadFile('https://raw.githubusercontent.com/AveYo/fox/eab2269a598ad9e8120cf1d598d48384071ff476/Edge_Removal.bat', "$env:temp\$app\Edge_Removal.bat")
    Set-Location $env:SystemRoot\System32
    ./cmd.exe /c start "$env:temp\$app\Edge_Removal.bat"
}
    delspyfiles = {
    Start-Process powershell -ArgumentList @"
    `$host.UI.RawUI.WindowTitle = '$app — $($strings[94])'
    cd '$env:SystemRoot\System32'
    .\takeown.exe /f CompatTelRunner.exe /a
    .\takeown.exe /f wsqmcons.exe /a
    .\icacls.exe CompatTelRunner.exe /grant Administrators:F
    .\icacls.exe wsqmcons.exe /grant Administrators:F
    Stop-Process -Name compattelrunner -Force -ErrorAction SilentlyContinue
    Stop-Process -Name wsqmcons -Force -ErrorAction SilentlyContinue
    Remove-Item CompatTelRunner.exe -Force
    Remove-Item wsqmcons.exe -Force
    pause
"@ -Verb RunAs
}
    spicetify = { Start-Process powershell -ArgumentList "irm https://raw.githubusercontent.com/spicetify/cli/main/install.ps1 | iex; pause" }
    edit_hosts = {
    Start-Process powershell -ArgumentList @"
        `$host.UI.RawUI.WindowTitle = '$app — $($strings[95])'
        `$current_hosts = Get-Content -Path 'C:\Windows\System32\drivers\etc\hosts' -Raw
        `$new_hosts = irm https://raw.githubusercontent.com/ImMALWARE/dns.malw.link/master/hosts
        `$start_marker = '### dns.malw.link: hosts file'
        `$end_marker = '### dns.malw.link: end hosts file'
        `$pattern = '(?s)' + [regex]::Escape(`$start_marker) + '.*?' + [regex]::Escape(`$end_marker)
        if (`$current_hosts -match `$pattern) {
            `$updated_hosts = [regex]::Replace(`$current_hosts, `$pattern, `$new_hosts)
        } else {
            `$updated_hosts = `$current_hosts + [Environment]::NewLine + `$new_hosts
        }
        echo `$updated_hosts
        `$updated_hosts | Out-File -Encoding utf8 -FilePath 'C:\Windows\System32\drivers\etc\hosts' -Force
        pause
"@ -Verb RunAs
}
    clear_office16 = {
    if (test-path "$env:ProgramFiles\Microsoft Office\Office16\ospp.vbs") { $path = "$env:ProgramFiles\Microsoft Office\Office16\" }
    elseIf (test-path "${env:ProgramFiles(x86)}\Microsoft Office\Office16\ospp.vbs") { $path = "${env:ProgramFiles(x86)}\Microsoft Office\Office16\" }
    else { $mb.Invoke($strings[56], $app, "OK", "Error"); return }
    Start-Process powershell -ArgumentList @"
    `$host.ui.RawUI.WindowTitle = '$app — $($strings[57])'
    cd '$path'
    while(`$true){
        `$license = (cscript ospp.vbs /dstatus) | Out-String
        `$match = `$license | Select-String -Pattern 'Last 5 characters of installed product key: (\w{5})'
        if (`$match) { `$productKey = `$match.Matches.Groups[1].Value; cscript ospp.vbs /unpkey:`$productKey }
        else { exit }
    }
"@ -Verb RunAs -Wait
    $mb.Invoke("OK", $app, "OK", "Information")
}
    office_uninstall = { Start-Process "ms-contact-support://smc-to-emerald/SARA-UninstallOffice"; $mb.Invoke($strings[84], $app, "OK", "Information") }
    office16_folder = {
    if (Test-Path "$env:ProgramFiles\Microsoft Office") {
        if (!(Test-Path "$env:ProgramFiles\Microsoft Office\Office16")) {
            New-Item -Force -Path "$env:temp\$app" -ItemType Directory > $null
            $wc.DownloadFile('https://archive.org/download/office16_202502/Office16.zip', "$env:temp\$app\Office16.zip")
            Start-Process powershell -ArgumentList "`$host.UI.RawUI.WindowTitle = '$app — $($strings[96])'; New-Item -Path '$env:ProgramFiles\Microsoft Office\Office16' -ItemType Directory; Set-Location '$env:temp\$app'; Expand-Archive .\Office16.zip -DestinationPath '$env:ProgramFiles\Microsoft Office\Office16'" -Verb RunAs -Wait
            $mb.Invoke("OK", $app, "OK", "Information")
        } else { $mb.Invoke($strings[87], $app, "OK", "Information") }
    } else { $mb.Invoke($strings[16].Replace("%p%", "Office"), $app, "OK", "Error") }
}
    clear_winkms = { Start-Process powershell -ArgumentList "`$host.UI.RawUI.WindowTitle = '$app — $($strings[58])'; Set-Location $env:SystemRoot\System32; .\slmgr /upk; .\slmgr /cpky" -Verb RunAs }
    sfc_scannow = { Start-Process powershell -ArgumentList "`$host.UI.RawUI.WindowTitle = '$app — $($strings[53])'; Set-Location $env:SystemRoot\System32; .\sfc /scannow; .\Dism /Online /Cleanup-Image /RestoreHealth; Write-Host '$($strings[88])' .\chkdsk ${(Get-WmiObject Win32_OperatingSystem).SystemDrive} /b /x; .\shutdown /r /t 60 /c '$($strings[51])'; pause" -Verb RunAs }
    github = { Start-Process "https://github.com/olegeshtern/otx" }
    getLatest = {
    $cmd = "irm $otxBase/OTXTool.ps1 | iex"
    [System.Windows.Forms.Clipboard]::SetText($cmd)
    $message = if ($PSUICulture -like 'ru*') { 'Команда запуска скопирована.' } else { 'Launch command copied.' }
    $mb.Invoke($message, $app, 'OK', 'Information')
}
}
$shellXaml = @'
<Window xmlns="http://schemas.microsoft.com/winfx/2006/xaml/presentation"
        xmlns:x="http://schemas.microsoft.com/winfx/2006/xaml"
        xmlns:shell="clr-namespace:System.Windows.Shell;assembly=PresentationFramework"
        Title="OTXTool" Width="1000" Height="700" MinWidth="460" MinHeight="340"
        WindowStyle="None" ResizeMode="CanResize" WindowStartupLocation="CenterScreen"
        Background="{DynamicResource Ground}" Foreground="{DynamicResource Ink}"
        FontFamily="Segoe UI Variable Text, Segoe UI" FontSize="14" UseLayoutRounding="True"
        TextOptions.TextFormattingMode="Display" SnapsToDevicePixels="True">
  <shell:WindowChrome.WindowChrome>
    <shell:WindowChrome CaptionHeight="46" ResizeBorderThickness="6" GlassFrameThickness="0" CornerRadius="12" UseAeroCaptionButtons="False"/>
  </shell:WindowChrome.WindowChrome>
  <Window.Resources>
    <Style x:Key="Control" TargetType="Button">
      <Setter Property="Foreground" Value="{DynamicResource Ink}"/><Setter Property="Background" Value="{DynamicResource ControlFill}"/>
      <Setter Property="BorderBrush" Value="{DynamicResource Rim}"/><Setter Property="BorderThickness" Value="1"/>
      <Setter Property="Padding" Value="12,8"/><Setter Property="MinHeight" Value="36"/><Setter Property="Cursor" Value="Hand"/>
      <Setter Property="HorizontalContentAlignment" Value="Stretch"/><Setter Property="VerticalContentAlignment" Value="Center"/>
      <Setter Property="Template"><Setter.Value><ControlTemplate TargetType="Button">
        <Grid>
          <Border Background="{TemplateBinding Background}" CornerRadius="8" BorderBrush="{TemplateBinding BorderBrush}" BorderThickness="{TemplateBinding BorderThickness}"/>
          <Border x:Name="Wash" Background="{DynamicResource Hover}" CornerRadius="8" Opacity="0"/>
          <ContentPresenter Margin="{TemplateBinding Padding}" VerticalAlignment="{TemplateBinding VerticalContentAlignment}" HorizontalAlignment="{TemplateBinding HorizontalContentAlignment}" RecognizesAccessKey="True"/>
          <Border x:Name="FocusRing" IsHitTestVisible="False" BorderBrush="{DynamicResource Accent}" CornerRadius="8" BorderThickness="2" Visibility="Hidden"/>
        </Grid>
        <ControlTemplate.Triggers>
          <Trigger Property="IsMouseOver" Value="True">
            <Trigger.EnterActions><BeginStoryboard><Storyboard>
              <DoubleAnimation Storyboard.TargetName="Wash" Storyboard.TargetProperty="Opacity" To=".65" Duration="0:0:0.16"/>
            </Storyboard></BeginStoryboard></Trigger.EnterActions>
            <Trigger.ExitActions><BeginStoryboard><Storyboard>
              <DoubleAnimation Storyboard.TargetName="Wash" Storyboard.TargetProperty="Opacity" To="0" Duration="0:0:0.16"/>
            </Storyboard></BeginStoryboard></Trigger.ExitActions>
          </Trigger>
          <Trigger Property="IsPressed" Value="True"><Setter TargetName="Wash" Property="Background" Value="{DynamicResource Selected}"/></Trigger>
          <Trigger Property="IsKeyboardFocused" Value="True"><Setter TargetName="FocusRing" Property="Visibility" Value="Visible"/></Trigger>
          <Trigger Property="IsEnabled" Value="False"><Setter Property="Opacity" Value=".55"/></Trigger>
        </ControlTemplate.Triggers>
      </ControlTemplate></Setter.Value></Setter>
    </Style>
    <Style TargetType="Button" BasedOn="{StaticResource Control}"/>
    <Style x:Key="Quiet" TargetType="Button" BasedOn="{StaticResource Control}">
      <Setter Property="Background" Value="Transparent"/><Setter Property="BorderBrush" Value="Transparent"/>
    </Style>
    <Style x:Key="Caption" TargetType="Button" BasedOn="{StaticResource Quiet}">
      <Setter Property="Width" Value="40"/><Setter Property="Height" Value="32"/><Setter Property="MinHeight" Value="32"/>
      <Setter Property="Padding" Value="10,8"/><Setter Property="HorizontalContentAlignment" Value="Center"/>
    </Style>
    <Style x:Key="Primary" TargetType="Button" BasedOn="{StaticResource Control}">
      <Setter Property="Background" Value="{DynamicResource Accent}"/><Setter Property="Foreground" Value="{DynamicResource OnAccent}"/>
      <Setter Property="FontWeight" Value="SemiBold"/><Setter Property="Padding" Value="17,9"/>
      <Setter Property="HorizontalContentAlignment" Value="Center"/>
    </Style>
  </Window.Resources>
  <Grid x:Name="Frame" Background="{DynamicResource Ground}">
    <Rectangle IsHitTestVisible="False"><Rectangle.Fill>
      <RadialGradientBrush Center=".1,.12" GradientOrigin=".1,.12" RadiusX=".78" RadiusY=".98">
        <GradientStop Color="{DynamicResource Haze}" Offset="0"/><GradientStop Color="Transparent" Offset="1"/>
      </RadialGradientBrush>
    </Rectangle.Fill></Rectangle>
    <Grid x:Name="Shell">
      <Grid.RowDefinitions><RowDefinition Height="46"/><RowDefinition/></Grid.RowDefinitions>
      <DockPanel Margin="18,3,7,3">
        <StackPanel DockPanel.Dock="Right" Orientation="Horizontal" VerticalAlignment="Center" shell:WindowChrome.IsHitTestVisibleInChrome="True">
          <Button x:Name="Theme" Style="{StaticResource Caption}"/>
          <Border Width="1" Height="15" Background="{DynamicResource Rim}" Margin="5,0"/>
          <Button x:Name="Minimize" Style="{StaticResource Caption}"/><Button x:Name="Maximize" Style="{StaticResource Caption}"/><Button x:Name="Close" Style="{StaticResource Caption}"/>
        </StackPanel>
        <StackPanel Orientation="Horizontal" VerticalAlignment="Center">
          <Path Width="25" Height="21" Stretch="Uniform" Stroke="{DynamicResource Ink}" StrokeThickness="1.7" StrokeLineJoin="Round" Data="M2,15 L9,3 22,3 15,15 Z M5,19 L18,19 25,7"/>
          <TextBlock Text="OTX" Margin="9,0,0,0" FontWeight="Bold" FontSize="17"/>
        </StackPanel>
      </DockPanel>
      <Grid Grid.Row="1" Margin="8,0,8,8">
        <Grid.ColumnDefinitions><ColumnDefinition x:Name="RailWidth" Width="200"/><ColumnDefinition/></Grid.ColumnDefinitions>
        <Grid Margin="3,0,8,0">
          <Grid.RowDefinitions><RowDefinition Height="Auto"/><RowDefinition/><RowDefinition Height="Auto"/></Grid.RowDefinitions>
          <Grid Margin="0,14,0,0">
            <StackPanel x:Name="Nav"/>
            <Border x:Name="Indicator" Width="3" Height="18" CornerRadius="2" Background="{DynamicResource Accent}" VerticalAlignment="Top" HorizontalAlignment="Left" IsHitTestVisible="False">
              <Border.RenderTransform><TranslateTransform/></Border.RenderTransform>
            </Border>
          </Grid>
          <TextBlock x:Name="RailFoot" Grid.Row="2" Text="OTXTool   /   3.0" Foreground="{DynamicResource Muted}" FontSize="12" Margin="12,10"/>
        </Grid>
        <Border Grid.Column="1" Margin="0,0,2,2" CornerRadius="16" Background="{DynamicResource Pane}" BorderBrush="{DynamicResource Rim}" BorderThickness="1">
          <Border.Effect><DropShadowEffect BlurRadius="10" ShadowDepth="2" Opacity=".10"/></Border.Effect>
        </Border>
        <Grid Grid.Column="1" Margin="1,1,3,3">
          <Grid.RowDefinitions><RowDefinition/><RowDefinition Height="Auto"/><RowDefinition Height="Auto"/></Grid.RowDefinitions>
          <ScrollViewer x:Name="Scroller" VerticalScrollBarVisibility="Auto" HorizontalScrollBarVisibility="Disabled">
            <StackPanel x:Name="PageBody" Margin="26,24,26,16">
              <TextBlock x:Name="Heading" FontSize="32" FontWeight="SemiBold" TextWrapping="Wrap" Foreground="{DynamicResource Ink}"/>
              <TextBlock x:Name="Intro" Margin="0,5,0,14" TextWrapping="Wrap" Foreground="{DynamicResource Muted}"/>
              <ContentControl x:Name="PageHost" HorizontalContentAlignment="Stretch" Focusable="False"/>
            </StackPanel>
          </ScrollViewer>
          <Border x:Name="SelectionBar" Grid.Row="1" Padding="16,10" BorderBrush="{DynamicResource Rim}" BorderThickness="0,1,0,0">
            <DockPanel><Button x:Name="Run" DockPanel.Dock="Right" Margin="8,0,0,0" Style="{StaticResource Primary}" VerticalAlignment="Center"/>
              <StackPanel VerticalAlignment="Center"><TextBlock x:Name="SelectionCaption" Foreground="{DynamicResource Muted}" FontSize="12"/>
                <TextBlock x:Name="Selection" FontWeight="SemiBold" TextWrapping="Wrap"/></StackPanel>
            </DockPanel>
          </Border>
          <Border x:Name="Notice" Grid.Row="2" Visibility="Collapsed" Background="{DynamicResource NoticeFill}" BorderBrush="{DynamicResource Rim}" BorderThickness="0,1,0,0" Padding="14,8">
            <DockPanel><Button x:Name="Dismiss" Style="{StaticResource Caption}" DockPanel.Dock="Right"/>
              <ProgressBar x:Name="Busy" Width="26" Height="4" Margin="0,0,10,0" DockPanel.Dock="Left" Visibility="Collapsed"/>
              <ScrollViewer MaxHeight="76" VerticalScrollBarVisibility="Auto"><TextBlock x:Name="NoticeText" VerticalAlignment="Center" TextWrapping="Wrap"/></ScrollViewer>
            </DockPanel>
          </Border>
        </Grid>
      </Grid>
    </Grid>
    <Grid x:Name="Question" Background="#66000000" Visibility="Collapsed">
      <Border MaxWidth="420" Margin="24" Padding="20" CornerRadius="14" VerticalAlignment="Center" Background="{DynamicResource Ground}" BorderBrush="{DynamicResource Rim}" BorderThickness="1">
        <StackPanel><TextBlock x:Name="QuestionText" TextWrapping="Wrap" FontSize="16"/>
          <StackPanel Orientation="Horizontal" HorizontalAlignment="Right" Margin="0,14,0,0"><Button x:Name="No" Margin="0,0,6,0"/><Button x:Name="Yes" Style="{StaticResource Primary}"/></StackPanel>
        </StackPanel>
      </Border>
    </Grid>
  </Grid>
</Window>
'@
if (![Windows.SystemParameters]::ClientAreaAnimation -or [Windows.SystemParameters]::HighContrast) {
    $shellXaml = $shellXaml.Replace('Duration="0:0:0.16"', 'Duration="0:0:0"')
}
$window = [Windows.Markup.XamlReader]::Parse($shellXaml)
$ui = @{}
foreach ($name in [regex]::Matches($shellXaml, 'x:Name="(\w+)"')) {
    $key = $name.Groups[1].Value
    $ui[$key] = $window.FindName($key)
}
$ru = $PSUICulture -like 'ru*'
function L([string]$r, [string]$e) { if ($ru) { $r } else { $e } }

# One SVG path per glyph, in a 24-unit view box. WPF draws the vectors at the current DPI.
[xml]$sprite = @'
<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24">
  <path id="key" d="M14 4 A6 6 0 1 1 12 15 L7 20 H3 V16 L9 10 A6 6 0 0 1 14 4 M16 8 L17 8"/>
  <path id="download" d="M12 3 V15 M7 10 L12 15 17 10 M4 16 V20 H20 V16"/>
  <path id="tools" d="M4 6 H12 M17 6 H20 M4 12 H7 M12 12 H20 M4 18 H14 M19 18 H20 M14 3 V9 M9 9 V15 M16 15 V21"/>
  <path id="repair" d="M14 3 A6 6 0 0 0 8 11 L3 16 A3 3 0 0 0 7 20 L13 14 A6 6 0 0 0 21 7 L17 10 14 7 17 3 Z"/>
  <path id="info" d="M21 12 A9 9 0 1 1 3 12 A9 9 0 1 1 21 12 M12 11 V16 M12 7 V8"/>
  <path id="theme" d="M21 12 A9 9 0 1 1 3 12 A9 9 0 1 1 21 12 M12 3 V21"/>
  <path id="min" d="M5 12 H19"/><path id="max" d="M5 5 H19 V19 H5 Z"/><path id="restore" d="M8 5 H19 V16 M5 8 H16 V19 H5 Z"/>
  <path id="close" d="M5 5 L19 19 M19 5 L5 19"/>
  <path id="disc" d="M21 12 A9 9 0 1 1 3 12 A9 9 0 1 1 21 12 M14 12 A2 2 0 1 1 10 12 A2 2 0 1 1 14 12"/>
  <path id="windows" d="M3 5 L10 4 V11 H3 Z M13 4 L21 3 V11 H13 Z M3 14 H10 V20 L3 19 Z M13 14 H21 V21 L13 20 Z"/>
  <path id="office" d="M6 3 H15 L19 7 V21 H6 Z M14 3 V8 H19 M9 12 H16 M9 16 H15"/>
  <path id="apps" d="M3 3 H10 V10 H3 Z M14 3 H21 V10 H14 Z M3 14 H10 V21 H3 Z M14 14 H21 V21 H14 Z"/>
  <path id="arrow" d="M5 12 H19 M13 6 L19 12 13 18"/>
  <path id="code" d="M8 6 L2 12 8 18 M16 6 L22 12 16 18 M14 3 L10 21"/>
  <path id="copy" d="M8 8 H20 V21 H8 Z M4 16 V3 H16"/>
  <path id="check" d="M4 12 L9 17 20 6"/>
</svg>
'@
$geometry = @{}
foreach ($glyph in $sprite.svg.path) {
    $data = [Windows.Media.Geometry]::Parse($glyph.d)
    $data.Freeze()
    $geometry[$glyph.id] = $data
}
function New-Glyph($id, $size = 18) {
    $path = [Windows.Shapes.Path]::new()
    $path.Data = $geometry[$id]
    $path.Width = $size; $path.Height = $size; $path.Stretch = 'Uniform'
    $path.StrokeThickness = 1.6; $path.StrokeLineJoin = 'Round'
    $path.StrokeStartLineCap = 'Round'; $path.StrokeEndLineCap = 'Round'
    $path.SetResourceReference([Windows.Shapes.Shape]::StrokeProperty, 'Ink')
    return $path
}
function Set-AccessibleName($control, $label) {
    [Windows.Automation.AutomationProperties]::SetName($control, $label)
}
function Set-GlyphButton($button, $icon, $label) {
    $button.Content = New-Glyph $icon 15
    $button.ToolTip = $label
    Set-AccessibleName $button $label
}
function New-Copy($label, $size = 14) {
    $text = [Windows.Controls.TextBlock]::new()
    $text.Text = $label; $text.FontSize = $size; $text.TextWrapping = 'Wrap'
    $text.VerticalAlignment = 'Center'
    return $text
}
$state = @{
    Page = -1; Product = 'Win10'; CurrentChoice = $null; Job = $null; Question = $null
    Theme = 'Dark'; ThemePath = 'HKCU:\Software\OTXTool'; Compact = $false
    Pages = @(); Nav = @(); NavLabels = @(); Grids = @(); Commands = @{}; Choices = @{}
    Messages = [Collections.Concurrent.ConcurrentQueue[object]]::new()
}
function Set-Theme($mode) {
    $colors = if ($mode -eq 'Dark') {
        @{ Ground='#FF191F25'; Ink='#FFF1F6F5'; Muted='#FFB0C0C2'; Pane='#CB273036'; Rim='#426F8286'; ControlFill='#A8344046'; Hover='#447D9D9F'; Accent='#FFA4DBCB'; OnAccent='#FF112B26'; NoticeFill='#EC303C41'; Selected='#80495F60'; ErrorInk='#FFFFB5AE'; Haze='#AC405754' }
    } else {
        @{ Ground='#FFF1F4F2'; Ink='#FF192824'; Muted='#FF47605B'; Pane='#CFFBFCFB'; Rim='#506C827D'; ControlFill='#CEFFFFFF'; Hover='#4D91ABA4'; Accent='#FF245F53'; OnAccent='#FFFFFFFF'; NoticeFill='#F1E5EFEB'; Selected='#C0D6E8E1'; ErrorInk='#FF9A2C22'; Haze='#AAC2D8D1' }
    }
    if ([Windows.SystemParameters]::HighContrast) {
        $colors.Ground = [Windows.SystemColors]::WindowColor.ToString()
        $colors.Ink = [Windows.SystemColors]::WindowTextColor.ToString()
        $colors.OnAccent = [Windows.SystemColors]::HighlightTextColor.ToString()
        $colors.Accent = [Windows.SystemColors]::HighlightColor.ToString()
        foreach ($k in 'ControlFill','Pane','NoticeFill','Selected') { $colors[$k]=$colors.Ground }
        foreach ($k in 'Rim','Muted','ErrorInk') { $colors[$k]=$colors.Ink }
        $colors.Haze='Transparent'
    }
    foreach ($entry in $colors.GetEnumerator()) {
        $color = [Windows.Media.ColorConverter]::ConvertFromString($entry.Value)
        if ($entry.Key -eq 'Haze') { $window.Resources['Haze'] = $color; continue }
        $brush = [Windows.Media.SolidColorBrush]::new($color); $brush.Freeze()
        $window.Resources[$entry.Key] = $brush
    }
    $state.Theme = $mode
    Set-GlyphButton $ui.Theme theme $(if ($mode -eq 'Dark') { L 'Светлая тема' 'Light theme' } else { L 'Тёмная тема' 'Dark theme' })
}
$pref = Get-ItemProperty $state.ThemePath -Name Theme -ErrorAction SilentlyContinue
if ($pref.Theme -in 'Light','Dark') { Set-Theme $pref.Theme }
else {
    $system = Get-ItemProperty 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Themes\Personalize' -ErrorAction SilentlyContinue
    Set-Theme $(if ($system -and $system.AppsUseLightTheme -eq 1) { 'Light' } else { 'Dark' })
}
$ui.Theme.Add_Click({
    Set-Theme $(if ($state.Theme -eq 'Dark') { 'Light' } else { 'Dark' })
    Set-Backdrop
    try {
        $null = New-Item $state.ThemePath -Force -ErrorAction Stop
        Set-ItemProperty $state.ThemePath -Name Theme -Value $state.Theme -ErrorAction Stop
    } catch { Show-Notice $_.Exception.Message 'Error' }
})
Set-GlyphButton $ui.Minimize min (L 'Свернуть' 'Minimize')
Set-GlyphButton $ui.Maximize max (L 'Развернуть' 'Maximize')
Set-GlyphButton $ui.Close close (L 'Закрыть' 'Close')
Set-GlyphButton $ui.Dismiss close (L 'Скрыть уведомление' 'Dismiss notification')
$ui.Minimize.Add_Click({ [Windows.SystemCommands]::MinimizeWindow($window) })
$ui.Maximize.Add_Click({
    if ($window.WindowState -eq 'Maximized') { [Windows.SystemCommands]::RestoreWindow($window) }
    else { [Windows.SystemCommands]::MaximizeWindow($window) }
})
$window.Add_StateChanged({
    if ($window.WindowState -eq 'Maximized') {
        $ui.Frame.Margin = [Windows.Thickness]::new(7)
        Set-GlyphButton $ui.Maximize restore (L 'Восстановить размер' 'Restore window')
    } else {
        $ui.Frame.Margin = [Windows.Thickness]::new(0)
        Set-GlyphButton $ui.Maximize max (L 'Развернуть' 'Maximize')
    }
})
$ui.Close.Add_Click({ $window.Close() })

$pageTitles = @((L 'Активация' 'Activation'), (L 'Загрузки' 'Downloads'), (L 'Инструменты' 'Tools'), (L 'Диагностика' 'Troubleshooting'), (L 'О программе' 'About'))
$intros = @(
    (L 'Выберите продукт и способ активации.' 'Choose a product and an activation method.'),
    (L 'Образы Windows и установщики Office.' 'Windows images and Office installers.'),
    (L 'Настройка Windows, драйверов и приложений.' 'Manage Windows, drivers and applications.'),
    (L 'Восстановление Office и проверка системных файлов.' 'Repair Office and check Windows system files.'),
    (L 'OTXTool для Windows' 'OTXTool for Windows')
)
$navIcons = 'key','download','tools','repair','info'
function Animate-Value($target, $property, [double]$from, [double]$to) {
    $target.BeginAnimation($property, $null)
    $target.SetValue($property, $to)
    if (![Windows.SystemParameters]::ClientAreaAnimation -or [Windows.SystemParameters]::HighContrast -or $from -eq $to) { return }
    $animation = [Windows.Media.Animation.DoubleAnimation]::new($from, $to, [Windows.Duration]::new([timespan]::FromMilliseconds(190)))
    $animation.EasingFunction = [Windows.Media.Animation.QuadraticEase]::new()
    $animation.EasingFunction.EasingMode = 'EaseOut'
    $animation.FillBehavior = 'Stop'
    $target.BeginAnimation($property, $animation)
}
function Set-Page([int]$index) {
    if ($state.Page -eq $index) { return }
    if ($state.Page -ge 0) {
        $state.Nav[$state.Page].Background = [Windows.Media.Brushes]::Transparent
        [Windows.Automation.AutomationProperties]::SetItemStatus($state.Nav[$state.Page],'')
    }
    [Windows.Automation.AutomationProperties]::SetItemStatus($state.Nav[$index],(L 'Текущий раздел' 'Current section'))
    $state.Page = $index
    $state.Nav[$index].SetResourceReference([Windows.Controls.Control]::BackgroundProperty, 'Selected')
    $ui.Heading.Text = $pageTitles[$index]; $ui.Intro.Text = $intros[$index]
    $ui.PageHost.Content = $state.Pages[$index]
    $ui.SelectionBar.Visibility = if ($index -eq 0) { 'Visible' } else { 'Collapsed' }
    $ui.Scroller.ScrollToHome()
    $translate = $ui.Indicator.RenderTransform
    Animate-Value $translate ([Windows.Media.TranslateTransform]::YProperty) $translate.Y (13 + 46 * $index)
    Animate-Value $ui.PageBody ([Windows.UIElement]::OpacityProperty) .40 1
}
for ($i=0; $i -lt $pageTitles.Count; $i++) {
    $page = [Windows.Controls.StackPanel]::new()
    $state.Pages += $page
    $button = [Windows.Controls.Button]::new(); $button.Style = $window.FindResource('Quiet')
    $button.Tag = $i; $button.Margin = [Windows.Thickness]::new(6,0,0,4); $button.Height = 42
    $button.ToolTip = $pageTitles[$i]; Set-AccessibleName $button $pageTitles[$i]
    $row = [Windows.Controls.DockPanel]::new(); $glyph = New-Glyph $navIcons[$i]
    $glyph.Margin = [Windows.Thickness]::new(0,0,10,0)
    $label = New-Copy $pageTitles[$i]
    [void]$row.Children.Add($glyph); [void]$row.Children.Add($label); $button.Content = $row
    $state.Nav += $button; $state.NavLabels += $label
    $button.Add_Click({ param($sender,$eventArgs) Set-Page $sender.Tag })
    [void]$ui.Nav.Children.Add($button)
}
function New-Group($page, $title, $glyph, $maxColumns = 3) {
    $header = [Windows.Controls.StackPanel]::new()
    $header.Orientation = 'Horizontal'; $header.Margin = [Windows.Thickness]::new(1,13,0,6)
    $icon = New-Glyph $glyph 16; $icon.Margin = [Windows.Thickness]::new(0,0,8,0)
    [void]$header.Children.Add($icon)
    $label = New-Copy $title 16; $label.FontWeight = 'SemiBold'
    [void]$header.Children.Add($label); [void]$page.Children.Add($header)
    $grid = [Windows.Controls.Primitives.UniformGrid]::new()
    $grid.Tag = $maxColumns; $grid.Columns = $maxColumns
    [void]$page.Children.Add($grid); $state.Grids += $grid
    return $grid
}
function New-Command($group, $id, $title, $hint = '') {
    $button = [Windows.Controls.Button]::new()
    $button.Content = New-Copy $title
    Set-AccessibleName $button $title
    $button.Tag = $id; $button.Margin = [Windows.Thickness]::new(0,0,6,6)
    if ($hint) { $button.ToolTip = $hint }
    [void]$group.Children.Add($button); $state.Commands[$id] = $button
    $button.Add_Click({ param($sender,$eventArgs) Invoke-UiCommand $sender.Tag })
    return $button
}
function Select-Product($id) {
    if ($state.CurrentChoice) {
        $state.CurrentChoice.SetResourceReference([Windows.Controls.Control]::BackgroundProperty,'ControlFill')
        $state.CurrentChoice.SetResourceReference([Windows.Controls.Control]::BorderBrushProperty,'Rim')
        $state.CurrentChoice.Content.Children[0].Visibility = 'Hidden'
        [Windows.Automation.AutomationProperties]::SetItemStatus($state.CurrentChoice,'')
    }
    $button = $state.Choices[$id]
    $button.SetResourceReference([Windows.Controls.Control]::BackgroundProperty,'Selected')
    $button.SetResourceReference([Windows.Controls.Control]::BorderBrushProperty,'Accent')
    $button.Content.Children[0].Visibility = 'Visible'
    [Windows.Automation.AutomationProperties]::SetItemStatus($button,(L 'Выбрано' 'Selected'))
    $state.Product = $id; $state.CurrentChoice = $button
    $ui.Selection.Text = $button.Content.Children[1].Text
    $ui.Selection.ToolTip = $button.ToolTip
}
function Add-Choice($group, $id, $title, $hint = '') {
    $button = [Windows.Controls.Button]::new()
    $button.Tag = $id; $button.Margin = [Windows.Thickness]::new(0,0,6,6)
    $row = [Windows.Controls.DockPanel]::new()
    $check = New-Glyph check 12; $check.Margin = [Windows.Thickness]::new(0,0,7,0); $check.Visibility = 'Hidden'
    [void]$row.Children.Add($check); [void]$row.Children.Add((New-Copy $title))
    $button.Content = $row; $button.ToolTip = $hint; Set-AccessibleName $button $title
    $state.Choices[$id] = $button; [void]$group.Children.Add($button)
    $button.Add_Click({ param($sender,$eventArgs) Select-Product $sender.Tag })
}

$page = $state.Pages[0]
$group = New-Group $page 'Windows' windows
Add-Choice $group 'Win10' 'Windows 10 / 11 · HWID' $strings[5]
Add-Choice $group 'WinKM' 'Windows 10 / 11 · KMS' $strings[97]
Add-Choice $group 'ConvertEvaluationToFull' 'LTSC Evaluation → LTSC' $strings[6]
Add-Choice $group 'WinServer' 'Windows Server' $strings[7]
$group = New-Group $page 'Microsoft Office' office
foreach ($version in '365','2024','2021','2019','2016','2013') {
    $product = "Office $version"
    $hint = if ($version -eq '2013') { $strings[12] } else { $strings[9].Split([Environment]::NewLine.ToCharArray())[0].Replace('%v%',$version) }
    Add-Choice $group $product $product $hint
}
Add-Choice $group OfficeVisio 'Visio 2016–2021' ($strings[8].Replace('%p%', 'Visio'))
Add-Choice $group OfficeProject 'Project 2016–2021' ($strings[8].Replace('%p%', 'Project'))
$group = New-Group $page (L 'Приложения и сеть' 'Applications and network') apps
Add-Choice $group 'Prism Launcher' 'Prism Launcher' $strings[13]
Add-Choice $group 'TL' 'TL' $strings[14]
Add-Choice $group 'MobaXterm' 'MobaXterm'
Add-Choice $group 'ChangeDNS' $strings[104] $strings[105]
$ui.Run.Content = New-Copy (L 'Выполнить' 'Run action')
$ui.SelectionCaption.Text = L 'Выбрано' 'Selection'
$state.Commands.Act = $ui.Run
$ui.Run.Add_Click({ Invoke-UiCommand 'Act' })
Select-Product Win10

$page = $state.Pages[1]
$group = New-Group $page 'Windows' windows
foreach ($item in @(
    @('DlWin11','Windows 11'), @('DlWin10','Windows 10'), @('DlWin81','Windows 8.1'),
    @('DlWin11Ltsc','Windows 11 LTSC 2024'), @('DlWin10Ltsc','Windows 10 LTSC 2021')
)) { $null = New-Command $group $item[0] $item[1] }
$group = New-Group $page 'Windows Server' disc
foreach ($year in '2025','2022','2019','2016','2012') {
    $edition = if ($year -eq '2012') { '2012 R2' } else { $year }
    $null = New-Command $group "DlServer$year" "Server $edition"
}
$group = New-Group $page 'Microsoft Office' office 2
foreach ($version in '2024','2021','2019','2016','2013') {
    $null = New-Command $group "DlOffice${version}Installer" "Office $version · $(L 'Установщик' 'Installer')" $strings[20]
    $null = New-Command $group "DlOffice${version}ISO" "Office $version · ISO" $strings[21]
}
$null = New-Command $group DlVisio2024 'Visio 2024 · ISO' $strings[21]
$null = New-Command $group DlProject2024 'Project 2024 · ISO' $strings[21]
$group = New-Group $page (L 'Запись образов' 'Write an image') download 2
$null = New-Command $group rufus Rufus $strings[24]

$page = $state.Pages[2]
$group = New-Group $page 'Windows' windows 2
foreach ($item in @(
    @('winwifipassman',29,30), @('explorerext',31,99), @('driversbackup',34,35),
    @('driversrestore',36,45), @('edgeuninstall',37,101), @('delspyfiles',38,39)
)) { $null = New-Command $group $item[0] $strings[$item[1]] $strings[$item[2]] }
$val = Get-ItemProperty 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced' -Name HideFileExt -ErrorAction SilentlyContinue
if ($val -and $val.HideFileExt -eq 0) { $state.Commands.explorerext.Visibility = 'Collapsed' }
if (!(Test-Path "$env:SystemRoot\System32\CompatTelRunner.exe") -and !(Test-Path "$env:SystemRoot\System32\wsqmcons.exe")) { $state.Commands.delspyfiles.Visibility = 'Collapsed' }
$group = New-Group $page (L 'Приложения и сеть' 'Applications and network') apps 2
$null = New-Command $group winget ($strings[32] + 'winget') $strings[100]
$null = New-Command $group store ($strings[32] + 'Microsoft Store') $strings[33]
$null = New-Command $group spicetify $strings[40] $strings[41]
$null = New-Command $group edit_hosts $strings[42] $strings[43]

$page = $state.Pages[3]
$group = New-Group $page 'Microsoft Office' office 2
$null = New-Command $group clear_office16 $strings[46] $strings[47]
$null = New-Command $group office_uninstall $strings[48] $strings[102]
$null = New-Command $group office16_folder $strings[52] $strings[103]
$group = New-Group $page 'Windows' windows 2
$null = New-Command $group clear_winkms $strings[49]
$null = New-Command $group sfc_scannow $strings[50] 'SFC · DISM · CHKDSK'
$group = New-Group $page (L 'Поддержка' 'Support') info 2
$null = New-Command $group otherproblem $strings[54] $strings[55]

$page = $state.Pages[4]
$group = New-Group $page (L 'Проект' 'Project') code 2
$null = New-Command $group github 'GitHub · olegeshtern/otx'
$group = New-Group $page (L 'Запуск из PowerShell' 'Launch from PowerShell') copy 1
$launchText = New-Copy "irm $otxBase/OTXTool.ps1 | iex"
$launchText.FontFamily = [Windows.Media.FontFamily]::new('Cascadia Mono, Consolas')
$launchText.Margin = [Windows.Thickness]::new(0,6,0,10)
[void]$group.Children.Add($launchText)
$null = New-Command $group getLatest (L 'Скопировать команду запуска' 'Copy launch command')

function Update-Layout {
    $compact = $window.ActualWidth -lt 790
    $ui.RailWidth.Width = [Windows.GridLength]::new($(if ($compact) { 64 } else { 190 }))
    $visibility = if ($compact) { 'Collapsed' } else { 'Visible' }
    foreach ($label in $state.NavLabels) { $label.Visibility = $visibility }
    $ui.RailFoot.Visibility = $visibility
    $inset = if ($compact) { 14 } else { 26 }
    $ui.PageBody.Margin = [Windows.Thickness]::new($inset,18,$inset,12)
    $available = $window.ActualWidth - $ui.RailWidth.Width.Value - 42 - (2 * $inset)
    foreach ($grid in $state.Grids) {
        $columns = [Math]::Max(1,[Math]::Min([int]$grid.Tag,[int][Math]::Floor($available / 182)))
        if ($grid.Columns -ne $columns) { $grid.Columns = $columns }
    }
}
$window.Add_SizeChanged({ Update-Layout })

# The worker owns the legacy handlers and native folder picker. It never touches WPF controls.
$workerSetup = {
    param($context, $product, $helpers)
    foreach ($entry in $context.GetEnumerator()) { Set-Variable -Name $entry.Key -Value $entry.Value }
    $script:selectedProduct = $product
    $ErrorActionPreference = 'Stop'
    Add-Type -AssemblyName System.Windows.Forms
    $wc = [Net.WebClient]::new()
    $mb = {
        param($message, $title, $buttons, $kind)
        $item = @{ Text = [string]$message; Kind = $kind; Reply = 'No'; Signal = $null }
        if ($buttons -eq 'YesNo') { $item.Signal = [Threading.ManualResetEventSlim]::new($false) }
        $messages.Enqueue($item)
        if ($item.Signal) {
            try { $item.Signal.Wait(); return $item.Reply }
            finally { $item.Signal.Dispose() }
        }
    }
    . ([scriptblock]::Create($helpers))
}
$context = @{
    app=$app; strings=$strings; paths=$paths; activators=$activators; gstrings=$gstrings
    otxBase=$otxBase; messages=$state.Messages
}
function Show-Notice($text, $kind = 'Information') {
    $ui.NoticeText.Text = $text
    $ui.NoticeText.SetResourceReference([Windows.Controls.TextBlock]::ForegroundProperty, $(if ($kind -eq 'Error') { 'ErrorInk' } else { 'Ink' }))
    if ($ui.Notice.Visibility -ne 'Visible') {
        $ui.Notice.Visibility = 'Visible'
        Animate-Value $ui.Notice ([Windows.UIElement]::OpacityProperty) .35 1
    }
    $ui.Busy.Visibility = if ($kind -eq 'Busy') { 'Visible' } else { 'Collapsed' }
    $ui.Busy.IsIndeterminate = $kind -eq 'Busy'
    $ui.Dismiss.Visibility = if ($kind -eq 'Busy') { 'Collapsed' } else { 'Visible' }
}
function Answer-Question($answer) {
    $item = $state.Question
    if (!$item) { return }
    $state.Question = $null
    $item.Reply = $answer; $item.Signal.Set()
    $ui.Question.Visibility = 'Collapsed'; $ui.Shell.IsEnabled = $true
    [void]$state.Nav[$state.Page].Focus()
}
$ui.RailFoot.Text = L 'OTXTool · утилиты Windows' 'OTXTool · Windows utilities'
$ui.Yes.Content = L 'Да' 'Yes'; $ui.No.Content = L 'Нет' 'No'
$ui.Yes.Add_Click({ Answer-Question 'Yes' }); $ui.No.Add_Click({ Answer-Question 'No' })
$ui.Dismiss.Add_Click({ $ui.Notice.Visibility = 'Collapsed' })
$window.Add_PreviewKeyDown({
    param($sender,$eventArgs)
    if ($eventArgs.Key -eq 'Escape' -and $state.Question) { Answer-Question 'No'; $eventArgs.Handled = $true }
})
function Invoke-UiCommand($id) {
    if ($id -eq 'otherproblem') { Set-Page 4; return }
    if ($state.Job) { return }
    $pipeline = $null; $space = $null
    try {
        $space = [runspacefactory]::CreateRunspace()
        $space.ApartmentState = 'STA'; $space.ThreadOptions = 'ReuseThread'; $space.Open()
        $pipeline = [powershell]::Create()
        $pipeline.Runspace = $space
        $workerScript = $workerSetup.ToString() + [Environment]::NewLine + $actions[$id].ToString()
        [void]$pipeline.AddScript($workerScript).AddArgument($context).AddArgument($state.Product).AddArgument($actionHelpers.ToString())
        $handle = $pipeline.BeginInvoke()
        $state.Job = @{ Id=$id; Pipeline=$pipeline; Space=$space; Handle=$handle; Notified=$false }
        $ui.PageHost.IsEnabled = $false; $ui.Run.IsEnabled = $false
        $name = [Windows.Automation.AutomationProperties]::GetName($state.Commands[$id])
        if ($id -eq 'Act') { $name = $ui.Selection.Text }
        Show-Notice ((L 'Выполняется' 'Running') + ' · ' + $name) 'Busy'
        $poll.Start()
    } catch {
        if ($pipeline) { $pipeline.Dispose() }
        if ($space) { $space.Dispose() }
        Show-Notice $_.Exception.Message 'Error'
    }
}
function Receive-WorkerMessages {
    $item = $null
    while ($state.Messages.TryDequeue([ref]$item)) {
        if ($item.Signal) {
            if ($state.ClosePending) { $item.Reply = 'No'; $item.Signal.Set(); continue }
            $state.Question = $item
            $ui.QuestionText.Text = $item.Text; $ui.Question.Visibility = 'Visible'
            $ui.Shell.IsEnabled = $false; [void]$ui.No.Focus()
            return
        }
        Show-Notice $item.Text $item.Kind
        $state.Job.Notified = $true
    }
}
$poll = [Windows.Threading.DispatcherTimer]::new()
$poll.Interval = [timespan]::FromMilliseconds(75)
$poll.Add_Tick({
    $job = $state.Job
    if (!$job) { $poll.Stop(); return }
    Receive-WorkerMessages
    if (!$job.Handle.IsCompleted) { return }
    $poll.Stop()
    try {
        $null = $job.Pipeline.EndInvoke($job.Handle)
        Receive-WorkerMessages
        if ($job.Pipeline.Streams.Error.Count) { throw $job.Pipeline.Streams.Error[0] }
        if ($job.Id -eq 'explorerext') { $state.Commands.explorerext.Visibility = 'Collapsed' }
        if (!$job.Notified) { Show-Notice (L 'Команда выполнена в OTX.' 'OTX finished handling the command.') }
    } catch { Show-Notice $_.Exception.GetBaseException().Message 'Error' }
    finally {
        $job.Pipeline.Dispose(); $job.Space.Dispose(); $state.Job = $null
        $ui.PageHost.IsEnabled = $true; $ui.Run.IsEnabled = $true
    }
    if ($state.ClosePending) { $window.Close() }
})
$window.Add_Closing({
    param($sender,$eventArgs)
    if ($state.Job) {
        $eventArgs.Cancel = $true; $state.ClosePending = $true
        if ($state.Question) { Answer-Question 'No' }
        if (!$state.Stopping) {
            $state.Stopping = $true
            $null = $state.Job.Pipeline.BeginStop($null,$null)
            Show-Notice (L 'Закрытие окна…' 'Closing the window…') 'Busy'
        }
    }
})

# DWM supplies the desktop blur on Windows 11. The same layout uses tinted layers elsewhere.
function Set-Backdrop {
    if (!$state.Hwnd -or [Windows.SystemParameters]::HighContrast) { return }
    try {
        $dark = [int]($state.Theme -eq 'Dark')
        [void][OTX.GlassWindow]::DwmSetWindowAttribute($state.Hwnd,20,[ref]$dark,4)
        $acrylic = 3
        if ([OTX.GlassWindow]::DwmSetWindowAttribute($state.Hwnd,38,[ref]$acrylic,4) -eq 0) {
            $chrome = [Windows.Shell.WindowChrome]::GetWindowChrome($window)
            $chrome.GlassFrameThickness = [Windows.Thickness]::new(-1)
            $window.Background = [Windows.Media.Brushes]::Transparent
            $source = [Windows.Interop.HwndSource]::FromHwnd($state.Hwnd)
            $source.CompositionTarget.BackgroundColor = [Windows.Media.Colors]::Transparent
            $rgb = $window.Resources['Ground'].Color
            $tint = [Windows.Media.Color]::FromArgb(190,$rgb.R,$rgb.G,$rgb.B)
            $ui.Frame.Background = [Windows.Media.SolidColorBrush]::new($tint)
        }
    } catch { $ui.Frame.SetResourceReference([Windows.Controls.Panel]::BackgroundProperty, 'Ground') }
}
$window.Add_SourceInitialized({
    $state.Hwnd = [Windows.Interop.WindowInteropHelper]::new($window).Handle
    Set-Backdrop
})
$work = [Windows.SystemParameters]::WorkArea
$window.MinWidth = [Math]::Min($window.MinWidth, $work.Width)
$window.MinHeight = [Math]::Min($window.MinHeight, $work.Height)
$window.Width = [Math]::Min($window.Width, $work.Width)
$window.Height = [Math]::Min($window.Height, $work.Height)
Set-Page 0
try { [void]$window.ShowDialog() }
finally { $poll.Stop() }

}

if ([Threading.Thread]::CurrentThread.GetApartmentState() -eq 'STA') {
    & $workspace
} else {
    $uiSpace = [runspacefactory]::CreateRunspace()
    $hostPipeline = [powershell]::Create()
    try {
        $uiSpace.ApartmentState = 'STA'
        $uiSpace.ThreadOptions = 'ReuseThread'
        $uiSpace.Open()
        $hostPipeline.Runspace = $uiSpace
        [void]$hostPipeline.AddScript($workspace.ToString())
        $null = $hostPipeline.Invoke()
        if ($hostPipeline.Streams.Error.Count) { throw $hostPipeline.Streams.Error[0] }
    } finally { $hostPipeline.Dispose(); $uiSpace.Dispose() }
}
}
