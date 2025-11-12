# Define VM parameters
$vmName = "UbuntuVMAutomationVB"
$vmRAM = 2048
$vmCPU = 1
$vmDiskSize = 10240  # in MB
$vmISOPath = "D:\OS Setup\ubuntu-20.04.6-desktop-amd64.iso" 
$vmDiskPath = "$env:USERPROFILE\VirtualBox VMs\$vmName\$vmName.vdi"


VBoxManage createvm --name $vmName --register

VBoxManage modifyvm $vmName --memory $vmRAM --cpus $vmCPU --ostype Ubuntu_64


VBoxManage createmedium disk --filename $vmDiskPath --size $vmDiskSize --format VDI
VBoxManage storagectl $vmName --name "SATA Controller" --add sata --controller IntelAhci
VBoxManage storageattach $vmName --storagectl "SATA Controller" --port 0 --device 0 --type hdd --medium $vmDiskPath

VBoxManage storagectl $vmName --name "IDE Controller" --add ide
VBoxManage storageattach $vmName --storagectl "IDE Controller" --port 0 --device 0 --type dvddrive --medium $vmISOPath


VBoxManage modifyvm $vmName --boot1 dvd --boot2 disk


VBoxManage modifyvm $vmName --graphicscontroller vboxvga --vram 16 --gui

Write-Host "VM '$vmName' created successfully. You can now start it with:"
Write-Host "VBoxManage startvm $vmName --type gui"