Start-Sleep -Seconds 5

function Map-Share ($Letter, $Path) {
    $CleanLetter = $Letter.TrimEnd(':')
    $DrivePath = "${CleanLetter}:"
    if (Test-Path $Letter) {
        (New-Object -ComObject WScript.Network).RemoveNetworkDrive($DrivePath, $True, $True)
    }
    (New-Object -ComObject WScript.Network).MapNetworkDrive($DrivePath, $Path)
}

$Token = [System.Security.Principal.WindowsIdentity]::GetCurrent()
$Groups = $Token.Groups | ForEach-Object { $_.Translate([System.Security.Principal.NTAccount]).Value }

# Map Public Drive
Map-Share -Letter "P:" -Path "\\DC01\Public"

# Map IT Department Drive
if ($Groups -contains "PEYTONLAB\IT") {
    Map-Share -Letter "T:" -Path "\\DC01\IT"
}

# Map Sales/Accounting Department Drive
if ($Groups -contains "PEYTONLAB\Sales") {
    Map-Share -Letter "S:" -Path "\\DC01\Accounting"
}

# Map HR Department Drive
if ($Groups -contains "PEYTONLAB\HR") {
    Map-Share -Letter "H:" -Path "\\DC01\HR"
}
