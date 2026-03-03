<# OTXTool - https://github.com/olegeshtern/otx #>
Add-Type -AssemblyName System.Windows.Forms
Add-Type -AssemblyName System.Drawing
Add-Type -Name Window -Namespace Console -MemberDefinition '[DllImport("Kernel32.dll")]public static extern IntPtr GetConsoleWindow();[DllImport("user32.dll")]public static extern bool ShowWindow(IntPtr hWnd, Int32 nCmdShow);'
[void][Console.Window]::ShowWindow([Console.Window]::GetConsoleWindow(), 0)
[System.Windows.Forms.Application]::EnableVisualStyles()
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12

Add-Type @"
using System;
using System.Drawing;
using System.Drawing.Drawing2D;
using System.Windows.Forms;
using System.Runtime.InteropServices;

public class RoundPanel : Panel
{
    public int Radius { get; set; } = 12;
    public Color BorderColor { get; set; } = Color.FromArgb(60, 60, 60);
    public int BorderWidth { get; set; } = 1;

    protected override void OnPaint(PaintEventArgs e)
    {
        base.OnPaint(e);
        e.Graphics.SmoothingMode = SmoothingMode.AntiAlias;
        var rect = new Rectangle(0, 0, Width - 1, Height - 1);
        using (var path = GetRoundedRect(rect, Radius))
        {
            using (var brush = new SolidBrush(BackColor))
                e.Graphics.FillPath(brush, path);
            using (var pen = new Pen(BorderColor, BorderWidth))
                e.Graphics.DrawPath(pen, path);
        }
    }

    private GraphicsPath GetRoundedRect(Rectangle rect, int radius)
    {
        var path = new GraphicsPath();
        int d = radius * 2;
        path.AddArc(rect.X, rect.Y, d, d, 180, 90);
        path.AddArc(rect.Right - d, rect.Y, d, d, 270, 90);
        path.AddArc(rect.Right - d, rect.Bottom - d, d, d, 0, 90);
        path.AddArc(rect.X, rect.Bottom - d, d, d, 90, 90);
        path.CloseFigure();
        return path;
    }
}

public class ModernButton : Button
{
    public int Radius { get; set; } = 8;
    private bool _hovering = false;
    public Color HoverColor { get; set; } = Color.FromArgb(70, 130, 240);
    public Color NormalColor { get; set; } = Color.FromArgb(55, 55, 60);
    public Color PressColor { get; set; } = Color.FromArgb(50, 100, 200);
    public Color AccentBorderColor { get; set; } = Color.FromArgb(80, 80, 85);

    public ModernButton()
    {
        FlatStyle = FlatStyle.Flat;
        FlatAppearance.BorderSize = 0;
        BackColor = NormalColor;
        ForeColor = Color.FromArgb(230, 230, 230);
        Cursor = Cursors.Hand;
        Font = new Font("Segoe UI", 9f, FontStyle.Regular);
    }

    protected override void OnPaint(PaintEventArgs e)
    {
        e.Graphics.SmoothingMode = SmoothingMode.AntiAlias;
        var rect = new Rectangle(0, 0, Width - 1, Height - 1);
        using (var path = GetRoundedRect(rect, Radius))
        {
            Color bg = _hovering ? HoverColor : NormalColor;
            using (var brush = new SolidBrush(bg))
                e.Graphics.FillPath(brush, path);
            using (var pen = new Pen(AccentBorderColor, 1))
                e.Graphics.DrawPath(pen, path);
        }
        TextRenderer.DrawText(e.Graphics, Text, Font, ClientRectangle, ForeColor,
            TextFormatFlags.HorizontalCenter | TextFormatFlags.VerticalCenter);
    }

    protected override void OnMouseEnter(EventArgs e) { _hovering = true; Invalidate(); base.OnMouseEnter(e); }
    protected override void OnMouseLeave(EventArgs e) { _hovering = false; Invalidate(); base.OnMouseLeave(e); }

    private GraphicsPath GetRoundedRect(Rectangle rect, int radius)
    {
        var path = new GraphicsPath();
        int d = radius * 2;
        path.AddArc(rect.X, rect.Y, d, d, 180, 90);
        path.AddArc(rect.Right - d, rect.Y, d, d, 270, 90);
        path.AddArc(rect.Right - d, rect.Bottom - d, d, d, 0, 90);
        path.AddArc(rect.X, rect.Bottom - d, d, d, 90, 90);
        path.CloseFigure();
        return path;
    }
}

public class AccentButton : ModernButton
{
    public AccentButton()
    {
        NormalColor = Color.FromArgb(60, 120, 216);
        HoverColor = Color.FromArgb(80, 140, 240);
        PressColor = Color.FromArgb(50, 100, 200);
        AccentBorderColor = Color.FromArgb(90, 150, 255);
        ForeColor = Color.White;
        Font = new Font("Segoe UI", 9.5f, FontStyle.Bold);
    }
}

public class ModernRadio : RadioButton
{
    public ModernRadio()
    {
        FlatStyle = FlatStyle.Flat;
        ForeColor = Color.FromArgb(210, 210, 215);
        BackColor = Color.FromArgb(30, 30, 34);
        Font = new Font("Segoe UI", 9f);
        Cursor = Cursors.Hand;
    }
}

public class GlowLabel : Label
{
    public GlowLabel()
    {
        ForeColor = Color.FromArgb(180, 180, 190);
        BackColor = Color.Transparent;
        Font = new Font("Segoe UI", 9f);
    }
}

public class SideNav : Panel
{
    public int SelectedIndex { get; set; } = 0;
    public Color SelectedColor { get; set; } = Color.FromArgb(60, 120, 216);
    public Color ItemHoverColor { get; set; } = Color.FromArgb(45, 45, 50);
}

public class FadeTimer
{
    public static void FadeIn(Form form, int duration = 300)
    {
        form.Opacity = 0;
        var timer = new Timer();
        timer.Interval = 15;
        double step = (double)timer.Interval / duration;
        timer.Tick += (s, e) =>
        {
            form.Opacity += step;
            if (form.Opacity >= 1.0)
            {
                form.Opacity = 1.0;
                timer.Stop();
                timer.Dispose();
            }
        };
        timer.Start();
    }
}
"@ -ReferencedAssemblies System.Windows.Forms, System.Drawing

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
    "Не удалось получить ссылку для загрузки! Попробовать снова?",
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
    ("Установить hosts файл из dns.malw.link.$n" + "Будут работать ChatGPT, Gemini, NotebookLM, Copilot, Spotify, Codeium, GitHub Copilot, Claude, Notion, Canva, TikTok и многое другое$n" + "Подробнее на info.dns.malw.link"),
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
    "https://drive.massgrave.dev/ru-ru_windows_10_enterprise_ltsc_2021_x64_dvd_5044a1e7.iso",
    "https://drive.massgrave.dev/ru-ru_windows_11_enterprise_ltsc_2024_x64_dvd_f9af5773.iso",
    "https://oemsoc.download.prss.microsoft.com/dbazure/X23-81967_26100.1742.240906-0331.ge_release_svc_refresh_SERVER_OEMRET_x64FRE_ru-ru.iso_0400d135-3d94-49a2-8627-8f1a8cb316bf?t=27afd6c5-3c63-4984-8139-b9c239276cb4&P1=102817441539&P2=601&P3=2&P4=K6P6PaBziMqVvDg7AgCqTBprjEMuo%2bmjluaix%2b9TaUldONUCc3PtGs30Rvmn3IKMuSZ7kcmGydK%2bmz38quTSTCyGmjPdKm6bLG%2f2m13pTKsdD1zp%2flccTbTkwvIN%2fdhU8qzwet9V56is8W7o7IykKbczeFlJ1yQV7xq6OCpOzudqomW5fUsUO0%2fRx%2b78zkGgyrHlxIQlX9bAC5Fr069%2byhr5OiXWk9R%2fzEj93%2bEfBrZMTFz1M%2fzf6UKw6tYjOjdSJkNKk%2bhjnAyC%2bcqCj2OKrw6yhEJ6vtXbNJomDZzfUBqMM%2f1uoRabPzPv5Adp3XEJ5DIzdBU%2foyhPbj0qcCzfPg%3d%3d",
    "https://drive.massgrave.dev/ru-ru_windows_server_2022_updated_nov_2024_x64_dvd_4e34897c.iso",
    "https://drive.massgrave.dev/ru-ru_windows_server_2019_x64_dvd_e02b76ba.iso",
    "https://drive.massgrave.dev/ru_windows_server_2016_vl_x64_dvd_11636694.iso",
    "https://drive.massgrave.dev/ru_windows_server_2012_r2_vl_with_update_x64_dvd_6052827.iso",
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
    "https://drive.massgrave.dev/ru_windows_8.1_pro_vl_with_update_x64_dvd_6050899.iso",
    "Теперь снова запустите установщик Office!",
    "Папка на месте!",
    "⚠!!! Сейчас нажмите Y и Enter для проверки диска!!!",
    "Microsoft Store устанавливается! Подождите пару минут, и он должен появиться в Пуске!",
    "https://officecdn.microsoft.com/db/492350f6-3a01-4f97-b9c0-c7c6ddf67d60/media/ru-ru/VisioPro2024Retail.img",
    "https://officecdn.microsoft.com/db/492350f6-3a01-4f97-b9c0-c7c6ddf67d60/media/ru-ru/ProjectPro2024Retail.img",
    "Резервная копия драйверов",
    "Восстановление драйверов",
    "Удаление CompatTelRunner.exe и wsqmcons.exe",
    "Редактирую hosts файл",
    "Скачиваю папку Office16",
    ("Активация Windows 10 или 11 (в том числе LTSC) через KM" + "S"))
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
    "Failed to get a download link! Try again?",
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
    ("This is for russians only! Install hosts file from dns.malw.link$n" + "A lot of websites will work: ChatGPT, Gemini, NotebookLM, Copilot, Spotify, Codeium, GitHub Copilot, Claude, Notion, Canva, TikTok an many others$n" + "See more at info.dns.malw.link"),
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
    "https://drive.massgrave.dev/en-us_windows_10_iot_enterprise_ltsc_2021_x64_dvd_257ad90f.iso",
    "https://drive.massgrave.dev/en-us_windows_11_iot_enterprise_ltsc_2024_x64_dvd_f6b14814.iso",
    "https://oemsoc.download.prss.microsoft.com/dbazure/X23-81958_26100.1742.240906-0331.ge_release_svc_refresh_SERVER_OEMRET_x64FRE_en-us.iso_909fa35d-ba98-407d-9fef-8df76f75e133?t=34b8db0f-439b-497c-86ce-ec7ceb898bb7&P1=102816956391&P2=601&P3=2&P4=pG1WoVpBKlyWcmfj%2bt1gYgkTsP4At28ch8mG7vIQm%2fT4elz5v2ZQ3eKAN8%2fFjb1yaa4npBaABURtnI8YmrDv8p0VJmYpLCIUQ0FHEFR4IFiPgtvzwAAI8oNdiEl%2b2uM7MN8Gaju8BvIVgHRl%2fRxq0HFgrFoEGmvHZU4jY0RFsYAaHliUinDUzdVfT0IPwyWqNUJXZTSfguyphv8XZx8OQsBy3zwBp7tNHsKl36ZO2JdZK%2fyPY7QTpAr5ccazUPEa40ALhYRBJXxlQb1F0OeO7kHhW7DKK5D4Wpt5WbpjFn8MqcZBX3%2fQI6WAwzDSKIck7jYL7bYdl2ufoMRrFZrxxw%3d%3d",
    "https://drive.massgrave.dev/en-us_windows_server_2022_updated_nov_2024_x64_dvd_4e34897c.iso",
    "https://drive.massgrave.dev/en-us_windows_server_2019_x64_dvd_f9475476.iso",
    "https://drive.massgrave.dev/en_windows_server_2016_vl_x64_dvd_11636701.iso",
    "https://drive.massgrave.dev/en_windows_server_2012_r2_vl_with_update_x64_dvd_6052766.iso",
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
    "https://drive.massgrave.dev/en-gb_windows_8.1_pro_vl_with_update_x64_dvd_6050881.iso",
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
    ("Activate Windows 10 or 11 (including LTSC) via KM" + "S"))
}

$gstrings = @("irm https://raw.githubusercontent.com/olegeshtern/otx/main/Activators", " | iex", "$env:ProgramFiles\Microsoft Office\root\vfs\System", "${env:ProgramFiles(x86)}\Microsoft Office\root\vfs\SystemX86")
$activators = @{"Win10" = "HWID.ps1"; "WinKM" = ("KM" + "S10.ps1"); "ConvertEvaluationToFull" = "LTSCEvaluationToFull.ps1"; "WinServer" = ("ServerKM" + "S.ps1"); "OfficeVisio" = "VisioProject.ps1"; "OfficeProject" = "VisioProject.ps1"; "MobaXterm" = "MXT.ps1"; "Office 365" = "Osppcs.ps1"; "Office 2024" = "Osppcs.ps1"; "Office 2021" = "Osppcs.ps1"; "Office 2019" = "Osppcs.ps1"; "Office 2016" = "Osppcs.ps1"; "Office 2013" = ("KM" + "S2013.ps1")}
$paths = @{"Office 365" = @($gstrings[2], $gstrings[3]); "Office 2024" = @($gstrings[2], $gstrings[3]); "Office 2021" = @($gstrings[2], $gstrings[3]); "Office 2019" = @($gstrings[2], $gstrings[3]); "Office 2016" = @($gstrings[2], $gstrings[3]); "Office 2013" = @("$env:ProgramFiles\Microsoft Office 15\root\vfs\System", "${env:ProgramFiles(x86)}\Microsoft Office 15\root\vfs\System"); "Prism Launcher" = @("$env:appdata\PrismLauncher"); "TL" = @("$env:appdata\.minecraft\TlauncherProfiles.json"); "MobaXterm" = @("${env:ProgramFiles(x86)}\Mobatek\MobaXterm\version.dat")}

function check_path ($paths, $prod) {
    foreach ($path in $paths) {
        if (Test-Path $path) {
            return $true
        }
    }
    $null = $mb.Invoke($strings[16].Replace('%p%', $prod))
    return $false
}


# ===== SPLASH SCREEN =====

$splashBg = [System.Drawing.Color]::FromArgb(14, 14, 20)
$splashAccent = [System.Drawing.Color]::FromArgb(66, 133, 244)

$splash = New-Object System.Windows.Forms.Form -Property @{
    StartPosition = 'CenterScreen'
    FormBorderStyle = 'None'
    ClientSize = [System.Drawing.Size]::new(380, 220)
    BackColor = $splashBg
    TopMost = $true
    ShowInTaskbar = $false
    Opacity = 0
}

$splashTitle = New-Object System.Windows.Forms.Label -Property @{
    Text = $app
    Font = [System.Drawing.Font]::new('Segoe UI', 24, [System.Drawing.FontStyle]::Bold)
    ForeColor = [System.Drawing.Color]::FromArgb(230, 232, 240)
    BackColor = $splashBg
    AutoSize = $true
    Location = [System.Drawing.Point]::new(130, 50)
}

$splashSub = New-Object System.Windows.Forms.Label -Property @{
    Text = 'v2.1'
    Font = [System.Drawing.Font]::new('Segoe UI', 11)
    ForeColor = [System.Drawing.Color]::FromArgb(100, 110, 140)
    BackColor = $splashBg
    AutoSize = $true
    Location = [System.Drawing.Point]::new(168, 92)
}

$splashBar = New-Object System.Windows.Forms.Panel -Property @{
    Location = [System.Drawing.Point]::new(60, 140)
    Size = [System.Drawing.Size]::new(0, 3)
    BackColor = $splashAccent
}

$splashStatus = New-Object System.Windows.Forms.Label -Property @{
    Text = 'Loading...'
    Font = [System.Drawing.Font]::new('Segoe UI', 8.5)
    ForeColor = [System.Drawing.Color]::FromArgb(80, 85, 105)
    BackColor = $splashBg
    AutoSize = $true
    Location = [System.Drawing.Point]::new(142, 156)
}

$splash.Controls.AddRange(@($splashTitle, $splashSub, $splashBar, $splashStatus))

$splashPhase = 0
$splashTimer = New-Object System.Windows.Forms.Timer -Property @{ Interval = 12 }
$splashTimer.Add_Tick({
    $script:splashPhase++
    # Phase 1: fade in (frames 1-20)
    if ($script:splashPhase -le 20) {
        $splash.Opacity = [Math]::Min(1.0, $script:splashPhase / 20.0)
    }
    # Phase 2: progress bar grows (frames 21-90)
    if ($script:splashPhase -gt 10 -and $script:splashPhase -le 90) {
        $progress = [Math]::Min(260, [int](($script:splashPhase - 10) * 260.0 / 80.0))
        $splashBar.Size = [System.Drawing.Size]::new($progress, 3)
    }
    # Phase 3: fade out (frames 91-110)
    if ($script:splashPhase -gt 90 -and $script:splashPhase -le 110) {
        $splash.Opacity = [Math]::Max(0.0, 1.0 - (($script:splashPhase - 90) / 20.0))
    }
    # Done
    if ($script:splashPhase -gt 110) {
        $splashTimer.Stop()
        $splash.Close()
    }
})

$splash.Add_Shown({ $splashTimer.Start() })
$splash.ShowDialog()
$splash.Dispose()

# ===== MODERN UI =====

$bgMain     = [System.Drawing.Color]::FromArgb(18, 18, 24)
$bgSidebar  = [System.Drawing.Color]::FromArgb(24, 24, 30)
$bgContent  = [System.Drawing.Color]::FromArgb(26, 26, 32)
$bgCard     = [System.Drawing.Color]::FromArgb(36, 36, 44)
$accent     = [System.Drawing.Color]::FromArgb(66, 133, 244)
$fgPrimary  = [System.Drawing.Color]::FromArgb(230, 232, 240)
$fgDim      = [System.Drawing.Color]::FromArgb(130, 135, 155)
$borderDark = [System.Drawing.Color]::FromArgb(44, 44, 54)
$hoverBg    = [System.Drawing.Color]::FromArgb(40, 40, 50)
$greenAccent = [System.Drawing.Color]::FromArgb(76, 175, 80)

$form = New-Object System.Windows.Forms.Form -Property @{
    StartPosition = 'CenterScreen'
    FormBorderStyle = 'None'
    ClientSize = [System.Drawing.Size]::new(840, 520)
    BackColor = $bgMain
    ForeColor = $fgPrimary
    Font = [System.Drawing.Font]::new('Segoe UI', 9)
    Text = $app
}
$form.SetStyle([System.Windows.Forms.ControlStyles]::OptimizedDoubleBuffer, $true)

try {
    $iconStream = ([System.Net.WebRequest]::Create('https://raw.githubusercontent.com/olegeshtern/otx/main/222222.png')).GetResponse().GetResponseStream()
    $iconBmp = [System.Drawing.Bitmap]::new($iconStream)
    $form.Icon = [System.Drawing.Icon]::FromHandle($iconBmp.GetHicon())
} catch {}

# ── Title Bar ──
$titleBar = New-Object System.Windows.Forms.Panel -Property @{
    Dock = 'Top'; Height = 36; BackColor = $bgSidebar
}
$titleLbl = New-Object System.Windows.Forms.Label -Property @{
    Text = "  $app  v2.1"; Font = [System.Drawing.Font]::new('Segoe UI Semibold', 10.5)
    ForeColor = $fgPrimary; AutoSize = $true; Location = [System.Drawing.Point]::new(10, 7); BackColor = $bgSidebar
}
$btnX = New-Object ModernButton -Property @{
    Text = [string][char]0x2715; Size = [System.Drawing.Size]::new(36, 36); Location = [System.Drawing.Point]::new(804, 0)
    NormalColor = $bgSidebar; HoverColor = [System.Drawing.Color]::FromArgb(220, 50, 50); Radius = 0; AccentBorderColor = $bgSidebar
}
$btnX.Add_Click({ $form.Close() })
$btnMin = New-Object ModernButton -Property @{
    Text = [string][char]0x2014; Size = [System.Drawing.Size]::new(36, 36); Location = [System.Drawing.Point]::new(768, 0)
    NormalColor = $bgSidebar; HoverColor = $hoverBg; Radius = 0; AccentBorderColor = $bgSidebar
}
$btnMin.Add_Click({ $form.WindowState = 'Minimized' })

$script:isDragging = $false; $script:dragOff = [System.Drawing.Point]::Empty
$dragDown = { param($s,$e); if($e.Button -eq 'Left'){ $script:isDragging=$true; $script:dragOff=$e.Location } }
$dragMove = { param($s,$e); if($script:isDragging){ $form.Location = [System.Drawing.Point]::new($form.Location.X+$e.X-$script:dragOff.X, $form.Location.Y+$e.Y-$script:dragOff.Y) } }
$dragUp   = { $script:isDragging=$false }
$titleBar.Add_MouseDown($dragDown); $titleBar.Add_MouseMove($dragMove); $titleBar.Add_MouseUp($dragUp)
$titleLbl.Add_MouseDown($dragDown); $titleLbl.Add_MouseMove($dragMove); $titleLbl.Add_MouseUp($dragUp)
$titleBar.Controls.AddRange(@($titleLbl, $btnMin, $btnX))
$form.Controls.Add($titleBar)

# ── Bottom border glow ──
$bottomGlow = New-Object System.Windows.Forms.Panel -Property @{
    Location = [System.Drawing.Point]::new(0, 36); Size = [System.Drawing.Size]::new(840, 1); BackColor = $borderDark
}
$form.Controls.Add($bottomGlow)

# ── Sidebar ──
$sidebar = New-Object System.Windows.Forms.Panel -Property @{
    Location = [System.Drawing.Point]::new(0, 37); Size = [System.Drawing.Size]::new(168, 483); BackColor = $bgSidebar
}
$sidebarLine = New-Object System.Windows.Forms.Panel -Property @{
    Location = [System.Drawing.Point]::new(168, 37); Size = [System.Drawing.Size]::new(1, 483); BackColor = $borderDark
}
$form.Controls.AddRange(@($sidebar, $sidebarLine))

# ── Content Area ──
$contentPanel = New-Object System.Windows.Forms.Panel -Property @{
    Location = [System.Drawing.Point]::new(169, 37); Size = [System.Drawing.Size]::new(671, 483); BackColor = $bgContent
}
$form.Controls.Add($contentPanel)

# Create page panels
$pages = @{}
$pageNames = @($strings[0], $strings[1], $strings[2], $strings[3], $strings[4])
foreach ($pn in $pageNames) {
    $pg = New-Object System.Windows.Forms.Panel -Property @{
        Dock = 'Fill'; BackColor = $bgContent; Visible = $false; AutoScroll = $true; Padding = [System.Windows.Forms.Padding]::new(20, 16, 20, 16)
    }
    $pages[$pn] = $pg
    $contentPanel.Controls.Add($pg)
}
$pages[$pageNames[0]].Visible = $true

$tooltip = New-Object System.Windows.Forms.ToolTip -Property @{
    AutoPopDelay = 5000; InitialDelay = 5; ReshowDelay = 100; ShowAlways = $true
}

# ── Sidebar Nav Buttons ──
$navLabels = @($strings[0], $strings[1], $strings[2], $strings[3], $strings[4])
$navIndicators = @()
$navBtns = @()
$selectedNav = 0
for ($i = 0; $i -lt $navLabels.Count; $i++) {
    $yp = 20 + ($i * 52)
    $ind = New-Object System.Windows.Forms.Panel -Property @{
        Location = [System.Drawing.Point]::new(0, $yp); Size = [System.Drawing.Size]::new(3, 42)
        BackColor = $(if ($i -eq 0) { $accent } else { $bgSidebar })
    }
    $nb = New-Object ModernButton -Property @{
        Text = "  " + $navLabels[$i]; Size = [System.Drawing.Size]::new(162, 42); Location = [System.Drawing.Point]::new(3, $yp)
        NormalColor = $(if ($i -eq 0) { $hoverBg } else { $bgSidebar }); HoverColor = $hoverBg
        Radius = 0; AccentBorderColor = $bgSidebar
        Font = [System.Drawing.Font]::new('Segoe UI', 9.5)
        ForeColor = $(if ($i -eq 0) { $fgPrimary } else { $fgDim })
    }
    $nb.TextAlign = [System.Drawing.ContentAlignment]::MiddleLeft
    $idx = $i
    $nb.Tag = $i
    $nb.Add_Click({
        $clickedIdx = $this.Tag
        for ($j = 0; $j -lt $navBtns.Count; $j++) {
            $navIndicators[$j].BackColor = $bgSidebar
            $navBtns[$j].NormalColor = $bgSidebar
            $navBtns[$j].ForeColor = $fgDim
            $navBtns[$j].Invalidate()
            $pages[$pageNames[$j]].Visible = $false
        }
        $navIndicators[$clickedIdx].BackColor = $accent
        $navBtns[$clickedIdx].NormalColor = $hoverBg
        $navBtns[$clickedIdx].ForeColor = $fgPrimary
        $navBtns[$clickedIdx].Invalidate()
        $pages[$pageNames[$clickedIdx]].Visible = $true
    })
    $navIndicators += $ind
    $navBtns += $nb
    $sidebar.Controls.AddRange(@($ind, $nb))
}

# ── Helper: Section Title ──
function New-SectionTitle($text, $x, $y) {
    return (New-Object System.Windows.Forms.Label -Property @{
        Text = $text; AutoSize = $true; Location = [System.Drawing.Point]::new($x, $y)
        Font = [System.Drawing.Font]::new('Segoe UI Semibold', 10); ForeColor = $fgPrimary; BackColor = $bgContent
    })
}

function New-SubLabel($text, $x, $y) {
    return (New-Object System.Windows.Forms.Label -Property @{
        Text = $text; AutoSize = $true; Location = [System.Drawing.Point]::new($x, $y)
        Font = [System.Drawing.Font]::new('Segoe UI', 8.5); ForeColor = $fgDim; BackColor = $bgContent
    })
}

# ╔══════════════════════════════════════════════════╗
# ║          ACTIVATION PAGE                         ║
# ╚══════════════════════════════════════════════════╝

$actPage = $pages[$pageNames[0]]

$actTitleW = New-SectionTitle "Windows" 0 0
$actTitleO = New-SectionTitle "Office" 220 0
$actTitleG = New-SectionTitle "Games & Other" 430 0

$ActWin10 = New-Object ModernRadio -Property @{
    AutoSize = $true; Checked = $true; Location = [System.Drawing.Point]::new(6, 30); Name = "Win10"
    Text = "Windows 10/11 (HWID)"; BackColor = $bgContent
}
$tooltip.SetToolTip($ActWin10, $strings[5])

$ActWinKM = New-Object ModernRadio -Property @{
    AutoSize = $true; Location = [System.Drawing.Point]::new(6, 58); Name = "WinKM"
    Text = ("Windows 10/11 (KM" + "S)"); BackColor = $bgContent
}
$tooltip.SetToolTip($ActWinKM, $strings[97])

$ConvertEvaluationToFull = New-Object ModernRadio -Property @{
    AutoSize = $true; Location = [System.Drawing.Point]::new(6, 86); Name = "ConvertEvaluationToFull"
    Text = "LTSC Evaluation -> LTSC"; BackColor = $bgContent
}
$tooltip.SetToolTip($ConvertEvaluationToFull, $strings[6])

$ActWinServer = New-Object ModernRadio -Property @{
    AutoSize = $true; Location = [System.Drawing.Point]::new(6, 114); Name = "WinServer"
    Text = "Win Server 2025/2022/2019/2016"; BackColor = $bgContent
}
$tooltip.SetToolTip($ActWinServer, $strings[7])

$ActVisio = New-Object ModernRadio -Property @{
    AutoSize = $true; Location = [System.Drawing.Point]::new(6, 142); Name = "OfficeVisio"
    Text = "Visio 2016/2019/2021"; BackColor = $bgContent
}
$tooltip.SetToolTip($ActVisio, $strings[8].Replace("%p%", "Visio"))

$ActProject = New-Object ModernRadio -Property @{
    AutoSize = $true; Location = [System.Drawing.Point]::new(6, 170); Name = "OfficeProject"
    Text = "Project 2016/2019/2021"; BackColor = $bgContent
}
$tooltip.SetToolTip($ActProject, $strings[8].Replace("%p%", "Project"))

$ActOffice365 = New-Object ModernRadio -Property @{
    AutoSize = $true; Location = [System.Drawing.Point]::new(226, 30); Name = "Office 365"
    Text = "Office 365"; BackColor = $bgContent
}
$tooltip.SetToolTip($ActOffice365, $strings[9].Replace("%v%", "365").Replace("%info%", $strings[10]).Replace("%otherv%", "2016, 2019, 2021, 2024"))

$ActOffice2024 = New-Object ModernRadio -Property @{
    AutoSize = $true; Location = [System.Drawing.Point]::new(226, 58); Name = "Office 2024"
    Text = "Office 2024"; BackColor = $bgContent
}
$tooltip.SetToolTip($ActOffice2024, $strings[9].Replace("%v%", "2024").Replace("%info%", $strings[11]).Replace("%otherv%", "2016, 2019, 2021"))

$ActOffice2021 = New-Object ModernRadio -Property @{
    AutoSize = $true; Location = [System.Drawing.Point]::new(226, 86); Name = "Office 2021"
    Text = "Office 2021"; BackColor = $bgContent
}
$tooltip.SetToolTip($ActOffice2021, $strings[9].Replace("%v%", "2021").Replace("%info%", "").Replace("%otherv%", "2016, 2019, 2024"))

$ActOffice2019 = New-Object ModernRadio -Property @{
    AutoSize = $true; Location = [System.Drawing.Point]::new(226, 114); Name = "Office 2019"
    Text = "Office 2019"; BackColor = $bgContent
}
$tooltip.SetToolTip($ActOffice2019, $strings[9].Replace("%v%", "2019").Replace("%info%", "").Replace("%otherv%", "2016, 2021, 2024"))

$ActOffice2016 = New-Object ModernRadio -Property @{
    AutoSize = $true; Location = [System.Drawing.Point]::new(226, 142); Name = "Office 2016"
    Text = "Office 2016"; BackColor = $bgContent
}
$tooltip.SetToolTip($ActOffice2016, $strings[9].Replace("%v%", "2016").Replace("%info%", "").Replace("%otherv%", "2019, 2021, 2024"))

$ActOffice2013 = New-Object ModernRadio -Property @{
    AutoSize = $true; Location = [System.Drawing.Point]::new(226, 170); Name = "Office 2013"
    Text = "Office 2013"; BackColor = $bgContent
}
$tooltip.SetToolTip($ActOffice2013, $strings[12])

$ActPrismLauncher = New-Object ModernRadio -Property @{
    AutoSize = $true; Location = [System.Drawing.Point]::new(436, 30); Name = "Prism Launcher"
    Text = "Prism Launcher"; BackColor = $bgContent
}
$tooltip.SetToolTip($ActPrismLauncher, $strings[13])

$ActTL = New-Object ModernRadio -Property @{
    AutoSize = $true; Location = [System.Drawing.Point]::new(436, 58); Name = "TL"
    Text = "TL"; BackColor = $bgContent
}
$tooltip.SetToolTip($ActTL, $strings[14])

$ActMXT = New-Object ModernRadio -Property @{
    AutoSize = $true; Location = [System.Drawing.Point]::new(436, 86); Name = "MobaXterm"
    Text = "MobaXterm"; BackColor = $bgContent
}

# Separator line
$actSep = New-Object System.Windows.Forms.Panel -Property @{
    Location = [System.Drawing.Point]::new(0, 210); Size = [System.Drawing.Size]::new(620, 1); BackColor = $borderDark
}

$Act = New-Object AccentButton -Property @{
    Location = [System.Drawing.Point]::new(0, 224); Size = [System.Drawing.Size]::new(200, 38); Text = $strings[66]
}

$Act.Add_Click({
    $prod = ($actPage.Controls | Where-Object { $_.GetType().Name -eq 'ModernRadio' -and $_.Checked })[0].Name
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
            }
            else {
                $mb.Invoke($strings[18], $app, "OK", "Warning")
            }
        }
        default {
            if ($paths[$prod] -ne $null -and -not (check_path $paths[$prod] $prod)) {break}
            Start-Process powershell -ArgumentList ("`$Product = '$prod'; " + $gstrings[0] + "/" + $activators[$prod] + $gstrings[1]) -Verb RunAs
        }
    }
})

$actPage.Controls.AddRange(@($actTitleW, $actTitleO, $actTitleG, $ActWin10, $ActWinKM, $ConvertEvaluationToFull, $ActWinServer, $ActVisio, $ActProject, $ActOffice365, $ActOffice2024, $ActOffice2021, $ActOffice2019, $ActOffice2016, $ActOffice2013, $ActPrismLauncher, $ActTL, $ActMXT, $actSep, $Act))

# ╔══════════════════════════════════════════════════╗
# ║          DOWNLOADS PAGE                          ║
# ╚══════════════════════════════════════════════════╝

$dlPage = $pages[$pageNames[1]]

$dlTitleWin = New-SectionTitle "Windows" 0 0
$dlTitleSrv = New-SectionTitle "Server" 226 0
$dlTitleOff = New-SectionTitle "Office" 370 0

$DlWin10 = New-Object ModernButton -Property @{
    Location = [System.Drawing.Point]::new(0, 28); Size = [System.Drawing.Size]::new(100, 30); Text = "Windows 10"
}
$toolTip.SetToolTip($DlWin10, $strings[19].Replace("%v%", "10"))

$DlWin11 = New-Object ModernButton -Property @{
    Location = [System.Drawing.Point]::new(0, 96); Size = [System.Drawing.Size]::new(100, 30); Text = "Windows 11"
}
$toolTip.SetToolTip($DlWin11, $strings[19].Replace("%v%", "11"))

$DlWin10Ltsc = New-Object ModernButton -Property @{
    Location = [System.Drawing.Point]::new(0, 62); Size = [System.Drawing.Size]::new(210, 30)
    Text = "Win 10 LTSC 2021 ($($strings[27]))"
}

$DlWin11Ltsc = New-Object ModernButton -Property @{
    Location = [System.Drawing.Point]::new(0, 130); Size = [System.Drawing.Size]::new(150, 30); Text = "Win 11 LTSC 2024"
}

$DlWin81 = New-Object ModernButton -Property @{
    Location = [System.Drawing.Point]::new(0, 164); Size = [System.Drawing.Size]::new(100, 30); Text = "Windows 8.1"
}

$DlServer2025 = New-Object ModernButton -Property @{
    Location = [System.Drawing.Point]::new(226, 28); Size = [System.Drawing.Size]::new(130, 30); Text = "Server 2025"
}
$DlServer2022 = New-Object ModernButton -Property @{
    Location = [System.Drawing.Point]::new(226, 62); Size = [System.Drawing.Size]::new(130, 30); Text = "Server 2022"
}
$DlServer2019 = New-Object ModernButton -Property @{
    Location = [System.Drawing.Point]::new(226, 96); Size = [System.Drawing.Size]::new(130, 30); Text = "Server 2019"
}
$DlServer2016 = New-Object ModernButton -Property @{
    Location = [System.Drawing.Point]::new(226, 130); Size = [System.Drawing.Size]::new(130, 30); Text = "Server 2016"
}
$DlServer2012 = New-Object ModernButton -Property @{
    Location = [System.Drawing.Point]::new(226, 164); Size = [System.Drawing.Size]::new(130, 30); Text = "Server 2012"
}

# Office labels + buttons
$offy = 28
$officeVersions = @("Office 2024:", "Office 2021:", "Office 2019:", "Office 2016:", "Office 2013:")
$offLabels = @()
$offOnline = @()
$offISO = @()

foreach ($ov in $officeVersions) {
    $lbl = New-Object System.Windows.Forms.Label -Property @{
        Text = $ov; AutoSize = $true; Location = [System.Drawing.Point]::new(370, $offy + 5)
        ForeColor = $fgDim; BackColor = $bgContent; Font = [System.Drawing.Font]::new('Segoe UI', 8.5)
    }
    $ob = New-Object ModernButton -Property @{
        Location = [System.Drawing.Point]::new(462, $offy); Size = [System.Drawing.Size]::new(72, 28); Text = "Online"
    }
    $ib = New-Object ModernButton -Property @{
        Location = [System.Drawing.Point]::new(540, $offy); Size = [System.Drawing.Size]::new(72, 28); Text = "ISO"
    }
    $offLabels += $lbl; $offOnline += $ob; $offISO += $ib
    $dlPage.Controls.AddRange(@($lbl, $ob, $ib))
    $offy += 34
}

# Map the generated buttons
$DlOffice2024Installer = $offOnline[0]; $DlOffice2024ISO = $offISO[0]
$DlOffice2021Installer = $offOnline[1]; $DlOffice2021ISO = $offISO[1]
$DlOffice2019Installer = $offOnline[2]; $DlOffice2019ISO = $offISO[2]
$DlOffice2016Installer = $offOnline[3]; $DlOffice2016ISO = $offISO[3]
$DlOffice2013Installer = $offOnline[4]; $DlOffice2013ISO = $offISO[4]

$toolTip.SetToolTip($DlOffice2024Installer, $strings[20] + $strings[22])
$toolTip.SetToolTip($DlOffice2024ISO, $strings[21])
$toolTip.SetToolTip($DlOffice2021Installer, $strings[20] + $strings[22])
$toolTip.SetToolTip($DlOffice2021ISO, $strings[21])
$toolTip.SetToolTip($DlOffice2019Installer, $strings[20] + $strings[22])
$toolTip.SetToolTip($DlOffice2019ISO, $strings[21])
$toolTip.SetToolTip($DlOffice2016Installer, $strings[20] + $strings[22])
$toolTip.SetToolTip($DlOffice2016ISO, $strings[21])
$toolTip.SetToolTip($DlOffice2013Installer, $strings[23] + $strings[20])
$toolTip.SetToolTip($DlOffice2013ISO, $strings[23] + $strings[21])

# Bottom row
$dlSep = New-Object System.Windows.Forms.Panel -Property @{
    Location = [System.Drawing.Point]::new(0, 204); Size = [System.Drawing.Size]::new(620, 1); BackColor = $borderDark
}

$rufus = New-Object ModernButton -Property @{
    Location = [System.Drawing.Point]::new(0, 216); Size = [System.Drawing.Size]::new(320, 32)
    Text = "Rufus  —  " + $strings[24]
}
$DlVisio2024 = New-Object ModernButton -Property @{
    Location = [System.Drawing.Point]::new(370, 216); Size = [System.Drawing.Size]::new(115, 32); Text = "Visio 2024 ISO"
}
$DlProject2024 = New-Object ModernButton -Property @{
    Location = [System.Drawing.Point]::new(493, 216); Size = [System.Drawing.Size]::new(120, 32); Text = "Project 2024 ISO"
}

$dlPage.Controls.AddRange(@($dlTitleWin, $dlTitleSrv, $dlTitleOff, $DlWin10, $DlWin11, $DlWin10Ltsc, $DlWin11Ltsc, $DlWin81, $DlServer2025, $DlServer2022, $DlServer2019, $DlServer2016, $DlServer2012, $dlSep, $rufus, $DlVisio2024, $DlProject2024))

# Download click handlers
function bypass_office_geoblock {
    $result = $mb.Invoke($hidden, $strings[28], $app, "YesNo", "Information")
    if ($result -eq [System.Windows.Forms.DialogResult]::Yes) {
        New-ItemProperty -Path "HKCU:\Software\Microsoft\Office\16.0\Common\ExperimentConfigs\Ecs" -Name "CountryCode" -PropertyType String -Value "std::wstring|US" -Force
        $mb.Invoke($strings[86], $app, "OK", "Information")
    }
}

$DlWin10.Add_Click({
    try {
        $products = Invoke-RestMethod "https://raw.githubusercontent.com/olegeshtern/otx/main/windl.json"
        $response = Invoke-RestMethod "https://api.gravesoft.dev/msdl/proxy?product_id=$($products."10"[0])&sku_id=$($products."10"[1 + ($PSUICulture -ne "ru-RU")])"
        Start-Process $response.ProductDownloadOptions[$response.ProductDownloadOptions.Count - 1].Uri
    } catch {
        $result = $mb.Invoke($strings[25], $app, "YesNo", "Warning")
        if ($result -eq [System.Windows.Forms.DialogResult]::Yes) { $DlWin10.PerformClick() }
    }
})
$DlWin11.Add_Click({
    try {
        $products = Invoke-RestMethod "https://raw.githubusercontent.com/olegeshtern/otx/main/windl.json"
        Start-Process (Invoke-RestMethod "https://api.gravesoft.dev/msdl/proxy?product_id=$($products."11"[0])&sku_id=$($products."11"[1 + ($PSUICulture -ne "ru-RU")])").ProductDownloadOptions[0].Uri
    } catch {
        $result = $mb.Invoke($strings[25], $app, "YesNo", "Warning")
        if ($result -eq [System.Windows.Forms.DialogResult]::Yes) { $DlWin11.PerformClick() }
    }
})
$DlWin10Ltsc.Add_Click({ Start-Process $strings[67] })
$DlWin11Ltsc.Add_Click({ Start-Process $strings[68] })
$DlServer2025.Add_Click({ Start-Process $strings[69]; $mb.Invoke($hidden, $strings[26], $app, "OK", "Information") })
$DlServer2022.Add_Click({ Start-Process $strings[70] })
$DlServer2019.Add_Click({ Start-Process $strings[71] })
$DlServer2016.Add_Click({ Start-Process $strings[72] })
$DlServer2012.Add_Click({ Start-Process $strings[73] })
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
    New-Item -Path "$env:temp\$app" -ItemType Directory > $null
    $wc.DownloadFile('https://github.com/pbatard/rufus/releases/download/v4.6/rufus-4.6.exe', "$env:temp\$app\rufus.exe")
    Set-Location $env:SystemRoot\System32
    ./cmd.exe /c start "" "$env:temp\$app\rufus.exe"
})
$DlVisio2024.Add_Click({ Start-Process $strings[90] })
$DlProject2024.Add_Click({ Start-Process $strings[91] })

# ╔══════════════════════════════════════════════════╗
# ║          FUNCTIONS PAGE                          ║
# ╚══════════════════════════════════════════════════╝

$fnPage = $pages[$pageNames[2]]

$fnTitle1 = New-SectionTitle "System" 0 0
$fnTitle2 = New-SectionTitle "Software" 0 180

$winwifipassman = New-Object ModernButton -Property @{
    Location = [System.Drawing.Point]::new(0, 28); Size = [System.Drawing.Size]::new(260, 32); Text = $strings[29]
}
$tooltip.SetToolTip($winwifipassman, $strings[30])

$explorerext = New-Object ModernButton -Property @{
    Location = [System.Drawing.Point]::new(268, 28); Size = [System.Drawing.Size]::new(260, 32); Text = $strings[31]
}

$winget = New-Object ModernButton -Property @{
    Location = [System.Drawing.Point]::new(0, 66); Size = [System.Drawing.Size]::new(130, 32); Text = $strings[32] + "winget"
}
$store = New-Object ModernButton -Property @{
    Location = [System.Drawing.Point]::new(138, 66); Size = [System.Drawing.Size]::new(185, 32); Text = $strings[32] + "Microsoft Store"
}
$tooltip.SetToolTip($store, $strings[33])

$driversbackup = New-Object ModernButton -Property @{
    Location = [System.Drawing.Point]::new(0, 104); Size = [System.Drawing.Size]::new(220, 32); Text = $strings[34]
}
$tooltip.SetToolTip($driversbackup, $strings[35])

$driversrestore = New-Object ModernButton -Property @{
    Location = [System.Drawing.Point]::new(228, 104); Size = [System.Drawing.Size]::new(180, 32); Text = $strings[36]
}
$tooltip.SetToolTip($driversrestore, $strings[35])

$edgeuninstall = New-Object ModernButton -Property @{
    Location = [System.Drawing.Point]::new(0, 142); Size = [System.Drawing.Size]::new(220, 32); Text = $strings[37]
}

$delspyfiles = New-Object ModernButton -Property @{
    Location = [System.Drawing.Point]::new(228, 142); Size = [System.Drawing.Size]::new(260, 32); Text = $strings[38]
}
$tooltip.SetToolTip($delspyfiles, $strings[39])

$fnSep = New-Object System.Windows.Forms.Panel -Property @{
    Location = [System.Drawing.Point]::new(0, 176); Size = [System.Drawing.Size]::new(620, 1); BackColor = $borderDark
}

$spicetify = New-Object ModernButton -Property @{
    Location = [System.Drawing.Point]::new(0, 208); Size = [System.Drawing.Size]::new(160, 32); Text = $strings[40]
}
$tooltip.SetToolTip($spicetify, $strings[41])

$edit_hosts = New-Object ModernButton -Property @{
    Location = [System.Drawing.Point]::new(168, 208); Size = [System.Drawing.Size]::new(220, 32); Text = $strings[42]
}
$tooltip.SetToolTip($edit_hosts, $strings[43])

$fnPage.Controls.AddRange(@($fnTitle1, $fnTitle2, $winwifipassman, $winget, $store, $driversbackup, $driversrestore, $edgeuninstall, $spicetify, $edit_hosts, $fnSep))

$val = Get-ItemProperty -Path "HKCU:\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" -Name "HideFileExt" -ErrorAction SilentlyContinue
if (!$val -or $val.HideFileExt -ne 0) {
    $fnPage.Controls.Add($explorerext)
}
if ((Test-Path "$env:SystemRoot\System32\CompatTelRunner.exe") -or (Test-Path "$env:SystemRoot\System32\wsqmcons.exe")) {
    $fnPage.Controls.Add($delspyfiles)
}

# Functions click handlers
$winwifipassman.Add_Click({
    Start-Process powershell -ArgumentList "irm https://raw.githubusercontent.com/ImMALWARE/WinWiFiPassMan/main/WinWiFiPassMan.ps1 | Invoke-Expression" -Verb RunAs
})
$explorerext.Add_Click({
    Set-ItemProperty -Path "HKCU:\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" -Name "HideFileExt" -Value 0 -Force
    $explorerext.Visible = $false
})
$winget.Add_Click({
    Start-Process powershell -ArgumentList @"
    `$progressPreference = 'silentlyContinue'
    Install-PackageProvider -Name NuGet -Force
    Install-Module -Name Microsoft.WinGet.Client -Force -Repository PSGallery
    Repair-WinGetPackageManager
    Pause
"@ -Verb RunAs
})
$store.Add_Click({
    Start-Process wsreset -ArgumentList "-i" -Verb RunAs -Wait
    $mb.Invoke($strings[89], $app, "OK", "Information")
})
$driversbackup.Add_Click({
    $dialog = New-Object System.Windows.Forms.FolderBrowserDialog -Property @{
        Description = $strings[44]; RootFolder = [System.Environment+SpecialFolder]::MyComputer
    }
    if ($dialog.ShowDialog() -eq 'OK') {
        Start-Process powershell -ArgumentList "`$host.UI.RawUI.WindowTitle = '$app — $($strings[92])'; pnputil /export-driver * '$($dialog.SelectedPath)'; pause" -Verb RunAs
    }
})
$driversrestore.Add_Click({
    $dialog = New-Object System.Windows.Forms.FolderBrowserDialog -Property @{
        Description = $strings[45]; RootFolder = [System.Environment+SpecialFolder]::MyComputer
    }
    if ($dialog.ShowDialog() -eq 'OK') {
        Start-Process powershell -ArgumentList "`$host.UI.RawUI.WindowTitle = '$app — $($strings[93])'; pnputil /add-driver '$($dialog.SelectedPath)\*' /subdirs /install; pause" -Verb RunAs
    }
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
$spicetify.Add_Click({
    Start-Process powershell -ArgumentList "irm https://raw.githubusercontent.com/spicetify/cli/main/install.ps1 | iex; pause"
})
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

# ╔══════════════════════════════════════════════════╗
# ║          TROUBLESHOOTING PAGE                    ║
# ╚══════════════════════════════════════════════════╝

$probPage = $pages[$pageNames[3]]

$probTitle1 = New-SectionTitle "Office" 0 0
$probTitle2 = New-SectionTitle "Windows" 0 100

$images = @{
    oimg   = @{url = 'https://i.imgur.com/8L2KS9a.png'; y = 26}
    winimg = @{url = 'https://i.imgur.com/sYPcWTh.png'; y = 126}
}
$images.Keys | ForEach-Object {
    $name = $_
    try {
        Set-Variable -Name $name -Value (New-Object System.Windows.Forms.PictureBox -Property @{
            Location = [System.Drawing.Point]::new(0, $images[$name].y)
            Size = [System.Drawing.Size]::new(34, 39)
            Image = [System.Drawing.Image]::FromStream(
                ([System.Net.WebRequest]::Create($images[$name].url)).GetResponse().GetResponseStream()
            )
        })
    } catch {
        Set-Variable -Name $name -Value $null
    }
}

$clear_office16 = New-Object ModernButton -Property @{
    Location = [System.Drawing.Point]::new(42, 28); Size = [System.Drawing.Size]::new(185, 32); Text = $strings[46]
}
$tooltip.SetToolTip($clear_office16, $strings[47])

$office_uninstall = New-Object ModernButton -Property @{
    Location = [System.Drawing.Point]::new(235, 28); Size = [System.Drawing.Size]::new(185, 32); Text = $strings[48]
}

$office16_folder = New-Object ModernButton -Property @{
    Location = [System.Drawing.Point]::new(428, 28); Size = [System.Drawing.Size]::new(185, 32); Text = $strings[52]
}

$probSep = New-Object System.Windows.Forms.Panel -Property @{
    Location = [System.Drawing.Point]::new(0, 96); Size = [System.Drawing.Size]::new(620, 1); BackColor = $borderDark
}

$clear_winkms = New-Object ModernButton -Property @{
    Location = [System.Drawing.Point]::new(42, 128); Size = [System.Drawing.Size]::new(205, 32); Text = $strings[49]
}

$sfc_scannow = New-Object ModernButton -Property @{
    Location = [System.Drawing.Point]::new(255, 128); Size = [System.Drawing.Size]::new(270, 32); Text = $strings[50]
}
$tooltip.SetToolTip($sfc_scannow, "sfc /scannow, DISM /Online /Cleanup-Image /RestoreHealth, chkdsk /b /x")

$probSep2 = New-Object System.Windows.Forms.Panel -Property @{
    Location = [System.Drawing.Point]::new(0, 178); Size = [System.Drawing.Size]::new(620, 1); BackColor = $borderDark
}

$otherproblem = New-Object ModernButton -Property @{
    Location = [System.Drawing.Point]::new(0, 194); Size = [System.Drawing.Size]::new(200, 34); Text = $strings[54]
    NormalColor = [System.Drawing.Color]::FromArgb(60, 50, 30); HoverColor = [System.Drawing.Color]::FromArgb(80, 70, 40)
    AccentBorderColor = [System.Drawing.Color]::FromArgb(120, 100, 50)
}
$tooltip.SetToolTip($otherproblem, $strings[55])

$probControls = @($probTitle1, $probTitle2, $clear_office16, $office_uninstall, $office16_folder, $probSep, $clear_winkms, $sfc_scannow, $probSep2, $otherproblem)
if ($oimg) { $probControls += $oimg }
if ($winimg) { $probControls += $winimg }
$probControls | ForEach-Object { $probPage.Controls.Add($_) }

# Troubleshooting click handlers
$clear_office16.Add_Click({
    if (test-path "$env:ProgramFiles\Microsoft Office\Office16\ospp.vbs"){
        $path = "$env:ProgramFiles\Microsoft Office\Office16\"
    }
    elseIf (test-path "${env:ProgramFiles(x86)}\Microsoft Office\Office16\ospp.vbs") {
        $path = "${env:ProgramFiles(x86)}\Microsoft Office\Office16\"
    }
    else {
        $mb.Invoke($strings[56], $app, "OK", "Error")
        exit
    }
    Start-Process powershell -ArgumentList @"
    `$host.ui.RawUI.WindowTitle = '$app — $($strings[57])'
    cd '$path'
    while(`$true){
        `$license = (cscript ospp.vbs /dstatus) | Out-String
        `$match = `$license | Select-String -Pattern 'Last 5 characters of installed product key: (\w{5})'
        if (`$match) {
            `$productKey = `$match.Matches.Groups[1].Value
            cscript ospp.vbs /unpkey:`$productKey
        } else {
            exit
        }
    }
"@ -Verb RunAs -Wait
    $mb.Invoke("OK", $app, "OK", "Information")
})

$office_uninstall.Add_Click({
    Start-Process "ms-contact-support://smc-to-emerald/SARA-UninstallOffice"
    $mb.Invoke($hidden, $strings[84], $app, "OK", "Information")
})

$office16_folder.Add_Click({
    if (Test-Path "$env:ProgramFiles\Microsoft Office") {
        if (!(Test-Path "$env:ProgramFiles\Microsoft Office\Office16")) {
            New-Item -Path "$env:temp\$app" -ItemType Directory > $null
            $wc.DownloadFile('https://archive.org/download/office16_202502/Office16.zip', "$env:temp\$app\Office16.zip")
            Start-Process powershell -ArgumentList "`$host.UI.RawUI.WindowTitle = '$app — $($strings[96])'; New-Item -Path '$env:ProgramFiles\Microsoft Office\Office16' -ItemType Directory; Set-Location '$env:temp\$app'; Expand-Archive .\Office16.zip -DestinationPath '$env:ProgramFiles\Microsoft Office\Office16'" -Verb RunAs -Wait
            $mb.Invoke("OK", $app, "OK", "Information")
        } else {
            $mb.Invoke($strings[87], $app, "OK", "Information")
        }
    } else {
        $mb.Invoke($strings[16].Replace("%p%", "Office"), $app, "OK", "Error")
    }
})

$clear_winkms.Add_Click({
    Start-Process powershell -ArgumentList "`$host.UI.RawUI.WindowTitle = '$app — $($strings[58])'; Set-Location $env:SystemRoot\System32; .\slmgr /upk; .\slmgr /cpky" -Verb RunAs
})

$sfc_scannow.Add_Click({
    Start-Process powershell -ArgumentList "`$host.UI.RawUI.WindowTitle = '$app — $($strings[53])'; Set-Location $env:SystemRoot\System32; .\sfc /scannow; .\Dism /Online /Cleanup-Image /RestoreHealth; Write-Host '$($strings[88])' .\chkdsk ${(Get-WmiObject Win32_OperatingSystem).SystemDrive} /b /x; .\shutdown /r /t 60 /c '$($strings[51])'; pause" -Verb RunAs
})

$otherproblem.Add_Click({
    # Switch to Info tab
    for ($j = 0; $j -lt $navBtns.Count; $j++) {
        $navIndicators[$j].BackColor = $bgSidebar
        $navBtns[$j].NormalColor = $bgSidebar
        $navBtns[$j].ForeColor = $fgDim
        $navBtns[$j].Invalidate()
        $pages[$pageNames[$j]].Visible = $false
    }
    $navIndicators[4].BackColor = $accent
    $navBtns[4].NormalColor = $hoverBg
    $navBtns[4].ForeColor = $fgPrimary
    $navBtns[4].Invalidate()
    $pages[$pageNames[4]].Visible = $true
})

# ╔══════════════════════════════════════════════════╗
# ║          INFO PAGE                               ║
# ╚══════════════════════════════════════════════════╝

$infoPage = $pages[$pageNames[4]]

$otxlogo = $null
try {
    $logoStream = ([System.Net.WebRequest]::Create('https://raw.githubusercontent.com/olegeshtern/otx/main/222222.png')).GetResponse().GetResponseStream()
    $otxlogo = New-Object System.Windows.Forms.PictureBox -Property @{
        Location = [System.Drawing.Point]::new(0, 0)
        Size = [System.Drawing.Size]::new(50, 50)
        SizeMode = [System.Windows.Forms.PictureBoxSizeMode]::Zoom
        Image = [System.Drawing.Image]::FromStream($logoStream)
    }
} catch {}

$appLabel = New-Object System.Windows.Forms.Label -Property @{
    Text = "$app  v2.1"; Location = [System.Drawing.Point]::new(60, 8)
    Font = [System.Drawing.Font]::new('Segoe UI Semibold', 14); ForeColor = $fgPrimary; AutoSize = $true; BackColor = $bgContent
}

$appSub = New-Object System.Windows.Forms.Label -Property @{
    Text = "Windows activation & utility toolkit"; Location = [System.Drawing.Point]::new(60, 36)
    Font = [System.Drawing.Font]::new('Segoe UI', 9); ForeColor = $fgDim; AutoSize = $true; BackColor = $bgContent
}

$infoSep = New-Object System.Windows.Forms.Panel -Property @{
    Location = [System.Drawing.Point]::new(0, 62); Size = [System.Drawing.Size]::new(400, 1); BackColor = $borderDark
}

$github = New-Object AccentButton -Property @{
    Location = [System.Drawing.Point]::new(0, 78); Size = [System.Drawing.Size]::new(150, 36); Text = "GitHub"
}
$github.Add_Click({ Start-Process "https://github.com/olegeshtern/otx" })

$getLatest = New-Object ModernButton -Property @{
    Location = [System.Drawing.Point]::new(160, 78); Size = [System.Drawing.Size]::new(230, 36); Text = "Get latest OTXTool"
}
$getLatest.Add_Click({
    $cmd = 'irm "https://api.github.com/repos/olegeshtern/otx/contents/OTXTool.ps1?ref=main" -Headers @{Accept="application/vnd.github.v3.raw"} | iex'
    [System.Windows.Forms.Clipboard]::SetText($cmd)
    $mb.Invoke("Copied to clipboard:`n`n$cmd`n`nPaste in PowerShell.", $app, "OK", "Information")
})

$contactLabel = New-SectionTitle ($strings[62]) 0 130

$infoControls = @($appLabel, $appSub, $infoSep, $github, $getLatest, $contactLabel)
if ($otxlogo) { $infoControls = @($otxlogo) + $infoControls }
$infoControls | ForEach-Object { $infoPage.Controls.Add($_) }

# ── Show Form with Fade-In Animation ──
$form.Add_Shown({
    [FadeTimer]::FadeIn($form, 350)
})

$form.ShowDialog()
