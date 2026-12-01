<# OTXTool - https://github.com/olegeshtern/otx #>
Add-Type -AssemblyName System.Windows.Forms
Add-Type -AssemblyName System.Drawing
if (-not ('OTX.NativeWindow' -as [type])) {
    Add-Type -Name NativeWindow -Namespace OTX -MemberDefinition @'
[DllImport("kernel32.dll")] public static extern IntPtr GetConsoleWindow();
[DllImport("user32.dll")] public static extern bool ShowWindow(IntPtr window, int command);
[DllImport("user32.dll")] public static extern bool DestroyIcon(IntPtr icon);
'@
}
[System.Windows.Forms.Application]::EnableVisualStyles()
$dlBase = 'https://more-off.ru/dl'
$otxBase = 'https://raw.githubusercontent.com/olegeshtern/otx/main'
$upstreamBase = 'https://raw.githubusercontent.com/ImMALWARE/MalwTool/main'
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12

$wc = New-Object net.webclient
$mb = [System.Windows.Forms.MessageBox]::Show
$app = 'OTXTool'
$n = [Environment]::NewLine
$hidden = New-Object System.Windows.Forms.Form -Property @{
    TopMost = $true
    WindowState = "Minimized"
}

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
    "Не удалось получить прямую ссылку. Открыть страницу MalwTool с резервными образами?",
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
    "The direct link is unavailable. Open the MalwTool page with alternative downloads?",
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

function check_path ($paths, $prod) {
    foreach ($path in $paths) {
        if (Test-Path $path) { return $true }
    }
    $null = $mb.Invoke($strings[16].Replace('%p%', $prod))
    return $false
}

# ===== THEME COLORS =====
$C_BG       = [System.Drawing.Color]::FromArgb(20, 20, 28)
$C_SIDEBAR  = [System.Drawing.Color]::FromArgb(26, 26, 34)
$C_CONTENT  = [System.Drawing.Color]::FromArgb(28, 28, 36)
$C_BTN      = [System.Drawing.Color]::FromArgb(48, 48, 58)
$C_BTN_BRD  = [System.Drawing.Color]::FromArgb(62, 62, 74)
$C_BTN_HOV  = [System.Drawing.Color]::FromArgb(58, 90, 170)
$C_BTN_DN   = [System.Drawing.Color]::FromArgb(48, 75, 150)
$C_ACCENT   = [System.Drawing.Color]::FromArgb(66, 133, 244)
$C_ACC_HOV  = [System.Drawing.Color]::FromArgb(86, 153, 255)
$C_FG       = [System.Drawing.Color]::FromArgb(226, 228, 236)
$C_FG_DIM   = [System.Drawing.Color]::FromArgb(130, 135, 155)
$C_BORDER   = [System.Drawing.Color]::FromArgb(42, 42, 52)
$C_SEL_BG   = [System.Drawing.Color]::FromArgb(32, 48, 80)
$C_SEL_BRD  = [System.Drawing.Color]::FromArgb(66, 133, 244)

# ===== HELPER FUNCTIONS =====
function New-Btn($text, $x, $y, $w, $h) {
    $b = New-Object System.Windows.Forms.Button -Property @{
        Text = $text; Location = [System.Drawing.Point]::new($x, $y); Size = [System.Drawing.Size]::new($w, $h)
        FlatStyle = 'Flat'; BackColor = $C_BTN; ForeColor = $C_FG; Cursor = 'Hand'
        Font = [System.Drawing.Font]::new('Segoe UI', 9)
    }
    $b.FlatAppearance.BorderColor = $C_BTN_BRD
    $b.FlatAppearance.BorderSize = 1
    $b.FlatAppearance.MouseOverBackColor = $C_BTN_HOV
    $b.FlatAppearance.MouseDownBackColor = $C_BTN_DN
    return $b
}

function New-AccBtn($text, $x, $y, $w, $h) {
    $b = New-Object System.Windows.Forms.Button -Property @{
        Text = $text; Location = [System.Drawing.Point]::new($x, $y); Size = [System.Drawing.Size]::new($w, $h)
        FlatStyle = 'Flat'; BackColor = $C_ACCENT; ForeColor = [System.Drawing.Color]::White; Cursor = 'Hand'
        Font = [System.Drawing.Font]::new('Segoe UI Semibold', 9.5)
    }
    $b.FlatAppearance.BorderColor = $C_ACCENT
    $b.FlatAppearance.BorderSize = 1
    $b.FlatAppearance.MouseOverBackColor = $C_ACC_HOV
    $b.FlatAppearance.MouseDownBackColor = $C_BTN_DN
    return $b
}

function New-Lbl($text, $x, $y, $size, $color) {
    return (New-Object System.Windows.Forms.Label -Property @{
        Text = $text; AutoSize = $true; Location = [System.Drawing.Point]::new($x, $y)
        Font = [System.Drawing.Font]::new('Segoe UI', $size); ForeColor = $color; BackColor = $C_CONTENT
    })
}

$script:selectedProduct = "Win10"
$script:toggleBtns = @()

function New-TogBtn($text, $x, $y, $w, $h, $name, $selected) {
    $b = New-Object System.Windows.Forms.Button -Property @{
        Text = "  $text"; Location = [System.Drawing.Point]::new($x, $y); Size = [System.Drawing.Size]::new($w, $h)
        FlatStyle = 'Flat'; Cursor = 'Hand'; Tag = $name; TextAlign = 'MiddleLeft'
        Font = [System.Drawing.Font]::new('Segoe UI', 9)
    }
    if ($selected) {
        $b.BackColor = $C_SEL_BG; $b.ForeColor = $C_FG
        $b.FlatAppearance.BorderColor = $C_SEL_BRD
    } else {
        $b.BackColor = $C_CONTENT; $b.ForeColor = $C_FG_DIM
        $b.FlatAppearance.BorderColor = $C_BTN_BRD
    }
    $b.FlatAppearance.BorderSize = 1
    $b.FlatAppearance.MouseOverBackColor = [System.Drawing.Color]::FromArgb(38, 50, 70)
    $b.FlatAppearance.MouseDownBackColor = $C_BTN_DN
    $b.Add_Click({
        foreach ($tb in $script:toggleBtns) {
            $tb.BackColor = $C_CONTENT; $tb.ForeColor = $C_FG_DIM
            $tb.FlatAppearance.BorderColor = $C_BTN_BRD
        }
        $this.BackColor = $C_SEL_BG; $this.ForeColor = $C_FG
        $this.FlatAppearance.BorderColor = $C_SEL_BRD
        $script:selectedProduct = $this.Tag
    })
    $script:toggleBtns += $b
    return $b
}

function New-Sep($x, $y, $w) {
    return (New-Object System.Windows.Forms.Panel -Property @{
        Location = [System.Drawing.Point]::new($x, $y); Size = [System.Drawing.Size]::new($w, 1); BackColor = $C_BORDER
    })
}

# ===== SPLASH SCREEN =====
$splash = New-Object System.Windows.Forms.Form -Property @{
    StartPosition = 'CenterScreen'; FormBorderStyle = 'None'
    ClientSize = [System.Drawing.Size]::new(340, 180); BackColor = [System.Drawing.Color]::FromArgb(14, 14, 20)
    TopMost = $true; ShowInTaskbar = $false; Opacity = 0
}
$splash.Controls.Add((New-Object System.Windows.Forms.Label -Property @{
    Text = $app; Font = [System.Drawing.Font]::new('Segoe UI', 22, [System.Drawing.FontStyle]::Bold)
    ForeColor = [System.Drawing.Color]::FromArgb(230, 232, 240); BackColor = [System.Drawing.Color]::FromArgb(14, 14, 20)
    AutoSize = $true; Location = [System.Drawing.Point]::new(105, 35)
}))
$splash.Controls.Add((New-Object System.Windows.Forms.Label -Property @{
    Text = 'v2.1'; Font = [System.Drawing.Font]::new('Segoe UI', 9)
    ForeColor = [System.Drawing.Color]::FromArgb(90, 100, 130); BackColor = [System.Drawing.Color]::FromArgb(14, 14, 20)
    AutoSize = $true; Location = [System.Drawing.Point]::new(153, 72)
}))
$splashBar = New-Object System.Windows.Forms.Panel -Property @{
    Location = [System.Drawing.Point]::new(50, 110); Size = [System.Drawing.Size]::new(0, 2)
    BackColor = [System.Drawing.Color]::FromArgb(66, 133, 244)
}
$splash.Controls.Add($splashBar)

$script:sp = 0
$stimer = New-Object System.Windows.Forms.Timer -Property @{ Interval = 8 }
$stimer.Add_Tick({
    $script:sp++
    if ($script:sp -le 12) { $splash.Opacity = [Math]::Min(1.0, $script:sp / 12.0) }
    if ($script:sp -gt 5 -and $script:sp -le 55) {
        $splashBar.Size = [System.Drawing.Size]::new([int](($script:sp - 5) * 240.0 / 50.0), 2)
    }
    if ($script:sp -gt 55 -and $script:sp -le 67) {
        $splash.Opacity = [Math]::Max(0.0, 1.0 - (($script:sp - 55) / 12.0))
    }
    if ($script:sp -gt 67) { $stimer.Stop(); $splash.Close() }
})
$splash.Add_Shown({ $stimer.Start() })
$splash.ShowDialog()
$splash.Dispose()

# ===== MAIN FORM =====
$form = New-Object System.Windows.Forms.Form -Property @{
    StartPosition = 'CenterScreen'; FormBorderStyle = 'None'
    ClientSize = [System.Drawing.Size]::new(830, 510); BackColor = $C_BG; ForeColor = $C_FG
    Font = [System.Drawing.Font]::new('Segoe UI', 9); Text = $app; Opacity = 0
}
# Title bar
$titleBar = New-Object System.Windows.Forms.Panel -Property @{
    Dock = 'Top'; Height = 34; BackColor = $C_SIDEBAR
}
$titleLbl = New-Object System.Windows.Forms.Label -Property @{
    Text = "  $app  v2.1"; Font = [System.Drawing.Font]::new('Segoe UI Semibold', 10)
    ForeColor = $C_FG; AutoSize = $true; Location = [System.Drawing.Point]::new(8, 7); BackColor = $C_SIDEBAR
}
$btnClose = New-Object System.Windows.Forms.Button -Property @{
    Text = 'X'; Size = [System.Drawing.Size]::new(40, 34); Location = [System.Drawing.Point]::new(790, 0)
    FlatStyle = 'Flat'; BackColor = $C_SIDEBAR; ForeColor = $C_FG; Font = [System.Drawing.Font]::new('Segoe UI', 9)
}
$btnClose.FlatAppearance.BorderSize = 0
$btnClose.FlatAppearance.MouseOverBackColor = [System.Drawing.Color]::FromArgb(200, 50, 50)
$btnClose.Add_Click({ $form.Close() })
$btnMini = New-Object System.Windows.Forms.Button -Property @{
    Text = '_'; Size = [System.Drawing.Size]::new(40, 34); Location = [System.Drawing.Point]::new(750, 0)
    FlatStyle = 'Flat'; BackColor = $C_SIDEBAR; ForeColor = $C_FG; Font = [System.Drawing.Font]::new('Segoe UI', 9)
}
$btnMini.FlatAppearance.BorderSize = 0
$btnMini.FlatAppearance.MouseOverBackColor = [System.Drawing.Color]::FromArgb(50, 50, 65)
$btnMini.Add_Click({ $form.WindowState = 'Minimized' })

$script:drag = $false; $script:dpt = [System.Drawing.Point]::Empty
$dD = { param($s,$e); if($e.Button -eq 'Left'){ $script:drag=$true; $script:dpt=$e.Location } }
$dM = { param($s,$e); if($script:drag){ $form.Location = [System.Drawing.Point]::new($form.Location.X+$e.X-$script:dpt.X,$form.Location.Y+$e.Y-$script:dpt.Y) } }
$dU = { $script:drag=$false }
$titleBar.Add_MouseDown($dD); $titleBar.Add_MouseMove($dM); $titleBar.Add_MouseUp($dU)
$titleLbl.Add_MouseDown($dD); $titleLbl.Add_MouseMove($dM); $titleLbl.Add_MouseUp($dU)
$titleBar.Controls.AddRange(@($titleLbl, $btnMini, $btnClose))
$form.Controls.Add($titleBar)

# Sidebar
$sidebar = New-Object System.Windows.Forms.Panel -Property @{
    Location = [System.Drawing.Point]::new(0, 34); Size = [System.Drawing.Size]::new(160, 476); BackColor = $C_SIDEBAR
}
$form.Controls.Add((New-Object System.Windows.Forms.Panel -Property @{
    Location = [System.Drawing.Point]::new(160, 34); Size = [System.Drawing.Size]::new(1, 476); BackColor = $C_BORDER
}))

# Content area
$content = New-Object System.Windows.Forms.Panel -Property @{
    Location = [System.Drawing.Point]::new(161, 34); Size = [System.Drawing.Size]::new(669, 476); BackColor = $C_CONTENT
}
$form.Controls.Add($content)
$form.Controls.Add($sidebar)

# Pages
$pages = @{}; $pageNames = @($strings[0], $strings[1], $strings[2], $strings[3], $strings[4])
foreach ($pn in $pageNames) {
    $pg = New-Object System.Windows.Forms.Panel -Property @{
        Dock = 'Fill'; BackColor = $C_CONTENT; Visible = $false; AutoScroll = $true
    }
    $pages[$pn] = $pg; $content.Controls.Add($pg)
}
$pages[$pageNames[0]].Visible = $true

$tooltip = New-Object System.Windows.Forms.ToolTip -Property @{
    AutoPopDelay = 5000; InitialDelay = 5; ReshowDelay = 100; ShowAlways = $true
}

# Sidebar nav
$navBtns = @(); $navInds = @()
for ($i = 0; $i -lt 5; $i++) {
    $yy = 16 + ($i * 48)
    $ind = New-Object System.Windows.Forms.Panel -Property @{
        Location = [System.Drawing.Point]::new(0, $yy); Size = [System.Drawing.Size]::new(3, 38)
        BackColor = $(if ($i -eq 0) { $C_ACCENT } else { $C_SIDEBAR })
    }
    $nb = New-Object System.Windows.Forms.Button -Property @{
        Text = $pageNames[$i]; Size = [System.Drawing.Size]::new(154, 38); Location = [System.Drawing.Point]::new(4, $yy)
        FlatStyle = 'Flat'; BackColor = $(if ($i -eq 0) { [System.Drawing.Color]::FromArgb(36, 36, 48) } else { $C_SIDEBAR })
        ForeColor = $(if ($i -eq 0) { $C_FG } else { $C_FG_DIM }); TextAlign = 'MiddleLeft'; Cursor = 'Hand'
        Font = [System.Drawing.Font]::new('Segoe UI', 9.5); Tag = $i
    }
    $nb.FlatAppearance.BorderSize = 0
    $nb.FlatAppearance.MouseOverBackColor = [System.Drawing.Color]::FromArgb(40, 40, 52)
    $nb.FlatAppearance.MouseDownBackColor = [System.Drawing.Color]::FromArgb(50, 50, 65)
    $nb.Add_Click({
        $ci = $this.Tag
        for ($j = 0; $j -lt 5; $j++) {
            $navInds[$j].BackColor = $C_SIDEBAR
            $navBtns[$j].BackColor = $C_SIDEBAR
            $navBtns[$j].ForeColor = $C_FG_DIM
            $pages[$pageNames[$j]].Visible = $false
        }
        $navInds[$ci].BackColor = $C_ACCENT
        $navBtns[$ci].BackColor = [System.Drawing.Color]::FromArgb(36, 36, 48)
        $navBtns[$ci].ForeColor = $C_FG
        $pages[$pageNames[$ci]].Visible = $true
    })
    $navInds += $ind; $navBtns += $nb
    $sidebar.Controls.AddRange(@($ind, $nb))
}

# ===== ACTIVATION PAGE =====
$ap = $pages[$pageNames[0]]
$ap.Controls.Add((New-Lbl "Windows" 16 10 10.5 $C_FG))
$ap.Controls.Add((New-Lbl "Office" 236 10 10.5 $C_FG))
$ap.Controls.Add((New-Lbl "Games / Other" 446 10 10.5 $C_FG))

$ActWin10 = New-TogBtn "Windows 10/11 (HWID)" 16 36 205 28 "Win10" $true
$tooltip.SetToolTip($ActWin10, $strings[5])
$ActWinKM = New-TogBtn ("Windows 10/11 (KM" + "S)") 16 68 205 28 "WinKM" $false
$tooltip.SetToolTip($ActWinKM, $strings[97])
$ConvertEvaluationToFull = New-TogBtn "LTSC Evaluation -> LTSC" 16 100 205 28 "ConvertEvaluationToFull" $false
$tooltip.SetToolTip($ConvertEvaluationToFull, $strings[6])
$ActWinServer = New-TogBtn "Win Server 2025/2022/2019" 16 132 205 28 "WinServer" $false
$tooltip.SetToolTip($ActWinServer, $strings[7])
$ActVisio = New-TogBtn "Visio 2016/2019/2021" 16 164 205 28 "OfficeVisio" $false
$tooltip.SetToolTip($ActVisio, $strings[8].Replace("%p%", "Visio"))
$ActProject = New-TogBtn "Project 2016/2019/2021" 16 196 205 28 "OfficeProject" $false
$tooltip.SetToolTip($ActProject, $strings[8].Replace("%p%", "Project"))

$ActOffice365 = New-TogBtn "Office 365" 236 36 195 28 "Office 365" $false
$tooltip.SetToolTip($ActOffice365, $strings[9].Replace("%v%", "365").Replace("%info%", $strings[10]).Replace("%otherv%", "2016, 2019, 2021, 2024"))
$ActOffice2024 = New-TogBtn "Office 2024" 236 68 195 28 "Office 2024" $false
$tooltip.SetToolTip($ActOffice2024, $strings[9].Replace("%v%", "2024").Replace("%info%", $strings[11]).Replace("%otherv%", "2016, 2019, 2021"))
$ActOffice2021 = New-TogBtn "Office 2021" 236 100 195 28 "Office 2021" $false
$tooltip.SetToolTip($ActOffice2021, $strings[9].Replace("%v%", "2021").Replace("%info%", "").Replace("%otherv%", "2016, 2019, 2024"))
$ActOffice2019 = New-TogBtn "Office 2019" 236 132 195 28 "Office 2019" $false
$tooltip.SetToolTip($ActOffice2019, $strings[9].Replace("%v%", "2019").Replace("%info%", "").Replace("%otherv%", "2016, 2021, 2024"))
$ActOffice2016 = New-TogBtn "Office 2016" 236 164 195 28 "Office 2016" $false
$tooltip.SetToolTip($ActOffice2016, $strings[9].Replace("%v%", "2016").Replace("%info%", "").Replace("%otherv%", "2019, 2021, 2024"))
$ActOffice2013 = New-TogBtn "Office 2013" 236 196 195 28 "Office 2013" $false
$tooltip.SetToolTip($ActOffice2013, $strings[12])

$ActPrismLauncher = New-TogBtn "Prism Launcher" 446 36 195 28 "Prism Launcher" $false
$tooltip.SetToolTip($ActPrismLauncher, $strings[13])
$ActTL = New-TogBtn "TL" 446 68 195 28 "TL" $false
$tooltip.SetToolTip($ActTL, $strings[14])
$ActMXT = New-TogBtn "MobaXterm" 446 100 195 28 "MobaXterm" $false
$ActDNS = New-TogBtn $strings[104] 446 132 195 28 "ChangeDNS" $false
$tooltip.SetToolTip($ActDNS, $strings[105])

$ap.Controls.Add((New-Sep 16 236 625))
$Act = New-AccBtn $strings[66] 16 250 200 36
$Act.Add_Click({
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
                $revision = '28773de2f5f95d70d714715491f77b7a3283d961'
                $url = "https://raw.githubusercontent.com/ImMALWARE/MalwTool/$revision/Activators/$($activators[$prod])"
                $command = "`$Product = '$prod'; [Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12; Invoke-RestMethod '$url' -ErrorAction Stop | Invoke-Expression"
                Start-Process powershell -ArgumentList "-NoProfile -Command $command" -Verb RunAs
                break
            }
            Start-Process powershell -ArgumentList ("`$Product = '$prod'; " + $gstrings[0] + "/" + $activators[$prod] + $gstrings[1]) -Verb RunAs
        }
    }
})

@($ActWin10,$ActWinKM,$ConvertEvaluationToFull,$ActWinServer,$ActVisio,$ActProject,$ActOffice365,$ActOffice2024,$ActOffice2021,$ActOffice2019,$ActOffice2016,$ActOffice2013,$ActPrismLauncher,$ActTL,$ActMXT,$ActDNS,$Act) | ForEach-Object { $ap.Controls.Add($_) }

# ===== DOWNLOADS PAGE =====
$dp = $pages[$pageNames[1]]
$dp.Controls.Add((New-Lbl "Windows" 16 10 10.5 $C_FG))
$dp.Controls.Add((New-Lbl "Windows Server" 240 10 10.5 $C_FG))
$dp.Controls.Add((New-Lbl "Office" 420 10 10.5 $C_FG))

$DlWin10 = New-Btn "Windows 10" 16 38 130 30
$DlWin10Ltsc = New-Btn "Win 10 LTSC 2021 ($($strings[27]))" 16 72 220 30
$DlWin11 = New-Btn "Windows 11" 16 106 130 30
$DlWin11Ltsc = New-Btn "Win 11 LTSC 2024" 16 140 160 30
$DlWin81 = New-Btn "Windows 8.1" 16 174 130 30

$DlServer2025 = New-Btn "Win Server 2025" 240 38 166 30
$DlServer2022 = New-Btn "Win Server 2022" 240 72 166 30
$DlServer2019 = New-Btn "Win Server 2019" 240 106 166 30
$DlServer2016 = New-Btn "Win Server 2016" 240 140 166 30
$DlServer2012 = New-Btn "Win Server 2012" 240 174 166 30

$offVers = @("Office 2024:", "Office 2021:", "Office 2019:", "Office 2016:", "Office 2013:")
$oy = 38
for ($i = 0; $i -lt $offVers.Count; $i++) {
    $dp.Controls.Add((New-Lbl $offVers[$i] 420 ($oy + 5) 8.5 $C_FG_DIM))
    $oy += 34
}
$DlOffice2024Installer = New-Btn "Online" 515 38 70 28; $DlOffice2024ISO = New-Btn "ISO" 591 38 60 28
$DlOffice2021Installer = New-Btn "Online" 515 72 70 28; $DlOffice2021ISO = New-Btn "ISO" 591 72 60 28
$DlOffice2019Installer = New-Btn "Online" 515 106 70 28; $DlOffice2019ISO = New-Btn "ISO" 591 106 60 28
$DlOffice2016Installer = New-Btn "Online" 515 140 70 28; $DlOffice2016ISO = New-Btn "ISO" 591 140 60 28
$DlOffice2013Installer = New-Btn "Online" 515 174 70 28; $DlOffice2013ISO = New-Btn "ISO" 591 174 60 28

$dp.Controls.Add((New-Sep 16 214 635))
$rufus = New-Btn "Rufus" 16 228 100 32
$DlVisio2024 = New-Btn "Visio 2024 ISO" 420 228 115 32
$DlProject2024 = New-Btn "Project 2024 ISO" 542 228 110 32

@($DlWin10,$DlWin10Ltsc,$DlWin11,$DlWin11Ltsc,$DlWin81,$DlServer2025,$DlServer2022,$DlServer2019,$DlServer2016,$DlServer2012,$DlOffice2024Installer,$DlOffice2024ISO,$DlOffice2021Installer,$DlOffice2021ISO,$DlOffice2019Installer,$DlOffice2019ISO,$DlOffice2016Installer,$DlOffice2016ISO,$DlOffice2013Installer,$DlOffice2013ISO,$rufus,$DlVisio2024,$DlProject2024) | ForEach-Object { $dp.Controls.Add($_) }

$tooltip.SetToolTip($DlWin10, $strings[19].Replace("%v%", "10"))
$tooltip.SetToolTip($DlWin10Ltsc, $strings[19].Replace("%v%", "10 LTSC 2021"))
$tooltip.SetToolTip($DlWin11, $strings[19].Replace("%v%", "11"))
$tooltip.SetToolTip($DlWin11Ltsc, $strings[19].Replace("%v%", "11 LTSC 2024"))
$tooltip.SetToolTip($DlWin81, $strings[19].Replace("%v%", "8.1"))
$tooltip.SetToolTip($DlServer2025, $strings[98])
$tooltip.SetToolTip($DlServer2022, $strings[98])
$tooltip.SetToolTip($DlServer2019, $strings[98])
$tooltip.SetToolTip($DlServer2016, $strings[98])
$tooltip.SetToolTip($DlServer2012, $strings[98])
$tooltip.SetToolTip($rufus, $strings[24])
$tooltip.SetToolTip($DlOffice2024Installer, $strings[20] + $strings[22])
$tooltip.SetToolTip($DlOffice2024ISO, $strings[21])
$tooltip.SetToolTip($DlOffice2021Installer, $strings[20] + $strings[22])
$tooltip.SetToolTip($DlOffice2021ISO, $strings[21])
$tooltip.SetToolTip($DlOffice2019Installer, $strings[20] + $strings[22])
$tooltip.SetToolTip($DlOffice2019ISO, $strings[21])
$tooltip.SetToolTip($DlOffice2016Installer, $strings[20] + $strings[22])
$tooltip.SetToolTip($DlOffice2016ISO, $strings[21])
$tooltip.SetToolTip($DlOffice2013Installer, $strings[23] + $strings[20])
$tooltip.SetToolTip($DlOffice2013ISO, $strings[23] + $strings[21])
$tooltip.SetToolTip($DlVisio2024, $strings[21])
$tooltip.SetToolTip($DlProject2024, $strings[21])

function bypass_office_geoblock {
    $result = $mb.Invoke($hidden, $strings[28], $app, "YesNo", "Information")
    if ($result -eq [System.Windows.Forms.DialogResult]::Yes) {
        New-ItemProperty -Path "HKCU:\Software\Microsoft\Office\16.0\Common\ExperimentConfigs\Ecs" -Name "CountryCode" -PropertyType String -Value "std::wstring|US" -Force
        $mb.Invoke($strings[86], $app, "OK", "Information")
    }
}

function Open-WindowsDownload($version) {
    try {
        $products = Invoke-RestMethod "$upstreamBase/windl.json" -TimeoutSec 15 -ErrorAction Stop
        $ids = $products.$version
        $languageIndex = if ($PSUICulture -eq 'ru-RU') { 1 } else { 2 }
        $response = Invoke-RestMethod "https://api.gravesoft.dev/msdl/proxy?product_id=$($ids[0])&sku_id=$($ids[$languageIndex])" -TimeoutSec 20 -ErrorAction Stop
        $index = if ($version -eq '10') { -1 } else { 0 }
        $link = @($response.ProductDownloadOptions)[$index].Uri
        if (-not $link -or ([uri]$link).Scheme -ne 'https') { throw 'Missing download URL' }
        Start-Process $link -ErrorAction Stop
    } catch {
        if ($mb.Invoke($strings[25], $app, 'YesNo', 'Warning') -eq 'Yes') {
            Start-Process 'https://malw.link/apps/malwtool'
        }
    }
}

$DlWin10.Add_Click({ Open-WindowsDownload '10' })
$DlWin11.Add_Click({ Open-WindowsDownload '11' })
$DlWin10Ltsc.Add_Click({ Start-Process $strings[67] })
$DlWin11Ltsc.Add_Click({ Start-Process $strings[68] })
$DlServer2025.Add_Click({ Start-Process $strings[69] })
$DlServer2022.Add_Click({ Start-Process $strings[70] })
$DlServer2019.Add_Click({ Start-Process $strings[71] })
$DlServer2016.Add_Click({ $mb.Invoke($strings[72], $app, "OK", "Information") })
$DlServer2012.Add_Click({ $mb.Invoke($strings[73], $app, "OK", "Information") })
$DlWin81.Add_Click({ Start-Process $strings[85] })
$DlOffice2024Installer.Add_Click({ Start-Process $strings[74]; bypass_office_geoblock })
$DlOffice2024ISO.Add_Click({ Start-Process $strings[75] })
$DlOffice2021Installer.Add_Click({ Start-Process $strings[76]; bypass_office_geoblock })
$DlOffice2021ISO.Add_Click({ Start-Process $strings[77] })
$DlOffice2019Installer.Add_Click({ Start-Process $strings[78]; bypass_office_geoblock })
$DlOffice2019ISO.Add_Click({ Start-Process $strings[79] })
$DlOffice2016Installer.Add_Click({ Start-Process $strings[80]; bypass_office_geoblock })
$DlOffice2016ISO.Add_Click({ Start-Process $strings[81] })
$DlOffice2013Installer.Add_Click({ Start-Process $strings[82] })
$DlOffice2013ISO.Add_Click({ Start-Process $strings[83] })
$rufus.Add_Click({
    try {
        $folder = New-Item -Path "$env:TEMP\$app" -ItemType Directory -Force -ErrorAction Stop
        $file = Join-Path $folder.FullName 'rufus-4.13.exe'
        $wc.DownloadFile('https://github.com/pbatard/rufus/releases/download/v4.13/rufus-4.13.exe', $file)
        Start-Process -FilePath $file -ErrorAction Stop
    } catch { $mb.Invoke($_.Exception.Message, $app, 'OK', 'Error') }
})
$DlVisio2024.Add_Click({ Start-Process $strings[90] })
$DlProject2024.Add_Click({ Start-Process $strings[91] })

# ===== FUNCTIONS PAGE =====
$fp = $pages[$pageNames[2]]
$fp.Controls.Add((New-Lbl "System" 16 10 10.5 $C_FG))

$winwifipassman = New-Btn $strings[29] 16 38 260 30
$tooltip.SetToolTip($winwifipassman, $strings[30])
$explorerext = New-Btn $strings[31] 284 38 270 30
$tooltip.SetToolTip($explorerext, $strings[99])
$winget = New-Btn ($strings[32] + "winget") 16 74 135 30
$tooltip.SetToolTip($winget, $strings[100])
$store = New-Btn ($strings[32] + "Microsoft Store") 159 74 195 30
$tooltip.SetToolTip($store, $strings[33])
$driversbackup = New-Btn $strings[34] 16 110 220 30
$tooltip.SetToolTip($driversbackup, $strings[35])
$driversrestore = New-Btn $strings[36] 244 110 180 30
$tooltip.SetToolTip($driversrestore, $strings[35])
$edgeuninstall = New-Btn $strings[37] 16 146 260 30
$tooltip.SetToolTip($edgeuninstall, $strings[101])
$delspyfiles = New-Btn $strings[38] 284 146 330 30
$tooltip.SetToolTip($delspyfiles, $strings[39])

$fp.Controls.Add((New-Sep 16 186 600))
$fp.Controls.Add((New-Lbl "Software" 16 196 10.5 $C_FG))

$spicetify = New-Btn $strings[40] 16 224 160 30
$tooltip.SetToolTip($spicetify, $strings[41])
$edit_hosts = New-Btn $strings[42] 184 224 220 30
$tooltip.SetToolTip($edit_hosts, $strings[43])

@($winwifipassman, $winget, $store, $driversbackup, $driversrestore, $edgeuninstall, $spicetify, $edit_hosts) | ForEach-Object { $fp.Controls.Add($_) }
$val = Get-ItemProperty -Path "HKCU:\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" -Name "HideFileExt" -ErrorAction SilentlyContinue
if (!$val -or $val.HideFileExt -ne 0) { $fp.Controls.Add($explorerext) }
if ((Test-Path "$env:SystemRoot\System32\CompatTelRunner.exe") -or (Test-Path "$env:SystemRoot\System32\wsqmcons.exe")) { $fp.Controls.Add($delspyfiles) }

$winwifipassman.Add_Click({ Start-Process powershell -ArgumentList "irm https://raw.githubusercontent.com/ImMALWARE/WinWiFiPassMan/main/WinWiFiPassMan.ps1 | Invoke-Expression" -Verb RunAs })
$explorerext.Add_Click({ Set-ItemProperty -Path "HKCU:\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" -Name "HideFileExt" -Value 0 -Force; $explorerext.Visible = $false })
$winget.Add_Click({
    Start-Process powershell -ArgumentList @"
    `$progressPreference = 'silentlyContinue'
    Install-PackageProvider -Name NuGet -Force
    Install-Module -Name Microsoft.WinGet.Client -Force -Repository PSGallery
    Repair-WinGetPackageManager
    Pause
"@ -Verb RunAs
})
$store.Add_Click({ Start-Process wsreset -ArgumentList "-i" -Verb RunAs -Wait; $mb.Invoke($strings[89], $app, "OK", "Information") })
$driversbackup.Add_Click({
    $dialog = New-Object System.Windows.Forms.FolderBrowserDialog -Property @{ Description = $strings[44]; RootFolder = [System.Environment+SpecialFolder]::MyComputer }
    if ($dialog.ShowDialog() -eq 'OK') { Start-Process powershell -ArgumentList "`$host.UI.RawUI.WindowTitle = '$app — $($strings[92])'; pnputil /export-driver * '$($dialog.SelectedPath)'; pause" -Verb RunAs }
})
$driversrestore.Add_Click({
    $dialog = New-Object System.Windows.Forms.FolderBrowserDialog -Property @{ Description = $strings[45]; RootFolder = [System.Environment+SpecialFolder]::MyComputer }
    if ($dialog.ShowDialog() -eq 'OK') { Start-Process powershell -ArgumentList "`$host.UI.RawUI.WindowTitle = '$app — $($strings[93])'; pnputil /add-driver '$($dialog.SelectedPath)\*' /subdirs /install; pause" -Verb RunAs }
})
$edgeuninstall.Add_Click({
    New-Item -Path "$env:temp\$app" -ItemType Directory > $null
    $wc.DownloadFile('https://raw.githubusercontent.com/AveYo/fox/eab2269a598ad9e8120cf1d598d48384071ff476/Edge_Removal.bat', "$env:temp\$app\Edge_Removal.bat")
    Set-Location $env:SystemRoot\System32
    ./cmd.exe /c start "$env:temp\$app\Edge_Removal.bat"
})
$delspyfiles.Add_Click({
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
})
$spicetify.Add_Click({ Start-Process powershell -ArgumentList "irm https://raw.githubusercontent.com/spicetify/cli/main/install.ps1 | iex; pause" })
$edit_hosts.Add_Click({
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
})

# ===== TROUBLESHOOTING PAGE =====
$pp = $pages[$pageNames[3]]
$pp.Controls.Add((New-Lbl "Office" 16 10 10.5 $C_FG))

$images = @{
    oimg   = @{url = 'https://i.imgur.com/8L2KS9a.png'; y = 38}
    winimg = @{url = 'https://i.imgur.com/sYPcWTh.png'; y = 118}
}
$troubleshootingPictures = foreach ($image in $images.Values) {
    $picture = New-Object System.Windows.Forms.PictureBox -Property @{
        Location = [System.Drawing.Point]::new(16, $image.y); Size = [System.Drawing.Size]::new(34, 38)
        Tag = $image.url; InitialImage = $null; ErrorImage = $null
    }
    $pp.Controls.Add($picture)
    $picture
}

$clear_office16 = New-Btn $strings[46] 58 38 180 30
$tooltip.SetToolTip($clear_office16, $strings[47])
$office_uninstall = New-Btn $strings[48] 246 38 180 30
$tooltip.SetToolTip($office_uninstall, $strings[102])
$office16_folder = New-Btn $strings[52] 434 38 180 30
$tooltip.SetToolTip($office16_folder, $strings[103])

$pp.Controls.Add((New-Sep 16 82 600))
$pp.Controls.Add((New-Lbl "Windows" 16 92 10.5 $C_FG))

$clear_winkms = New-Btn $strings[49] 58 118 200 30
$sfc_scannow = New-Btn $strings[50] 266 118 340 30
$tooltip.SetToolTip($sfc_scannow, "sfc /scannow, DISM /Online /Cleanup-Image /RestoreHealth, chkdsk /b /x")

$pp.Controls.Add((New-Sep 16 164 600))
$otherproblem = New-Btn $strings[54] 16 180 200 32
$tooltip.SetToolTip($otherproblem, $strings[55])

@($clear_office16, $office_uninstall, $office16_folder, $clear_winkms, $sfc_scannow, $otherproblem) | ForEach-Object { $pp.Controls.Add($_) }

$clear_office16.Add_Click({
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
})
$office_uninstall.Add_Click({ Start-Process "ms-contact-support://smc-to-emerald/SARA-UninstallOffice"; $mb.Invoke($hidden, $strings[84], $app, "OK", "Information") })
$office16_folder.Add_Click({
    if (Test-Path "$env:ProgramFiles\Microsoft Office") {
        if (!(Test-Path "$env:ProgramFiles\Microsoft Office\Office16")) {
            New-Item -Path "$env:temp\$app" -ItemType Directory > $null
            $wc.DownloadFile('https://archive.org/download/office16_202502/Office16.zip', "$env:temp\$app\Office16.zip")
            Start-Process powershell -ArgumentList "`$host.UI.RawUI.WindowTitle = '$app — $($strings[96])'; New-Item -Path '$env:ProgramFiles\Microsoft Office\Office16' -ItemType Directory; Set-Location '$env:temp\$app'; Expand-Archive .\Office16.zip -DestinationPath '$env:ProgramFiles\Microsoft Office\Office16'" -Verb RunAs -Wait
            $mb.Invoke("OK", $app, "OK", "Information")
        } else { $mb.Invoke($strings[87], $app, "OK", "Information") }
    } else { $mb.Invoke($strings[16].Replace("%p%", "Office"), $app, "OK", "Error") }
})
$clear_winkms.Add_Click({ Start-Process powershell -ArgumentList "`$host.UI.RawUI.WindowTitle = '$app — $($strings[58])'; Set-Location $env:SystemRoot\System32; .\slmgr /upk; .\slmgr /cpky" -Verb RunAs })
$sfc_scannow.Add_Click({ Start-Process powershell -ArgumentList "`$host.UI.RawUI.WindowTitle = '$app — $($strings[53])'; Set-Location $env:SystemRoot\System32; .\sfc /scannow; .\Dism /Online /Cleanup-Image /RestoreHealth; Write-Host '$($strings[88])' .\chkdsk ${(Get-WmiObject Win32_OperatingSystem).SystemDrive} /b /x; .\shutdown /r /t 60 /c '$($strings[51])'; pause" -Verb RunAs })
$otherproblem.Add_Click({
    for ($j = 0; $j -lt 5; $j++) { $navInds[$j].BackColor = $C_SIDEBAR; $navBtns[$j].BackColor = $C_SIDEBAR; $navBtns[$j].ForeColor = $C_FG_DIM; $pages[$pageNames[$j]].Visible = $false }
    $navInds[4].BackColor = $C_ACCENT; $navBtns[4].BackColor = [System.Drawing.Color]::FromArgb(36,36,48); $navBtns[4].ForeColor = $C_FG; $pages[$pageNames[4]].Visible = $true
})

# ===== INFO PAGE =====
$ip = $pages[$pageNames[4]]
$otxlogo = New-Object System.Windows.Forms.PictureBox -Property @{
    Location = [System.Drawing.Point]::new(16, 16); Size = [System.Drawing.Size]::new(48, 48)
    SizeMode = 'Zoom'; InitialImage = $null; ErrorImage = $null
}
$otxlogo.Add_LoadCompleted({
    param($sender, $eventArgs)
    if ($eventArgs.Error -or $eventArgs.Cancelled -or -not $sender.Image) { return }
    $bitmap = [System.Drawing.Bitmap]::new($sender.Image, 32, 32)
    try {
        $handle = $bitmap.GetHicon()
        try { $form.Icon = [System.Drawing.Icon]::FromHandle($handle).Clone() }
        finally { [void][OTX.NativeWindow]::DestroyIcon($handle) }
    } finally { $bitmap.Dispose() }
})
$ip.Controls.Add($otxlogo)

$ip.Controls.Add((New-Lbl "$app  v2.1" 76 20 14 $C_FG))
$ip.Controls.Add((New-Lbl "Windows activation & utility toolkit" 76 48 9 $C_FG_DIM))
$ip.Controls.Add((New-Sep 16 78 400))

$github = New-AccBtn "GitHub" 16 94 150 34
$github.Add_Click({ Start-Process "https://github.com/olegeshtern/otx" })
$getLatest = New-Btn "Get latest OTXTool" 176 94 220 34
$getLatest.Add_Click({
    $cmd = "irm $otxBase/OTXTool.ps1 | iex"
    [System.Windows.Forms.Clipboard]::SetText($cmd)
    $mb.Invoke("Copied to clipboard:`n`n$cmd`n`nPaste in PowerShell.", $app, "OK", "Information")
})
$ip.Controls.Add($github); $ip.Controls.Add($getLatest)
$ip.Controls.Add((New-Lbl ($strings[62]) 16 148 10 $C_FG))

# ===== SHOW FORM WITH FADE-IN =====
$fadeTimer = New-Object System.Windows.Forms.Timer -Property @{ Interval = 12 }
$fadeTimer.Add_Tick({
    $form.Opacity = [Math]::Min(1.0, $form.Opacity + 0.08)
    if ($form.Opacity -ge 1.0) { $form.Opacity = 1.0; $fadeTimer.Stop() }
})
$form.Add_Shown({
    $fadeTimer.Start()
    $otxlogo.LoadAsync("$otxBase/222222.png")
    foreach ($picture in $troubleshootingPictures) { $picture.LoadAsync($picture.Tag) }
})
$consoleHandle = [OTX.NativeWindow]::GetConsoleWindow()
$consoleWasVisible = [OTX.NativeWindow]::ShowWindow($consoleHandle, 0)
try { [void]$form.ShowDialog() }
finally {
    if ($consoleWasVisible) { [void][OTX.NativeWindow]::ShowWindow($consoleHandle, 5) }
    $fadeTimer.Dispose()
    $stimer.Dispose()
    $form.Dispose()
    $hidden.Dispose()
    $wc.Dispose()
}
