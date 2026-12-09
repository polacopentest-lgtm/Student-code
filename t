Monitor 1
S/N: BR-07RN70-67501-53D-39AH
Ativo Fixo: 140721  
Monitor 2
S/N: BR-07RN70-67501-52D-28QM
Ativo Fixo: 140544  
Monitor 3
S/N: BR-07RN70-67501-53D-3PTM
Ativo Fixo: 140726  
Monitor 4
S/N: BR-0FCPFK-07591-57U-2L4M
Ativo Fixo: 140780





$pasta = "C:\Users\NOME_DELE"
New-Item -ItemType Directory -Path C:\Temp -Force | Out-Null

reg load HKU\ELE "$pasta\NTUSER.DAT"
reg export HKU\ELE\Printers C:\Temp\printers_dele.reg /y

"--- Conexões de impressora dele ---"
Get-ChildItem "Registry::HKEY_USERS\ELE\Printers\Connections" -ErrorAction SilentlyContinue | Select-Object PSChildName

"--- Impressora padrão dele ---"
(Get-ItemProperty "Registry::HKEY_USERS\ELE\Software\Microsoft\Windows NT\CurrentVersion\Windows" -ErrorAction SilentlyContinue).Device

"--- Impressoras e drivers da máquina ---"
Get-Printer | Select-Object Name, DriverName, PortName
Get-PrinterDriver | Where-Object Name -match "PS|PostScript" | Select-Object Name, Manufacturer

[gc]::Collect()
reg unload HKU\ELE