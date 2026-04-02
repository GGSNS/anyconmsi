$msiUrl = "https://raw.githubusercontent.com/GGSNS/anyconmsi/main/anyconnect.msi"
$msiPath = "C:\ProgramData\AnyConnectDeploy\anyconnect.msi"
$Path = "C:\ProgramData\AnyConnectDeploy"

# Create directory if it doesn't exist
if (-not (Test-Path "C:\ProgramData\AnyConnectDeploy")) { 
    New-Item -Path "C:\ProgramData\AnyConnectDeploy" -ItemType Directory -Force 
}

# Download the MSI
Invoke-WebRequest -Uri $msiUrl -OutFile $msiPath -UseBasicParsing

# Install MSI silently
Start-Process msiexec.exe -ArgumentList "/i `"$msiPath`" /qn /norestart" -Wait

# Remove the downloaded MSI
if (Test-Path $msiPath) { Remove-Item $msiPath -Force }

# Remove deployment folder
$deployFolder = "C:\ProgramData\AnyConnectDeploy"
if (Test-Path $deployFolder) { Remove-Item $deployFolder -Recurse -Force }

# Delete the script itself if running from a file
if ($MyInvocation.MyCommand.Path) {
    Remove-Item $MyInvocation.MyCommand.Path -Force
    }