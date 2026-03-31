param(
    [Parameter(Mandatory=$true, Position=0)]
    [string]$Message,

    [Parameter(Position=1)]
    [string]$Title = "Agent Notification"
)

Add-Type -AssemblyName System.Windows.Forms

$icon = New-Object System.Windows.Forms.NotifyIcon
$icon.Icon = [System.Drawing.SystemIcons]::Information
$icon.Visible = $true

try {
    $icon.ShowBalloonTip(5000, $Title, $Message, [System.Windows.Forms.ToolTipIcon]::Info)
    Start-Sleep -Seconds 6
} finally {
    $icon.Dispose()
}
