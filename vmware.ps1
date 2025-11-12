# Define VM parameters
$vmName = "UbuntuVMautomation"
$vmPath = "D:\virtual_machines\ubuntuautomation"
$isoPath = "D:\OS Setup\ubuntu-20.04.6-desktop-amd64.iso"  
$vmxFile = "$vmPath\$vmName.vmx"
$dataDiskPath = "$vmPath\data_disk.vmdk"

New-Item -ItemType Directory -Path $vmPath -Force


$vmxContent = @"
.encoding = "UTF-8"
config.version = "8"
virtualHW.version = "16"
memsize = "2048"
numvcpus = "1"
displayName = "$vmName"
guestOS = "ubuntu-64"
ide0:0.present = "TRUE"
ide0:0.fileName = "ubuntu.vmdk"
ide1:0.present = "TRUE"
ide1:0.fileName = "$isoPath"
ide1:0.deviceType = "cdrom-image"
ethernet0.present = "TRUE"
ethernet0.connectionType = "nat"
ethernet0.virtualDev = "e1000"
ethernet0.addressType = "generated"
usb.present = "TRUE"
sound.present = "TRUE"
"@

$vmxContent | Out-File -FilePath $vmxFile -Encoding ASCII

#
& "C:\Program Files (x86)\VMware\VMware Workstation\vmware-vdiskmanager.exe" -c -s 20GB -a ide -t 0 "$vmPath\ubuntu.vmdk"

& "C:\Program Files (x86)\VMware\VMware Workstation\vmware-vdiskmanager.exe" -c -s 10GB -a ide -t 0 $dataDiskPath


Add-Content -Path $vmxFile -Value @"
ide0:1.present = "TRUE"
ide0:1.fileName = "$dataDiskPath"
ide0:1.deviceType = "disk"
"@

Write-Host "VM created at $vmPath. You can now start it from VMware Workstation."