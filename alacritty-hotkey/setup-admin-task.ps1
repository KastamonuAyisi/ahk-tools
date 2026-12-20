$ErrorActionPreference = 'Stop'
$log = Join-Path $PSScriptRoot 'setup-task.log'
try {
    $exe = Join-Path $env:LOCALAPPDATA 'Programs\Alacritty\alacritty.exe'
    if (-not (Test-Path -LiteralPath $exe)) { throw "Alacritty bulunamadi: $exe" }
    $user = "$env:USERDOMAIN\$env:USERNAME"
    $action = New-ScheduledTaskAction -Execute $exe -Argument ('--working-directory "' + $env:USERPROFILE + '"')
    $principal = New-ScheduledTaskPrincipal -UserId $user -LogonType Interactive -RunLevel Highest
    $settings = New-ScheduledTaskSettingsSet -AllowStartIfOnBatteries -DontStopIfGoingOnBatteries -MultipleInstances Parallel -ExecutionTimeLimit ([TimeSpan]::Zero)
    $task = Register-ScheduledTask -TaskName 'AlacrittyAdmin' -Action $action -Principal $principal -Settings $settings -Force
    Add-Content -LiteralPath $log -Value ("OK " + (Get-Date -Format 'yyyy-MM-dd HH:mm:ss') + " | task=" + $task.TaskName + " user=" + $user + " runlevel=" + $task.Principal.RunLevel) -Encoding UTF8
} catch {
    Add-Content -LiteralPath $log -Value ("FAIL " + (Get-Date -Format 'yyyy-MM-dd HH:mm:ss') + " | " + $_.Exception.Message) -Encoding UTF8
}
