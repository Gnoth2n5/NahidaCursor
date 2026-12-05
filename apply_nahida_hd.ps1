$dir = $PSScriptRoot
$regPath = "HKCU:\Control Panel\Cursors"

$map = @{
    "Arrow"       = "normal select.ani"
    "Help"        = "help.ani"
    "AppStarting" = "wib (work in background).ani"
    "Wait"        = "busy.ani"
    "Crosshair"   = "precision.cur"
    "IBeam"       = "text.ani"
    "NWPen"       = "handwrite.ani"
    "No"          = "unavailable.ani"
    "SizeNS"      = "vertical.ani"
    "SizeWE"      = "horizontal.ani"
    "SizeNWSE"    = "diagonal1.ani"
    "SizeNESW"    = "diagonal2.ani"
    "SizeAll"     = "move.ani"
    "UpArrow"     = "alt.ani"
    "Hand"        = "link.ani"
    "Pin"         = "location.cur"
    "Person"      = "person.cur"
}

Set-ItemProperty -Path $regPath -Name "(Default)" -Value "Nahida HD (96x96)"
foreach ($kv in $map.GetEnumerator()) {
    $full = Join-Path $dir $kv.Value
    if (-not (Test-Path $full)) {
        Write-Error "Missing cursor file: $full"
        exit 1
    }
    Set-ItemProperty -Path $regPath -Name $kv.Key -Value $full
}

Add-Type -TypeDefinition @"
using System;
using System.Runtime.InteropServices;
public class WinCursor {
    [DllImport("user32.dll", SetLastError = true)]
    public static extern bool SystemParametersInfo(uint uiAction, uint uiParam, IntPtr pvParam, uint fWinIni);
}
"@
[WinCursor]::SystemParametersInfo(0x0057, 0, [IntPtr]::Zero, 0x03) | Out-Null

Write-Host "Applied Nahida HD cursors from: $dir"
Write-Host "Active Arrow = $((Get-ItemProperty $regPath).Arrow)"
