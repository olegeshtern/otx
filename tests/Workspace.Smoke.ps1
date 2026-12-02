# Windows PowerShell 5.1. Exercise the real window and replace system-changing commands with probes.
param([ValidateSet('en-US','ru-RU')]$Culture = 'en-US', [string]$OutputPath = $env:TEMP)
$ErrorActionPreference = 'Stop'
[Threading.Thread]::CurrentThread.CurrentUICulture = $Culture
Add-Type -AssemblyName PresentationFramework
$clock = [Diagnostics.Stopwatch]::StartNew()
$source = Get-Content (Join-Path $PSScriptRoot '../OTXTool.ps1') -Raw -Encoding UTF8
$fixture = {
    function Assert($condition, $why) { if (!$condition) { throw $why } }
    function Click($button) {
        $button.RaiseEvent([Windows.RoutedEventArgs]::new([Windows.Controls.Primitives.ButtonBase]::ClickEvent, $button))
    }
    function Pump {
        $frame = [Windows.Threading.DispatcherFrame]::new()
        $null = $window.Dispatcher.BeginInvoke([Windows.Threading.DispatcherPriority]::Background,
            [Action]{ $frame.Continue = $false })
        [Windows.Threading.Dispatcher]::PushFrame($frame)
    }
    function Save-Screen($name) {
        $window.UpdateLayout()
        $bitmap = [Windows.Media.Imaging.RenderTargetBitmap]::new([int]$ui.Frame.ActualWidth,[int]$ui.Frame.ActualHeight,96,96,[Windows.Media.PixelFormats]::Pbgra32)
        $bitmap.Render($ui.Frame)
        $image = [Windows.Media.Imaging.PngBitmapEncoder]::new()
        $image.Frames.Add([Windows.Media.Imaging.BitmapFrame]::Create($bitmap))
        $stream = [IO.File]::Create((Join-Path $OutputPath "$Culture-$name.png"))
        try { $image.Save($stream) } finally { $stream.Dispose() }
    }
    function Wait-JobUi {
        $timeout = [Diagnostics.Stopwatch]::StartNew()
        while ($state.Job -and $timeout.Elapsed.TotalSeconds -lt 12) {
            Pump
            if ($state.Question) { Click $ui.Yes }
            Start-Sleep -Milliseconds 10
        }
        if ($state.Job) {
            $job = $state.Job
            $completed = $job.Handle.IsCompleted
            $pipelineState = $job.Pipeline.InvocationStateInfo.State
            $reason = $job.Pipeline.InvocationStateInfo.Reason
            $errors = @($job.Pipeline.Streams.Error | ForEach-Object { $_.ToString() })
            $output = @($job.Pipeline.Output | ForEach-Object { $_.ToString() })
            Write-Host "Worker timeout: handle=$completed state=$pipelineState id=$($job.Id)"
            Write-Host "Worker reason: $reason"
            foreach ($errorRecord in $errors) { Write-Host "Worker error: $errorRecord" }
            foreach ($outputRecord in $output) { Write-Host "Worker output: $outputRecord" }
            try {
                $stopTask = $job.Pipeline.BeginStop($null,$null)
                $null = $stopTask.AsyncWaitHandle.WaitOne(1500)
            } catch { Write-Host "Worker stop: $($_.Exception.Message)" }
            $job.Pipeline.Dispose(); $job.Space.Dispose(); $state.Job = $null
            $ui.PageHost.IsEnabled = $true; $ui.Run.IsEnabled = $true
            throw "Worker timed out: handle=$completed state=$pipelineState id=$($job.Id)"
        }
    }
    function Check-Labels($element) {
        if ($element -is [Windows.Controls.TextBlock] -and $element.IsVisible -and $element.ActualWidth -gt 0) {
            $allocated = $element.ActualHeight + $element.Margin.Top + $element.Margin.Bottom
            $element.Measure([Windows.Size]::new(($element.ActualWidth + $element.Margin.Left + $element.Margin.Right),[double]::PositiveInfinity))
            Assert ($allocated + 2 -ge $element.DesiredSize.Height) "Clipped label: $($element.Text)"
        }
        for ($c=0; $c -lt [Windows.Media.VisualTreeHelper]::GetChildrenCount($element); $c++) {
            Check-Labels ([Windows.Media.VisualTreeHelper]::GetChild($element,$c))
        }
    }

    $window.Show()
    try {
        Pump
        $opened = $clock.ElapsedMilliseconds
        Write-Host "Window opened in ${opened}ms"
        Assert ($state.Pages.Count -eq 5) 'Page count'
        Assert ($opened -lt 20000) "Window startup took ${opened}ms"
        Assert ($state.Choices.Count -eq 16) 'Product count'
        Assert ($actions.Count -eq 41) 'Handler count'
        foreach ($id in $actions.Keys) { Assert ($state.Commands.ContainsKey($id)) "Unbound handler: $id" }
        foreach ($id in $state.Commands.Keys) { Assert ($id -eq 'otherproblem' -or $actions.ContainsKey($id)) "Missing handler: $id" }
        foreach ($id in $state.Choices.Keys) { Click $state.Choices[$id]; Assert ($state.Product -eq $id) "Selection: $id" }
        Click $state.Choices.Win10
        $layoutClock = [Diagnostics.Stopwatch]::StartNew()
        foreach ($width in 1000,790,640,460) {
            $window.Width = $width; $window.UpdateLayout(); Pump
            foreach ($i in 0..4) {
                Click $state.Nav[$i]; $window.UpdateLayout(); Pump
                Assert ($ui.PageHost.Content -eq $state.Pages[$i]) "Wrong navigation at $width / $i"
                Check-Labels $ui.Shell
            }
        }
        $layoutTime = $layoutClock.ElapsedMilliseconds
        Write-Host "Layout checked in ${layoutTime}ms"
        foreach ($scale in 1.25,1.5,2.0) {
            $ui.Shell.LayoutTransform = [Windows.Media.ScaleTransform]::new($scale,$scale)
            $window.Width = 810; Click $state.Nav[2]; $window.UpdateLayout(); Pump
            Check-Labels $ui.PageHost
        }
        $ui.Shell.LayoutTransform = [Windows.Media.Transform]::Identity
        $window.Width = 1000; $window.Height = 700; Click $state.Nav[0]
        Write-Host "Scale checks completed"
        foreach ($mode in 'Dark','Light') {
            Set-Theme $mode; Set-Backdrop; Pump
            Assert ($window.Resources['Ink'].Color -ne $window.Resources['Ground'].Color) 'Invisible text'
            Save-Screen $mode
        }
        Write-Host "Saved theme previews"
        Click $ui.Theme
        Assert ($state.Theme -eq 'Dark') 'Theme button'
        Click $state.Commands.otherproblem
        Assert ($state.Page -eq 4) 'Support route'
        Click $ui.Maximize; Pump; Assert ($window.WindowState -eq 'Maximized') 'Maximize'
        Click $ui.Maximize; Pump; Assert ($window.WindowState -eq 'Normal') 'Restore'
        # The unavailable ISO handler is a real, side-effect-free operation.
        Write-Host "Testing worker notifications"
        Click $state.Commands.DlServer2012; Wait-JobUi
        Assert ($ui.NoticeText.Text -eq $strings[73]) "Real notice: $($ui.NoticeText.Text)"
        Click $ui.Dismiss
        Assert ($ui.Notice.Visibility -eq 'Collapsed') 'Dismiss'
        $context.probe = [Collections.Concurrent.ConcurrentQueue[string]]::new()
        foreach ($id in @($actions.Keys)) {
            $actions[$id] = [scriptblock]::Create(('$probe.Enqueue("{0}")' -f $id))
        }
        Write-Host "Testing command dispatch"
        foreach ($id in $actions.Keys) {
            Click $state.Commands[$id]
            if ($id -eq 'otherproblem') {
                Assert ($state.Page -eq 4) 'Support route'
                continue
            }
            Wait-JobUi
            $received = ''; Assert ($context.probe.TryDequeue([ref]$received) -and $received -eq $id) "Command $id / $($ui.NoticeText.Text)"
        }
        $actions.github = {
            Start-Sleep -Milliseconds 220
            if ($mb.Invoke('Continue?', $app, 'YesNo', 'Information') -ne 'Yes') { throw 'Confirmation failed' }
            throw 'Test error'
        }
        Click $state.Commands.github
        Assert ($ui.Busy.IsIndeterminate -and !$ui.Run.IsEnabled) 'Busy state'
        Click $state.Nav[2]; Assert ($state.Page -eq 2) 'Navigation blocked by worker'
        Wait-JobUi; Assert ($ui.NoticeText.Text -match 'Test error') "Error state: $($ui.NoticeText.Text)"
        Write-Host "PASS $Culture | first window ${opened}ms | 20 navigation/layout checks ${layoutTime}ms | 41 commands, 16 choices"
    } finally { $window.Close() }
}
$entry = '[void]$window.ShowDialog()'
if ($source.IndexOf($entry) -lt 0 -or $source.IndexOf($entry) -ne $source.LastIndexOf($entry)) { throw 'Window entry point changed' }
& ([scriptblock]::Create($source.Replace($entry, '. $fixture')))
