# Local status only. Never export keys, device names or user identities.
$state = [ordered]@{Antivirus=$null; RealTime=$null; Domain=$null; Private=$null; Public=$null; DriveProtection=$null}
try {
    $mp = Get-MpComputerStatus -ErrorAction Stop
    $state.Antivirus = $mp.AntivirusEnabled
    $state.RealTime = $mp.RealTimeProtectionEnabled
} catch { Write-Warning 'Defender status unavailable.' }
try {
    foreach ($p in Get-NetFirewallProfile -PolicyStore ActiveStore -ErrorAction Stop) {
        if ($p.Name -in 'Domain','Private','Public') {
            if ([string]$p.Enabled -in 'True','False') {
                $state[$p.Name] = ([string]$p.Enabled -eq 'True')
            }
        }
    }
} catch { Write-Warning 'Firewall status unavailable.' }
try {
    $status = [string](Get-BitLockerVolume -MountPoint $env:SystemDrive -ErrorAction Stop).ProtectionStatus
    if ($status -in 'On','Off') { $state.DriveProtection = ($status -eq 'On') }
} catch { Write-Warning 'Drive protection status unavailable.' }
$state.GetEnumerator() | ForEach-Object {
    [pscustomobject]@{control=$_.Key; enabled=$_.Value}
} | ConvertTo-Json
