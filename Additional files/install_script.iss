;InnoSetupVersion=5.5.7

[Setup]
AppName=TenBlue for Windows 7/8.1/10
AppId={{9EC22D1C-B16D-4FBF-B32D-E4206233DF2A}
AppVersion=4.0
AppPublisher=Carborunda
DefaultDirName={pf}\TenBlue
UninstallDisplayIcon={uninstallexe}
UninstallDisplayName=TenBlue for Windows 7/8.1/10
OutputBaseFilename=TenBlue
Compression=lzma2
ExtraDiskSpaceRequired=536870912
DisableDirPage=auto
DisableProgramGroupPage=yes
WizardImageFile=embedded\WizardImage0.bmp
WizardSmallImageFile=embedded\WizardSmallImage0.bmp

[Files]
Source: "{app}\PrepareFiles.bat"; DestDir: "{app}"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\RefreshIcons.bat"; DestDir: "{app}"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\ResHacker.exe"; DestDir: "{app}"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\ResPatcher_x64.exe"; DestDir: "{app}"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\ResPatcher_x86.exe"; DestDir: "{app}"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\SignTool.exe"; DestDir: "{app}"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\accessibilitycpl.dll.res"; DestDir: "{app}\Resources\Windows\System32"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\accessibilitycpl.dll.res"; DestDir: "{app}\Resources\Windows\SysWOW64"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\aclui.dll,1.res"; DestDir: "{app}\Resources\Windows\System32"; DestName: "aclui.dll.res"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\aclui.dll,1.res"; DestDir: "{app}\Resources\Windows\SysWOW64"; DestName: "aclui.dll.res"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\ActionCenter.dll,1.res"; DestDir: "{app}\Resources\Windows\System32"; DestName: "ActionCenter.dll.res"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\ActionCenter.dll,1.res"; DestDir: "{app}\Resources\Windows\SysWOW64"; DestName: "ActionCenter.dll.res"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\ActionCenterCPL.dll.res"; DestDir: "{app}\Resources\Windows\System32"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\ActionCenterCPL.dll.res"; DestDir: "{app}\Resources\Windows\SysWOW64"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\appwiz.cpl.res"; DestDir: "{app}\Resources\Windows\System32"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\appwiz.cpl.res"; DestDir: "{app}\Resources\Windows\SysWOW64"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\audiosrv.dll.res"; DestDir: "{app}\Resources\Windows\System32"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\audiosrv.dll.res"; DestDir: "{app}\Resources\Windows\SysWOW64"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\autoplay.dll.res"; DestDir: "{app}\Resources\Windows\System32"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\autoplay.dll.res"; DestDir: "{app}\Resources\Windows\SysWOW64"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\baaupdate.exe.res"; DestDir: "{app}\Resources\Windows\System32"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\baaupdate.exe.res"; DestDir: "{app}\Resources\Windows\SysWOW64"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\batmeter.dll,1.res"; DestDir: "{app}\Resources\Windows\System32"; DestName: "batmeter.dll.res"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\batmeter.dll,1.res"; DestDir: "{app}\Resources\Windows\SysWOW64"; DestName: "batmeter.dll.res"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\batt.dll.res"; DestDir: "{app}\Resources\Windows\System32"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\batt.dll.res"; DestDir: "{app}\Resources\Windows\SysWOW64"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\bdechangepin.exe.res"; DestDir: "{app}\Resources\Windows\System32"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\bdechangepin.exe.res"; DestDir: "{app}\Resources\Windows\SysWOW64"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\BdeHdCfg.exe.res"; DestDir: "{app}\Resources\Windows\System32"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\BdeHdCfg.exe.res"; DestDir: "{app}\Resources\Windows\SysWOW64"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\BdeUnlockWizard.exe.res"; DestDir: "{app}\Resources\Windows\System32"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\BdeUnlockWizard.exe.res"; DestDir: "{app}\Resources\Windows\SysWOW64"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\BitLockerWizard.exe.res"; DestDir: "{app}\Resources\Windows\System32"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\BitLockerWizard.exe.res"; DestDir: "{app}\Resources\Windows\SysWOW64"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\BitLockerWizardElev.exe.res"; DestDir: "{app}\Resources\Windows\System32"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\BitLockerWizardElev.exe.res"; DestDir: "{app}\Resources\Windows\SysWOW64"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\cleanmgr.exe.res"; DestDir: "{app}\Resources\Windows\System32"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\cleanmgr.exe.res"; DestDir: "{app}\Resources\Windows\SysWOW64"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\cmd.exe.res"; DestDir: "{app}\Resources\Windows\System32"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\cmd.exe.res"; DestDir: "{app}\Resources\Windows\SysWOW64"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\colorcpl.exe.res"; DestDir: "{app}\Resources\Windows\System32"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\colorcpl.exe.res"; DestDir: "{app}\Resources\Windows\SysWOW64"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\colorui.dll.res"; DestDir: "{app}\Resources\Windows\System32"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\colorui.dll.res"; DestDir: "{app}\Resources\Windows\SysWOW64"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\ComputerDefaults.exe.res"; DestDir: "{app}\Resources\Windows\System32"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\ComputerDefaults.exe.res"; DestDir: "{app}\Resources\Windows\SysWOW64"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\connect.dll.res"; DestDir: "{app}\Resources\Windows\System32"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\connect.dll.res"; DestDir: "{app}\Resources\Windows\SysWOW64"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\console.dll.res"; DestDir: "{app}\Resources\Windows\System32"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\console.dll.res"; DestDir: "{app}\Resources\Windows\SysWOW64"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\control.exe.res"; DestDir: "{app}\Resources\Windows\System32"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\control.exe.res"; DestDir: "{app}\Resources\Windows\SysWOW64"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\cscui.dll.res"; DestDir: "{app}\Resources\Windows\System32"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\cscui.dll.res"; DestDir: "{app}\Resources\Windows\SysWOW64"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\dccw.exe.res"; DestDir: "{app}\Resources\Windows\System32"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\dccw.exe.res"; DestDir: "{app}\Resources\Windows\SysWOW64"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\ddores.dll,1.res"; DestDir: "{app}\Resources\Windows\System32"; DestName: "ddores.dll.res"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\ddores.dll,1.res"; DestDir: "{app}\Resources\Windows\SysWOW64"; DestName: "ddores.dll.res"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\Defrag.exe.res"; DestDir: "{app}\Resources\Windows\System32"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\Defrag.exe.res"; DestDir: "{app}\Resources\Windows\SysWOW64"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\desk.cpl.res"; DestDir: "{app}\Resources\Windows\System32"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\desk.cpl.res"; DestDir: "{app}\Resources\Windows\SysWOW64"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\DeviceCenter.dll.res"; DestDir: "{app}\Resources\Windows\System32"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\DeviceCenter.dll.res"; DestDir: "{app}\Resources\Windows\SysWOW64"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\DeviceEject.exe.res"; DestDir: "{app}\Resources\Windows\System32"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\DeviceEject.exe.res"; DestDir: "{app}\Resources\Windows\SysWOW64"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\devmgr.dll,1.res"; DestDir: "{app}\Resources\Windows\System32"; DestName: "devmgr.dll.res"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\devmgr.dll,1.res"; DestDir: "{app}\Resources\Windows\SysWOW64"; DestName: "devmgr.dll.res"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\dfrgui.exe.res"; DestDir: "{app}\Resources\Windows\System32"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\dfrgui.exe.res"; DestDir: "{app}\Resources\Windows\SysWOW64"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\DiagCpl.dll.res"; DestDir: "{app}\Resources\Windows\System32"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\DiagCpl.dll.res"; DestDir: "{app}\Resources\Windows\SysWOW64"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\Display.dll,1.res"; DestDir: "{app}\Resources\Windows\System32"; DestName: "Display.dll.res"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\Display.dll,1.res"; DestDir: "{app}\Resources\Windows\SysWOW64"; DestName: "Display.dll.res"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\DisplaySwitch.exe,1.res"; DestDir: "{app}\Resources\Windows\System32"; DestName: "DisplaySwitch.exe.res"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\DisplaySwitch.exe,1.res"; DestDir: "{app}\Resources\Windows\SysWOW64"; DestName: "DisplaySwitch.exe.res"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\dmdskres.dll,1.res"; DestDir: "{app}\Resources\Windows\System32"; DestName: "dmdskres.dll.res"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\dmdskres.dll,1.res"; DestDir: "{app}\Resources\Windows\SysWOW64"; DestName: "dmdskres.dll.res"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\DxpTaskSync.dll.res"; DestDir: "{app}\Resources\Windows\System32"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\DxpTaskSync.dll.res"; DestDir: "{app}\Resources\Windows\SysWOW64"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\EaseOfAccessDialog.exe.res"; DestDir: "{app}\Resources\Windows\System32"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\EaseOfAccessDialog.exe.res"; DestDir: "{app}\Resources\Windows\SysWOW64"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\explorer.exe.res"; DestDir: "{app}\Resources\Windows"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\explorer.exe.res"; DestDir: "{app}\Resources\Windows\System32"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\explorer.exe.res"; DestDir: "{app}\Resources\Windows\SysWOW64"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\Faultrep.dll.res"; DestDir: "{app}\Resources\Windows\System32"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\Faultrep.dll.res"; DestDir: "{app}\Resources\Windows\SysWOW64"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\FileHistory.exe.res"; DestDir: "{app}\Resources\Windows\System32"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\FileHistory.exe.res"; DestDir: "{app}\Resources\Windows\SysWOW64"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\FirewallControlPanel.dll.res"; DestDir: "{app}\Resources\Windows\System32"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\FirewallControlPanel.dll.res"; DestDir: "{app}\Resources\Windows\SysWOW64"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\fontext.dll.res"; DestDir: "{app}\Resources\Windows\System32"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\fontext.dll.res"; DestDir: "{app}\Resources\Windows\SysWOW64"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\fvecpl.dll.res"; DestDir: "{app}\Resources\Windows\System32"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\fvecpl.dll.res"; DestDir: "{app}\Resources\Windows\SysWOW64"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\gameux.dll.res"; DestDir: "{app}\Resources\Windows\System32"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\gameux.dll.res"; DestDir: "{app}\Resources\Windows\SysWOW64"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\HelpPane.exe.res"; DestDir: "{app}\Resources\Windows"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\HelpPane.exe.res"; DestDir: "{app}\Resources\Windows\System32"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\HelpPane.exe.res"; DestDir: "{app}\Resources\Windows\SysWOW64"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\hh.exe.res"; DestDir: "{app}\Resources\Windows"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\hh.exe.res"; DestDir: "{app}\Resources\Windows\System32"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\hh.exe.res"; DestDir: "{app}\Resources\Windows\SysWOW64"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\ieframe.dll.res"; DestDir: "{app}\Resources\Windows\System32"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\ieframe.dll.res"; DestDir: "{app}\Resources\Windows\SysWOW64"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Program Files\Internet Explorer\ieinstal.exe.res"; DestDir: "{app}\Resources\Program Files\Internet Explorer"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Program Files (x86)\Internet Explorer\ieinstal.exe.res"; DestDir: "{app}\Resources\Program Files (x86)\Internet Explorer"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Program Files\Internet Explorer\ielowutil.exe.res"; DestDir: "{app}\Resources\Program Files\Internet Explorer"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Program Files (x86)\Internet Explorer\ielowutil.exe.res"; DestDir: "{app}\Resources\Program Files (x86)\Internet Explorer"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Program Files\Internet Explorer\iexplore.exe.res"; DestDir: "{app}\Resources\Program Files\Internet Explorer"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Program Files (x86)\Internet Explorer\iexplore.exe.res"; DestDir: "{app}\Resources\Program Files (x86)\Internet Explorer"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\imageres.dll,1.res"; DestDir: "{app}\Resources\Windows\System32"; DestName: "imageres.dll.res"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\imageres.dll,1.res"; DestDir: "{app}\Resources\Windows\SysWOW64"; DestName: "imageres.dll.res"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\imagesp1.dll.res"; DestDir: "{app}\Resources\Windows\System32"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\imagesp1.dll.res"; DestDir: "{app}\Resources\Windows\SysWOW64"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Program Files\Windows Photo Viewer\ImagingDevices.exe.res"; DestDir: "{app}\Resources\Program Files\Windows Photo Viewer"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Program Files (x86)\Windows Photo Viewer\ImagingDevices.exe.res"; DestDir: "{app}\Resources\Program Files (x86)\Windows Photo Viewer"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\inetcpl.cpl.res"; DestDir: "{app}\Resources\Windows\System32"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\inetcpl.cpl.res"; DestDir: "{app}\Resources\Windows\SysWOW64"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\intl.cpl.res"; DestDir: "{app}\Resources\Windows\System32"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\intl.cpl.res"; DestDir: "{app}\Resources\Windows\SysWOW64"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\irprops.cpl.res"; DestDir: "{app}\Resources\Windows\System32"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\irprops.cpl.res"; DestDir: "{app}\Resources\Windows\SysWOW64"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\iscsicli.exe.res"; DestDir: "{app}\Resources\Windows\System32"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\iscsicli.exe.res"; DestDir: "{app}\Resources\Windows\SysWOW64"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\iscsicpl.dll.res"; DestDir: "{app}\Resources\Windows\System32"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\iscsicpl.dll.res"; DestDir: "{app}\Resources\Windows\SysWOW64"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\isoburn.exe.res"; DestDir: "{app}\Resources\Windows\System32"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\isoburn.exe.res"; DestDir: "{app}\Resources\Windows\SysWOW64"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\joy.cpl,1.res"; DestDir: "{app}\Resources\Windows\System32"; DestName: "joy.cpl.res"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\joy.cpl,1.res"; DestDir: "{app}\Resources\Windows\SysWOW64"; DestName: "joy.cpl.res"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\LocationNotifications.exe.res"; DestDir: "{app}\Resources\Windows\System32"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\LocationNotifications.exe.res"; DestDir: "{app}\Resources\Windows\SysWOW64"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\main.cpl.res"; DestDir: "{app}\Resources\Windows\System32"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\main.cpl.res"; DestDir: "{app}\Resources\Windows\SysWOW64"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\MdSched.exe.res"; DestDir: "{app}\Resources\Windows\System32"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\MdSched.exe.res"; DestDir: "{app}\Resources\Windows\SysWOW64"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\migwiz\MigSetup.exe.res"; DestDir: "{app}\Resources\Windows\System32\migwiz"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\migwiz\MigSetup.exe.res"; DestDir: "{app}\Resources\Windows\SysWOW64\migwiz"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\migwiz\migwiz.exe.res"; DestDir: "{app}\Resources\Windows\System32\migwiz"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\migwiz\migwiz.exe.res"; DestDir: "{app}\Resources\Windows\SysWOW64\migwiz"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\mmc.exe.res"; DestDir: "{app}\Resources\Windows\System32"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\mmc.exe.res"; DestDir: "{app}\Resources\Windows\SysWOW64"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\mmcshext.dll.res"; DestDir: "{app}\Resources\Windows\System32"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\mmcshext.dll.res"; DestDir: "{app}\Resources\Windows\SysWOW64"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\mmres.dll,1.res"; DestDir: "{app}\Resources\Windows\System32"; DestName: "mmres.dll.res"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\mmres.dll,1.res"; DestDir: "{app}\Resources\Windows\SysWOW64"; DestName: "mmres.dll.res"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\mmsys.cpl,1.res"; DestDir: "{app}\Resources\Windows\System32"; DestName: "mmsys.cpl.res"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\mmsys.cpl,1.res"; DestDir: "{app}\Resources\Windows\SysWOW64"; DestName: "mmsys.cpl.res"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\mobsync.exe.res"; DestDir: "{app}\Resources\Windows\System32"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\mobsync.exe.res"; DestDir: "{app}\Resources\Windows\SysWOW64"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\modemui.dll.res"; DestDir: "{app}\Resources\Windows\System32"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\modemui.dll.res"; DestDir: "{app}\Resources\Windows\SysWOW64"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\msconfig.exe.res"; DestDir: "{app}\Resources\Windows\System32"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\msconfig.exe.res"; DestDir: "{app}\Resources\Windows\SysWOW64"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\msinfo32.exe.res"; DestDir: "{app}\Resources\Windows\System32"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\msinfo32.exe.res"; DestDir: "{app}\Resources\Windows\SysWOW64"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\mstsc.exe.res"; DestDir: "{app}\Resources\Windows\System32"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\mstsc.exe.res"; DestDir: "{app}\Resources\Windows\SysWOW64"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\msxml3.dll.res"; DestDir: "{app}\Resources\Windows\System32"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\msxml3.dll.res"; DestDir: "{app}\Resources\Windows\SysWOW64"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\mydocs.dll.res"; DestDir: "{app}\Resources\Windows\System32"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\mydocs.dll.res"; DestDir: "{app}\Resources\Windows\SysWOW64"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\netcenter.dll.res"; DestDir: "{app}\Resources\Windows\System32"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\netcenter.dll.res"; DestDir: "{app}\Resources\Windows\SysWOW64"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\networkexplorer.dll,1.res"; DestDir: "{app}\Resources\Windows\System32"; DestName: "networkexplorer.dll.res"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\networkexplorer.dll,1.res"; DestDir: "{app}\Resources\Windows\SysWOW64"; DestName: "networkexplorer.dll.res"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\newdev.dll,1.res"; DestDir: "{app}\Resources\Windows\System32"; DestName: "newdev.dll.res"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\newdev.dll,1.res"; DestDir: "{app}\Resources\Windows\SysWOW64"; DestName: "newdev.dll.res"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\notepad.exe.res"; DestDir: "{app}\Resources\Windows"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\notepad.exe.res"; DestDir: "{app}\Resources\Windows\System32"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\notepad.exe.res"; DestDir: "{app}\Resources\Windows\SysWOW64"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\ntshrui.dll.res"; DestDir: "{app}\Resources\Windows\System32"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\ntshrui.dll.res"; DestDir: "{app}\Resources\Windows\SysWOW64"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\OptionalFeatures.exe.res"; DestDir: "{app}\Resources\Windows\System32"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\OptionalFeatures.exe.res"; DestDir: "{app}\Resources\Windows\SysWOW64"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\osk.exe.res"; DestDir: "{app}\Resources\Windows\System32"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\osk.exe.res"; DestDir: "{app}\Resources\Windows\SysWOW64"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\PerfCenterCPL.dll.res"; DestDir: "{app}\Resources\Windows\System32"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\PerfCenterCPL.dll.res"; DestDir: "{app}\Resources\Windows\SysWOW64"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Program Files\Windows Photo Viewer\PhotoAcq.dll.res"; DestDir: "{app}\Resources\Program Files\Windows Photo Viewer"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Program Files (x86)\Windows Photo Viewer\PhotoAcq.dll.res"; DestDir: "{app}\Resources\Program Files (x86)\Windows Photo Viewer"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\photowiz.dll.res"; DestDir: "{app}\Resources\Windows\System32"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\photowiz.dll.res"; DestDir: "{app}\Resources\Windows\SysWOW64"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\pnidui.dll,1.res"; DestDir: "{app}\Resources\Windows\System32"; DestName: "pnidui.dll.res"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\pnidui.dll,1.res"; DestDir: "{app}\Resources\Windows\SysWOW64"; DestName: "pnidui.dll.res"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\migwiz\PostMig.exe.res"; DestDir: "{app}\Resources\Windows\System32\migwiz"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\migwiz\PostMig.exe.res"; DestDir: "{app}\Resources\Windows\SysWOW64\migwiz"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\powercfg.cpl.res"; DestDir: "{app}\Resources\Windows\System32"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\powercfg.cpl.res"; DestDir: "{app}\Resources\Windows\SysWOW64"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\powercpl.dll.res"; DestDir: "{app}\Resources\Windows\System32"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\powercpl.dll.res"; DestDir: "{app}\Resources\Windows\SysWOW64"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\WindowsPowerShell\v1.0\powershell.exe.res"; DestDir: "{app}\Resources\Windows\System32\WindowsPowerShell\v1.0"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\WindowsPowerShell\v1.0\powershell.exe.res"; DestDir: "{app}\Resources\Windows\SysWOW64\WindowsPowerShell\v1.0"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\psr.exe.res"; DestDir: "{app}\Resources\Windows\System32"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\psr.exe.res"; DestDir: "{app}\Resources\Windows\SysWOW64"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\regedit.exe.res"; DestDir: "{app}\Resources\Windows"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\regedit.exe.res"; DestDir: "{app}\Resources\Windows\System32"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\regedit.exe.res"; DestDir: "{app}\Resources\Windows\SysWOW64"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\remotepg.dll.res"; DestDir: "{app}\Resources\Windows\System32"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\remotepg.dll.res"; DestDir: "{app}\Resources\Windows\SysWOW64"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\rstrui.exe.res"; DestDir: "{app}\Resources\Windows\System32"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\rstrui.exe.res"; DestDir: "{app}\Resources\Windows\SysWOW64"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\Speech\SpeechUX\sapi.cpl.res"; DestDir: "{app}\Resources\Windows\System32\Speech\SpeechUX"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\Speech\SpeechUX\sapi.cpl.res"; DestDir: "{app}\Resources\Windows\SysWOW64\Speech\SpeechUX"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\sdcpl.dll.res"; DestDir: "{app}\Resources\Windows\System32"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\sdcpl.dll.res"; DestDir: "{app}\Resources\Windows\SysWOW64"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\sendmail.dll,1.res"; DestDir: "{app}\Resources\Windows\System32"; DestName: "sendmail.dll.res"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\sendmail.dll,1.res"; DestDir: "{app}\Resources\Windows\SysWOW64"; DestName: "sendmail.dll.res"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\SensorsCpl.dll,1.res"; DestDir: "{app}\Resources\Windows\System32"; DestName: "SensorsCpl.dll.res"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\SensorsCpl.dll,1.res"; DestDir: "{app}\Resources\Windows\SysWOW64"; DestName: "SensorsCpl.dll.res"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\sethc.exe.res"; DestDir: "{app}\Resources\Windows\System32"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\sethc.exe.res"; DestDir: "{app}\Resources\Windows\SysWOW64"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\en-US\setupapi.dll.mui,1.res"; DestDir: "{app}\Resources\Windows\System32\en-US"; DestName: "setupapi.dll.mui.res"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\en-US\setupapi.dll.mui,1.res"; DestDir: "{app}\Resources\Windows\SysWOW64\en-US"; DestName: "setupapi.dll.mui.res"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\en-US\shell32.dll.mui,1.res"; DestDir: "{app}\Resources\Windows\System32\en-US"; DestName: "shell32.dll.mui.res"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\en-US\shell32.dll.mui,1.res"; DestDir: "{app}\Resources\Windows\SysWOW64\en-US"; DestName: "shell32.dll.mui.res"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Program Files\Windows Sidebar\sidebar.exe.res"; DestDir: "{app}\Resources\Program Files\Windows Sidebar"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Program Files (x86)\Windows Sidebar\sidebar.exe.res"; DestDir: "{app}\Resources\Program Files (x86)\Windows Sidebar"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\slui.exe.res"; DestDir: "{app}\Resources\Windows\System32"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\slui.exe.res"; DestDir: "{app}\Resources\Windows\SysWOW64"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\SndVol.exe.res"; DestDir: "{app}\Resources\Windows\System32"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\SndVol.exe.res"; DestDir: "{app}\Resources\Windows\SysWOW64"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\SndVolSSO.dll,1.res"; DestDir: "{app}\Resources\Windows\System32"; DestName: "SndVolSSO.dll.res"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\SndVolSSO.dll,1.res"; DestDir: "{app}\Resources\Windows\SysWOW64"; DestName: "SndVolSSO.dll.res"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\SoundRecorder.exe.res"; DestDir: "{app}\Resources\Windows\System32"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\SoundRecorder.exe.res"; DestDir: "{app}\Resources\Windows\SysWOW64"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\SpaceControl.dll.res"; DestDir: "{app}\Resources\Windows\System32"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\SpaceControl.dll.res"; DestDir: "{app}\Resources\Windows\SysWOW64"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\Speech\SpeechUX\SpeechUX.dll.res"; DestDir: "{app}\Resources\Windows\System32\Speech\SpeechUX"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\Speech\SpeechUX\SpeechUX.dll.res"; DestDir: "{app}\Resources\Windows\SysWOW64\Speech\SpeechUX"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\Speech\SpeechUX\speechuxcpl.dll.res"; DestDir: "{app}\Resources\Windows\System32\Speech\SpeechUX"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\Speech\SpeechUX\speechuxcpl.dll.res"; DestDir: "{app}\Resources\Windows\SysWOW64\Speech\SpeechUX"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\Speech\SpeechUX\SpeechUXWiz.exe.res"; DestDir: "{app}\Resources\Windows\System32\Speech\SpeechUX"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\Speech\SpeechUX\SpeechUXWiz.exe.res"; DestDir: "{app}\Resources\Windows\SysWOW64\Speech\SpeechUX"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\srchadmin.dll.res"; DestDir: "{app}\Resources\Windows\System32"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\srchadmin.dll.res"; DestDir: "{app}\Resources\Windows\SysWOW64"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\srcore.dll.res"; DestDir: "{app}\Resources\Windows\System32"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\srcore.dll.res"; DestDir: "{app}\Resources\Windows\SysWOW64"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\srrstr.dll.res"; DestDir: "{app}\Resources\Windows\System32"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\srrstr.dll.res"; DestDir: "{app}\Resources\Windows\SysWOW64"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\sud.dll.res"; DestDir: "{app}\Resources\Windows\System32"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\sud.dll.res"; DestDir: "{app}\Resources\Windows\SysWOW64"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\SyncCenter.dll,1.res"; DestDir: "{app}\Resources\Windows\System32"; DestName: "SyncCenter.dll.res"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\SyncCenter.dll,1.res"; DestDir: "{app}\Resources\Windows\SysWOW64"; DestName: "SyncCenter.dll.res"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\syncui.dll.res"; DestDir: "{app}\Resources\Windows\System32"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\syncui.dll.res"; DestDir: "{app}\Resources\Windows\SysWOW64"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\sysdm.cpl.res"; DestDir: "{app}\Resources\Windows\System32"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\sysdm.cpl.res"; DestDir: "{app}\Resources\Windows\SysWOW64"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\SystemPropertiesAdvanced.exe.res"; DestDir: "{app}\Resources\Windows\System32"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\SystemPropertiesAdvanced.exe.res"; DestDir: "{app}\Resources\Windows\SysWOW64"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\SystemPropertiesComputerName.exe.res"; DestDir: "{app}\Resources\Windows\System32"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\SystemPropertiesComputerName.exe.res"; DestDir: "{app}\Resources\Windows\SysWOW64"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\SystemPropertiesDataExecutionPrevention.exe.res"; DestDir: "{app}\Resources\Windows\System32"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\SystemPropertiesDataExecutionPrevention.exe.res"; DestDir: "{app}\Resources\Windows\SysWOW64"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\SystemPropertiesHardware.exe.res"; DestDir: "{app}\Resources\Windows\System32"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\SystemPropertiesHardware.exe.res"; DestDir: "{app}\Resources\Windows\SysWOW64"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\SystemPropertiesPerformance.exe.res"; DestDir: "{app}\Resources\Windows\System32"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\SystemPropertiesPerformance.exe.res"; DestDir: "{app}\Resources\Windows\SysWOW64"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\SystemPropertiesProtection.exe.res"; DestDir: "{app}\Resources\Windows\System32"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\SystemPropertiesProtection.exe.res"; DestDir: "{app}\Resources\Windows\SysWOW64"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\SystemPropertiesRemote.exe.res"; DestDir: "{app}\Resources\Windows\System32"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\SystemPropertiesRemote.exe.res"; DestDir: "{app}\Resources\Windows\SysWOW64"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\taskbarcpl.dll.res"; DestDir: "{app}\Resources\Windows\System32"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\taskbarcpl.dll.res"; DestDir: "{app}\Resources\Windows\SysWOW64"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\taskmgr.exe.res"; DestDir: "{app}\Resources\Windows\System32"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\taskmgr.exe.res"; DestDir: "{app}\Resources\Windows\SysWOW64"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\telephon.cpl.res"; DestDir: "{app}\Resources\Windows\System32"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\telephon.cpl.res"; DestDir: "{app}\Resources\Windows\SysWOW64"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\themecpl.dll,1.res"; DestDir: "{app}\Resources\Windows\System32"; DestName: "themecpl.dll.res"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\themecpl.dll,1.res"; DestDir: "{app}\Resources\Windows\SysWOW64"; DestName: "themecpl.dll.res"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\themeui.dll.res"; DestDir: "{app}\Resources\Windows\System32"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\themeui.dll.res"; DestDir: "{app}\Resources\Windows\SysWOW64"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\timedate.cpl.res"; DestDir: "{app}\Resources\Windows\System32"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\timedate.cpl.res"; DestDir: "{app}\Resources\Windows\SysWOW64"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\TSWorkspace.dll.res"; DestDir: "{app}\Resources\Windows\System32"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\TSWorkspace.dll.res"; DestDir: "{app}\Resources\Windows\SysWOW64"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\twext.dll.res"; DestDir: "{app}\Resources\Windows\System32"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\twext.dll.res"; DestDir: "{app}\Resources\Windows\SysWOW64"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\url.dll.res"; DestDir: "{app}\Resources\Windows\System32"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\url.dll.res"; DestDir: "{app}\Resources\Windows\SysWOW64"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\user32.dll.res"; DestDir: "{app}\Resources\Windows\System32"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\user32.dll.res"; DestDir: "{app}\Resources\Windows\SysWOW64"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\UserAccountControlSettings.exe,1.res"; DestDir: "{app}\Resources\Windows\System32"; DestName: "UserAccountControlSettings.exe.res"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\UserAccountControlSettings.exe,1.res"; DestDir: "{app}\Resources\Windows\SysWOW64"; DestName: "UserAccountControlSettings.exe.res"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\usercpl.dll.res"; DestDir: "{app}\Resources\Windows\System32"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\usercpl.dll.res"; DestDir: "{app}\Resources\Windows\SysWOW64"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\UserLanguagesCpl.dll.res"; DestDir: "{app}\Resources\Windows\System32"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\UserLanguagesCpl.dll.res"; DestDir: "{app}\Resources\Windows\SysWOW64"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\Utilman.exe.res"; DestDir: "{app}\Resources\Windows\System32"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\Utilman.exe.res"; DestDir: "{app}\Resources\Windows\SysWOW64"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\Vault.dll.res"; DestDir: "{app}\Resources\Windows\System32"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\Vault.dll.res"; DestDir: "{app}\Resources\Windows\SysWOW64"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\WerFault.exe.res"; DestDir: "{app}\Resources\Windows\System32"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\WerFault.exe.res"; DestDir: "{app}\Resources\Windows\SysWOW64"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\werui.dll.res"; DestDir: "{app}\Resources\Windows\System32"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\werui.dll.res"; DestDir: "{app}\Resources\Windows\SysWOW64"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\wextract.exe.res"; DestDir: "{app}\Resources\Windows\System32"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\wextract.exe.res"; DestDir: "{app}\Resources\Windows\SysWOW64"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\WFS.exe.res"; DestDir: "{app}\Resources\Windows\System32"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\WFS.exe.res"; DestDir: "{app}\Resources\Windows\SysWOW64"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\WFSR.dll.res"; DestDir: "{app}\Resources\Windows\System32"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\WFSR.dll.res"; DestDir: "{app}\Resources\Windows\SysWOW64"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\winver.exe.res"; DestDir: "{app}\Resources\Windows\System32"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\winver.exe.res"; DestDir: "{app}\Resources\Windows\SysWOW64"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\WorkFolders.exe.res"; DestDir: "{app}\Resources\Windows\System32"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\WorkFolders.exe.res"; DestDir: "{app}\Resources\Windows\SysWOW64"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\WorkfoldersControl.dll.res"; DestDir: "{app}\Resources\Windows\System32"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\WorkfoldersControl.dll.res"; DestDir: "{app}\Resources\Windows\SysWOW64"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\WorkFoldersRes.dll.res"; DestDir: "{app}\Resources\Windows\System32"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\WorkFoldersRes.dll.res"; DestDir: "{app}\Resources\Windows\SysWOW64"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\wpccpl.dll.res"; DestDir: "{app}\Resources\Windows\System32"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\wpccpl.dll.res"; DestDir: "{app}\Resources\Windows\SysWOW64"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\wpd_ci.dll,1.res"; DestDir: "{app}\Resources\Windows\System32"; DestName: "wpd_ci.dll.res"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\wpd_ci.dll,1.res"; DestDir: "{app}\Resources\Windows\SysWOW64"; DestName: "wpd_ci.dll.res"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\wucltux.dll.res"; DestDir: "{app}\Resources\Windows\System32"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\wucltux.dll.res"; DestDir: "{app}\Resources\Windows\SysWOW64"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\wusa.exe.res"; DestDir: "{app}\Resources\Windows\System32"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\wusa.exe.res"; DestDir: "{app}\Resources\Windows\SysWOW64"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\xpsrchvw.exe.res"; DestDir: "{app}\Resources\Windows\System32"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\xpsrchvw.exe.res"; DestDir: "{app}\Resources\Windows\SysWOW64"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\xwizard.exe.res"; DestDir: "{app}\Resources\Windows\System32"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\xwizard.exe.res"; DestDir: "{app}\Resources\Windows\SysWOW64"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\zipfldr.dll.res"; DestDir: "{app}\Resources\Windows\System32"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\zipfldr.dll.res"; DestDir: "{app}\Resources\Windows\SysWOW64"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\Magnify.exe,1.skip"; DestDir: "{app}\Resources\Windows\System32"; DestName: "Magnify.exe.skip"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\Magnify.exe,1.skip"; DestDir: "{app}\Resources\Windows\SysWOW64"; DestName: "Magnify.exe.skip"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Program Files\Windows Photo Viewer\PhotoViewer.dll.skip"; DestDir: "{app}\Resources\Program Files\Windows Photo Viewer"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Program Files (x86)\Windows Photo Viewer\PhotoViewer.dll.skip"; DestDir: "{app}\Resources\Program Files (x86)\Windows Photo Viewer"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\WindowsPowerShell\v1.0\powershell_ise.exe.skip"; DestDir: "{app}\Resources\Windows\System32\WindowsPowerShell\v1.0"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\WindowsPowerShell\v1.0\powershell_ise.exe.skip"; DestDir: "{app}\Resources\Windows\SysWOW64\WindowsPowerShell\v1.0"; MinVersion: 0.0,6.01; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\batmeter.dll,2.res"; DestDir: "{app}\Resources\Windows\System32"; DestName: "batmeter.dll.res"; MinVersion: 0.0,6.02; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\batmeter.dll,2.res"; DestDir: "{app}\Resources\Windows\SysWOW64"; DestName: "batmeter.dll.res"; MinVersion: 0.0,6.02; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\DisplaySwitch.exe,2.res"; DestDir: "{app}\Resources\Windows\System32"; DestName: "DisplaySwitch.exe.res"; MinVersion: 0.0,6.02; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\DisplaySwitch.exe,2.res"; DestDir: "{app}\Resources\Windows\SysWOW64"; DestName: "DisplaySwitch.exe.res"; MinVersion: 0.0,6.02; Flags: ignoreversion 
Source: "{app}\Resources\Windows\en-US\explorer.exe.mui.res"; DestDir: "{app}\Resources\Windows\en-US"; MinVersion: 0.0,6.02; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\en-US\explorer.exe.mui.res"; DestDir: "{app}\Resources\Windows\System32\en-US"; MinVersion: 0.0,6.02; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\en-US\explorer.exe.mui.res"; DestDir: "{app}\Resources\Windows\SysWOW64\en-US"; MinVersion: 0.0,6.02; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\explorerframe.dll,1.res"; DestDir: "{app}\Resources\Windows\System32"; DestName: "explorerframe.dll.res"; MinVersion: 0.0,6.02; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\explorerframe.dll,1.res"; DestDir: "{app}\Resources\Windows\SysWOW64"; DestName: "explorerframe.dll.res"; MinVersion: 0.0,6.02; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\en-US\Faultrep.dll.mui.res"; DestDir: "{app}\Resources\Windows\System32\en-US"; MinVersion: 0.0,6.02; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\en-US\Faultrep.dll.mui.res"; DestDir: "{app}\Resources\Windows\SysWOW64\en-US"; MinVersion: 0.0,6.02; Flags: ignoreversion 
Source: "{app}\Resources\Program Files\Internet Explorer\en-US\iexplore.exe.mui.res"; DestDir: "{app}\Resources\Program Files\Internet Explorer\en-US"; MinVersion: 0.0,6.02; Flags: ignoreversion 
Source: "{app}\Resources\Program Files (x86)\Internet Explorer\en-US\iexplore.exe.mui.res"; DestDir: "{app}\Resources\Program Files (x86)\Internet Explorer\en-US"; MinVersion: 0.0,6.02; Flags: ignoreversion 
Source: "{app}\Resources\Program Files\Windows Photo Viewer\en-US\ImagingDevices.exe.mui.res"; DestDir: "{app}\Resources\Program Files\Windows Photo Viewer\en-US"; MinVersion: 0.0,6.02; Flags: ignoreversion 
Source: "{app}\Resources\Program Files (x86)\Windows Photo Viewer\en-US\ImagingDevices.exe.mui.res"; DestDir: "{app}\Resources\Program Files (x86)\Windows Photo Viewer\en-US"; MinVersion: 0.0,6.02; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\migwiz\en-US\MigSetup.exe.mui.res"; DestDir: "{app}\Resources\Windows\System32\migwiz\en-US"; MinVersion: 0.0,6.02; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\migwiz\en-US\MigSetup.exe.mui.res"; DestDir: "{app}\Resources\Windows\SysWOW64\migwiz\en-US"; MinVersion: 0.0,6.02; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\pnidui.dll,2.res"; DestDir: "{app}\Resources\Windows\System32"; DestName: "pnidui.dll.res"; MinVersion: 0.0,6.02; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\pnidui.dll,2.res"; DestDir: "{app}\Resources\Windows\SysWOW64"; DestName: "pnidui.dll.res"; MinVersion: 0.0,6.02; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\en-US\SndVol.exe.mui.res"; DestDir: "{app}\Resources\Windows\System32\en-US"; MinVersion: 0.0,6.02; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\en-US\SndVol.exe.mui.res"; DestDir: "{app}\Resources\Windows\SysWOW64\en-US"; MinVersion: 0.0,6.02; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\en-US\taskmgr.exe.mui.res"; DestDir: "{app}\Resources\Windows\System32\en-US"; MinVersion: 0.0,6.02; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\en-US\taskmgr.exe.mui.res"; DestDir: "{app}\Resources\Windows\SysWOW64\en-US"; MinVersion: 0.0,6.02; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\en-US\user32.dll.mui.res"; DestDir: "{app}\Resources\Windows\System32\en-US"; MinVersion: 0.0,6.02; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\en-US\user32.dll.mui.res"; DestDir: "{app}\Resources\Windows\SysWOW64\en-US"; MinVersion: 0.0,6.02; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\en-US\WerFault.exe.mui.res"; DestDir: "{app}\Resources\Windows\System32\en-US"; MinVersion: 0.0,6.02; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\en-US\WerFault.exe.mui.res"; DestDir: "{app}\Resources\Windows\SysWOW64\en-US"; MinVersion: 0.0,6.02; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\aclui.dll,2.res"; DestDir: "{app}\Resources\Windows\System32"; DestName: "aclui.dll.res"; MinVersion: 0.0,10.0; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\aclui.dll,2.res"; DestDir: "{app}\Resources\Windows\SysWOW64"; DestName: "aclui.dll.res"; MinVersion: 0.0,10.0; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\ActionCenter.dll,2.res"; DestDir: "{app}\Resources\Windows\System32"; DestName: "ActionCenter.dll.res"; MinVersion: 0.0,10.0; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\ActionCenter.dll,2.res"; DestDir: "{app}\Resources\Windows\SysWOW64"; DestName: "ActionCenter.dll.res"; MinVersion: 0.0,10.0; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\batmeter.dll,3.res"; DestDir: "{app}\Resources\Windows\System32"; DestName: "batmeter.dll.res"; MinVersion: 0.0,10.0; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\batmeter.dll,3.res"; DestDir: "{app}\Resources\Windows\SysWOW64"; DestName: "batmeter.dll.res"; MinVersion: 0.0,10.0; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\ddores.dll,2.res"; DestDir: "{app}\Resources\Windows\System32"; DestName: "ddores.dll.res"; MinVersion: 0.0,10.0; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\ddores.dll,2.res"; DestDir: "{app}\Resources\Windows\SysWOW64"; DestName: "ddores.dll.res"; MinVersion: 0.0,10.0; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\devmgr.dll,2.res"; DestDir: "{app}\Resources\Windows\System32"; DestName: "devmgr.dll.res"; MinVersion: 0.0,10.0; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\devmgr.dll,2.res"; DestDir: "{app}\Resources\Windows\SysWOW64"; DestName: "devmgr.dll.res"; MinVersion: 0.0,10.0; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\Display.dll,2.res"; DestDir: "{app}\Resources\Windows\System32"; DestName: "Display.dll.res"; MinVersion: 0.0,10.0; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\Display.dll,2.res"; DestDir: "{app}\Resources\Windows\SysWOW64"; DestName: "Display.dll.res"; MinVersion: 0.0,10.0; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\dmdskres.dll,2.res"; DestDir: "{app}\Resources\Windows\System32"; DestName: "dmdskres.dll.res"; MinVersion: 0.0,10.0; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\dmdskres.dll,2.res"; DestDir: "{app}\Resources\Windows\SysWOW64"; DestName: "dmdskres.dll.res"; MinVersion: 0.0,10.0; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\explorerframe.dll,2.res"; DestDir: "{app}\Resources\Windows\System32"; DestName: "explorerframe.dll.res"; MinVersion: 0.0,10.0; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\explorerframe.dll,2.res"; DestDir: "{app}\Resources\Windows\SysWOW64"; DestName: "explorerframe.dll.res"; MinVersion: 0.0,10.0; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\imageres.dll,2.res"; DestDir: "{app}\Resources\Windows\System32"; DestName: "imageres.dll.res"; MinVersion: 0.0,10.0; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\imageres.dll,2.res"; DestDir: "{app}\Resources\Windows\SysWOW64"; DestName: "imageres.dll.res"; MinVersion: 0.0,10.0; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\joy.cpl,2.res"; DestDir: "{app}\Resources\Windows\System32"; DestName: "joy.cpl.res"; MinVersion: 0.0,10.0; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\joy.cpl,2.res"; DestDir: "{app}\Resources\Windows\SysWOW64"; DestName: "joy.cpl.res"; MinVersion: 0.0,10.0; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\mmres.dll,2.res"; DestDir: "{app}\Resources\Windows\System32"; DestName: "mmres.dll.res"; MinVersion: 0.0,10.0; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\mmres.dll,2.res"; DestDir: "{app}\Resources\Windows\SysWOW64"; DestName: "mmres.dll.res"; MinVersion: 0.0,10.0; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\mmsys.cpl,2.res"; DestDir: "{app}\Resources\Windows\System32"; DestName: "mmsys.cpl.res"; MinVersion: 0.0,10.0; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\mmsys.cpl,2.res"; DestDir: "{app}\Resources\Windows\SysWOW64"; DestName: "mmsys.cpl.res"; MinVersion: 0.0,10.0; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\networkexplorer.dll,2.res"; DestDir: "{app}\Resources\Windows\System32"; DestName: "networkexplorer.dll.res"; MinVersion: 0.0,10.0; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\networkexplorer.dll,2.res"; DestDir: "{app}\Resources\Windows\SysWOW64"; DestName: "networkexplorer.dll.res"; MinVersion: 0.0,10.0; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\newdev.dll,2.res"; DestDir: "{app}\Resources\Windows\System32"; DestName: "newdev.dll.res"; MinVersion: 0.0,10.0; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\newdev.dll,2.res"; DestDir: "{app}\Resources\Windows\SysWOW64"; DestName: "newdev.dll.res"; MinVersion: 0.0,10.0; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\pnidui.dll,3.res"; DestDir: "{app}\Resources\Windows\System32"; DestName: "pnidui.dll.res"; MinVersion: 0.0,10.0; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\pnidui.dll,3.res"; DestDir: "{app}\Resources\Windows\SysWOW64"; DestName: "pnidui.dll.res"; MinVersion: 0.0,10.0; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\pwcreator.exe.res"; DestDir: "{app}\Resources\Windows\System32"; MinVersion: 0.0,10.0; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\pwcreator.exe.res"; DestDir: "{app}\Resources\Windows\SysWOW64"; MinVersion: 0.0,10.0; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\sendmail.dll,2.res"; DestDir: "{app}\Resources\Windows\System32"; DestName: "sendmail.dll.res"; MinVersion: 0.0,10.0; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\sendmail.dll,2.res"; DestDir: "{app}\Resources\Windows\SysWOW64"; DestName: "sendmail.dll.res"; MinVersion: 0.0,10.0; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\SensorsCpl.dll,2.res"; DestDir: "{app}\Resources\Windows\System32"; DestName: "SensorsCpl.dll.res"; MinVersion: 0.0,10.0; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\SensorsCpl.dll,2.res"; DestDir: "{app}\Resources\Windows\SysWOW64"; DestName: "SensorsCpl.dll.res"; MinVersion: 0.0,10.0; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\en-US\setupapi.dll.mui,2.res"; DestDir: "{app}\Resources\Windows\System32\en-US"; DestName: "setupapi.dll.mui.res"; MinVersion: 0.0,10.0; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\en-US\setupapi.dll.mui,2.res"; DestDir: "{app}\Resources\Windows\SysWOW64\en-US"; DestName: "setupapi.dll.mui.res"; MinVersion: 0.0,10.0; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\en-US\shell32.dll.mui,2.res"; DestDir: "{app}\Resources\Windows\System32\en-US"; DestName: "shell32.dll.mui.res"; MinVersion: 0.0,10.0; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\en-US\shell32.dll.mui,2.res"; DestDir: "{app}\Resources\Windows\SysWOW64\en-US"; DestName: "shell32.dll.mui.res"; MinVersion: 0.0,10.0; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\SndVolSSO.dll,2.res"; DestDir: "{app}\Resources\Windows\System32"; DestName: "SndVolSSO.dll.res"; MinVersion: 0.0,10.0; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\SndVolSSO.dll,2.res"; DestDir: "{app}\Resources\Windows\SysWOW64"; DestName: "SndVolSSO.dll.res"; MinVersion: 0.0,10.0; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\SyncCenter.dll,2.res"; DestDir: "{app}\Resources\Windows\System32"; DestName: "SyncCenter.dll.res"; MinVersion: 0.0,10.0; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\SyncCenter.dll,2.res"; DestDir: "{app}\Resources\Windows\SysWOW64"; DestName: "SyncCenter.dll.res"; MinVersion: 0.0,10.0; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\themecpl.dll,2.res"; DestDir: "{app}\Resources\Windows\System32"; DestName: "themecpl.dll.res"; MinVersion: 0.0,10.0; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\themecpl.dll,2.res"; DestDir: "{app}\Resources\Windows\SysWOW64"; DestName: "themecpl.dll.res"; MinVersion: 0.0,10.0; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\UserAccountControlSettings.exe,2.res"; DestDir: "{app}\Resources\Windows\System32"; DestName: "UserAccountControlSettings.exe.res"; MinVersion: 0.0,10.0; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\UserAccountControlSettings.exe,2.res"; DestDir: "{app}\Resources\Windows\SysWOW64"; DestName: "UserAccountControlSettings.exe.res"; MinVersion: 0.0,10.0; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\wpd_ci.dll,2.res"; DestDir: "{app}\Resources\Windows\System32"; DestName: "wpd_ci.dll.res"; MinVersion: 0.0,10.0; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\wpd_ci.dll,2.res"; DestDir: "{app}\Resources\Windows\SysWOW64"; DestName: "wpd_ci.dll.res"; MinVersion: 0.0,10.0; Flags: ignoreversion 
Source: "{app}\Resources\Windows\System32\Magnify.exe,2.skip"; DestDir: "{app}\Resources\Windows\System32"; DestName: "Magnify.exe.skip"; MinVersion: 0.0,10.0; Flags: ignoreversion 
Source: "{app}\Resources\Windows\SysWOW64\Magnify.exe,2.skip"; DestDir: "{app}\Resources\Windows\SysWOW64"; DestName: "Magnify.exe.skip"; MinVersion: 0.0,10.0; Flags: ignoreversion 

[Registry]
Root: HKCU32; Subkey: "Console"; ValueName: "FullScreen"; ValueType: Dword; ValueData: "$0"; MinVersion: 0.0,6.01; 
Root: HKCU32; Subkey: "SOFTWARE\Microsoft\Command Processor"; ValueName: "AutoRun"; MinVersion: 0.0,6.01; Flags: deletevalue 
Root: HKLM32; Subkey: "SOFTWARE\Microsoft\Command Processor"; ValueName: "AutoRun"; MinVersion: 0.0,6.01; Flags: deletevalue 
Root: HKLM64; Subkey: "SOFTWARE\Microsoft\Command Processor"; ValueName: "AutoRun"; Check: "IsWin64"; MinVersion: 0.0,6.01; Flags: deletevalue 

[UninstallDelete]
Type: filesandordirs; Name: "{app}"; 

[CustomMessages]
english.NameAndVersion=%1 version %2
english.AdditionalIcons=Additional shortcuts:
english.CreateDesktopIcon=Create a &desktop shortcut
english.CreateQuickLaunchIcon=Create a &Quick Launch shortcut
english.ProgramOnTheWeb=%1 on the Web
english.UninstallProgram=Uninstall %1
english.LaunchProgram=Launch %1
english.AssocFileExtension=&Associate %1 with the %2 file extension
english.AssocingFileExtension=Associating %1 with the %2 file extension...
english.AutoStartProgramGroupDescription=Startup:
english.AutoStartProgram=Automatically start %1
english.AddonHostProgramNotFound=%1 could not be located in the folder you selected.%n%nDo you want to continue anyway?

[Languages]
; These files are stubs
; To achieve better results after recompilation, use the real language files
Name: "english"; MessagesFile: "embedded\english.isl"; 
