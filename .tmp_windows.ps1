Add-Type @"
using System;
using System.Text;
using System.Runtime.InteropServices;
public class W {
  public delegate bool EnumProc(IntPtr h, IntPtr l);
  [DllImport("user32.dll")] public static extern bool EnumWindows(EnumProc cb, IntPtr l);
  [DllImport("user32.dll")] public static extern int GetWindowTextW(IntPtr h, StringBuilder s, int n);
  [DllImport("user32.dll")] public static extern bool IsWindowVisible(IntPtr h);
  [DllImport("user32.dll")] public static extern uint GetWindowThreadProcessId(IntPtr h, out uint pid);
}
"@
$target = (Get-Process maintenancemanager | Select-Object -First 1).Id
$cb = [W+EnumProc]{
  param($h, $l)
  $pid2 = 0
  [W]::GetWindowThreadProcessId($h, [ref]$pid2) | Out-Null
  if ($pid2 -eq $target) {
    $sb = New-Object System.Text.StringBuilder 512
    [W]::GetWindowTextW($h, $sb, 512) | Out-Null
    Write-Output ("handle={0} visible={1} title='{2}'" -f $h, [W]::IsWindowVisible($h), $sb.ToString())
  }
  return $true
}
[W]::EnumWindows($cb, [IntPtr]::Zero) | Out-Null
