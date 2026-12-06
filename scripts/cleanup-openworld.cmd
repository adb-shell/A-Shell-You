@echo off
setlocal DisableDelayedExpansion
set "OPENWORLD_CLEANUP_SCRIPT=%~f0"
set "OPENWORLD_CLEANUP_PREVIEW=0"
if /I "%~1"=="--preview" set "OPENWORLD_CLEANUP_PREVIEW=1"
set "OPENWORLD_CLEANUP_PS=%SystemRoot%\System32\WindowsPowerShell\v1.0\powershell.exe"
if exist "%SystemRoot%\Sysnative\WindowsPowerShell\v1.0\powershell.exe" set "OPENWORLD_CLEANUP_PS=%SystemRoot%\Sysnative\WindowsPowerShell\v1.0\powershell.exe"
"%OPENWORLD_CLEANUP_PS%" -NoLogo -NoProfile -ExecutionPolicy Bypass -Command "$text=[IO.File]::ReadAllText($env:OPENWORLD_CLEANUP_SCRIPT); $body=($text -split '(?m)^# OPENWORLD_POWERSHELL_BEGIN\r?$',2)[1]; & ([scriptblock]::Create($body)) -ScriptPath $env:OPENWORLD_CLEANUP_SCRIPT -Preview:($env:OPENWORLD_CLEANUP_PREVIEW -eq '1')"
set "OPENWORLD_CLEANUP_RESULT=%errorlevel%"
echo.
if "%OPENWORLD_CLEANUP_RESULT%"=="0" (echo OpenWorld cleanup command completed.) else (echo Cleanup incomplete. Exit code: %OPENWORLD_CLEANUP_RESULT%. See the report above.)
if /I not "%~1"=="--preview" pause
exit /b %OPENWORLD_CLEANUP_RESULT%
# OPENWORLD_POWERSHELL_BEGIN
[CmdletBinding()]
param([Parameter(Mandatory=$true)][string]$ScriptPath, [switch]$Preview, [switch]$Elevated)
Set-StrictMode -Version 2
$ErrorActionPreference = 'Stop'
$ScriptPath = [IO.Path]::GetFullPath($ScriptPath)
$systemDirectory = [Environment]::SystemDirectory
$windowsDirectory = [IO.Directory]::GetParent($systemDirectory).FullName
$principal = New-Object Security.Principal.WindowsPrincipal([Security.Principal.WindowsIdentity]::GetCurrent())
if (!$Preview -and !$principal.IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)) {
    # Encode only the bootstrap, never concatenate a path into a shell command.
    $literal = $ScriptPath.Replace("'", "''")
    $bootstrap = '$t=[IO.File]::ReadAllText(''' + $literal + '''); $b=($t -split ''(?m)^# OPENWORLD_POWERSHELL_BEGIN\r?$'',2)[1]; & ([scriptblock]::Create($b)) -ScriptPath ''' + $literal + ''' -Elevated'
    $encoded = [Convert]::ToBase64String([Text.Encoding]::Unicode.GetBytes($bootstrap))
    try {
        # This is the interactive cleanup console: keep progress/errors visible.
        $child = Start-Process -FilePath (Join-Path $systemDirectory 'WindowsPowerShell\v1.0\powershell.exe') -Verb RunAs -WindowStyle Normal -ArgumentList @('-NoLogo','-NoProfile','-ExecutionPolicy','Bypass','-EncodedCommand',$encoded) -Wait -PassThru
        exit $child.ExitCode
    } catch {
        Write-Host 'Administrator consent was cancelled or elevation failed. No cleanup was performed.' -ForegroundColor Red
        exit 5
    }
}

$nativeSource = @'
using System;
using System.IO;
using System.Text;
using System.Collections.Generic;
using System.ComponentModel;
using System.Runtime.InteropServices;
using Microsoft.Win32.SafeHandles;
namespace OpenWorldCleanup {
 public sealed class Failure { public string Path; public int Code; public string Message;
  public Failure(string p, int c, string m) { Path=p; Code=c; Message=m; } }
 public sealed class ProcessIdentity { public int Id; public long Started; public string Image; }
 [StructLayout(LayoutKind.Sequential)] public struct Stamp { public uint Low, High;
  public long Value { get { return ((long)High << 32) | Low; } } }
 [StructLayout(LayoutKind.Sequential)] public struct UniqueProcess { public uint Id; public Stamp Started; }
 [StructLayout(LayoutKind.Sequential, CharSet=CharSet.Unicode)] public struct Blocker {
  public UniqueProcess Process;
  [MarshalAs(UnmanagedType.ByValTStr,SizeConst=256)] public string AppName;
  [MarshalAs(UnmanagedType.ByValTStr,SizeConst=64)] public string ServiceName;
  public uint ApplicationType, Status, Session;
  [MarshalAs(UnmanagedType.Bool)] public bool Restartable;
 }
 public static class Native {
  [StructLayout(LayoutKind.Sequential)] struct TagInfo { public uint Attributes, Tag; }
  [StructLayout(LayoutKind.Sequential)] struct BasicInfo { public long Creation, Access, Write, Change; public uint Attributes; }
  [StructLayout(LayoutKind.Sequential)] struct Disposition { [MarshalAs(UnmanagedType.Bool)] public bool Delete; }
  [StructLayout(LayoutKind.Sequential,CharSet=CharSet.Unicode)] struct FindData {
   public uint Attributes; public Stamp Creation, Access, Write; public uint SizeHigh,SizeLow,Reserved0,Reserved1;
   [MarshalAs(UnmanagedType.ByValTStr,SizeConst=260)] public string Name;
   [MarshalAs(UnmanagedType.ByValTStr,SizeConst=14)] public string AlternateName;
  }
  [DllImport("kernel32.dll",CharSet=CharSet.Unicode,SetLastError=true)] static extern SafeFileHandle CreateFileW(string p,uint access,uint share,IntPtr security,uint creation,uint flags,IntPtr template);
  [DllImport("kernel32.dll",SetLastError=true)] static extern bool GetFileInformationByHandleEx(SafeFileHandle h,int kind,out TagInfo info,uint size);
  [DllImport("kernel32.dll",SetLastError=true)] static extern bool SetFileInformationByHandle(SafeFileHandle h,int kind,ref BasicInfo info,uint size);
  [DllImport("kernel32.dll",SetLastError=true)] static extern bool SetFileInformationByHandle(SafeFileHandle h,int kind,ref Disposition info,uint size);
  [DllImport("kernel32.dll",CharSet=CharSet.Unicode,SetLastError=true)] static extern uint GetFileAttributesW(string path);
  [DllImport("kernel32.dll",CharSet=CharSet.Unicode,SetLastError=true)] static extern IntPtr FindFirstFileW(string p,out FindData data);
  [DllImport("kernel32.dll",CharSet=CharSet.Unicode,SetLastError=true)] static extern bool FindNextFileW(IntPtr h,out FindData data);
  [DllImport("kernel32.dll")] static extern bool FindClose(IntPtr h);
  [DllImport("kernel32.dll",SetLastError=true)] static extern IntPtr OpenProcess(uint access,bool inherit,int id);
  [DllImport("kernel32.dll",SetLastError=true)] static extern bool GetProcessTimes(IntPtr h,out Stamp created,out Stamp exited,out Stamp kernel,out Stamp user);
  [DllImport("kernel32.dll",CharSet=CharSet.Unicode,SetLastError=true)] static extern bool QueryFullProcessImageNameW(IntPtr h,uint flags,StringBuilder image,ref uint length);
  [DllImport("kernel32.dll",SetLastError=true)] static extern bool IsProcessCritical(IntPtr h,out bool critical);
  [DllImport("kernel32.dll",SetLastError=true)] static extern bool TerminateProcess(IntPtr h,uint exitCode);
  [DllImport("kernel32.dll")] static extern uint WaitForSingleObject(IntPtr h,uint milliseconds);
  [DllImport("kernel32.dll")] static extern bool CloseHandle(IntPtr h);
  [DllImport("rstrtmgr.dll",CharSet=CharSet.Unicode)] static extern int RmStartSession(out uint handle,uint flags,StringBuilder key);
  [DllImport("rstrtmgr.dll",CharSet=CharSet.Unicode)] static extern int RmRegisterResources(uint h,uint files,string[] paths,uint apps,UniqueProcess[] processes,uint services,string[] names);
  [DllImport("rstrtmgr.dll")] static extern int RmGetList(uint h,out uint needed,ref uint count,[In,Out] Blocker[] list,ref uint reasons);
  [DllImport("rstrtmgr.dll")] static extern int RmEndSession(uint h);
  static Win32Exception Error() { return new Win32Exception(Marshal.GetLastWin32Error()); }
  public static string Full(string path) {
   if (String.IsNullOrWhiteSpace(path)) throw new IOException("Empty path refused");
   if (path.StartsWith(@"\\?\")) path=path.Substring(4);
   if (path.Length<3 || !Char.IsLetter(path[0]) || path[1]!=':' || path[2]!='\\' || path.IndexOf(':',2)>=0)
    throw new IOException("Only absolute local drive paths are accepted");
   string full=System.IO.Path.GetFullPath(path).TrimEnd('\\');
   if (full.Length<=2) throw new IOException("Drive root refused");
   return full;
  }
  public static bool Under(string path,string root) {
   path=Full(path); root=Full(root);
   return path.Equals(root,StringComparison.OrdinalIgnoreCase) || path.StartsWith(root+"\\",StringComparison.OrdinalIgnoreCase);
  }
  static string Extended(string p) { return @"\\?\"+p; }
  static uint Attributes(string p) {
   uint a=GetFileAttributesW(Extended(p));
   if (a==UInt32.MaxValue) { int e=Marshal.GetLastWin32Error(); if(e==2 || e==3) return a; throw new Win32Exception(e); }
   return a;
  }
  public static bool Exists(string p) { return Attributes(Full(p))!=UInt32.MaxValue; }
  static SafeFileHandle OpenChecked(string p,bool deleting,uint share=1) {
   // No FILE_SHARE_DELETE or FILE_SHARE_WRITE: a traversed directory cannot be
   // renamed or changed into a junction while its contents are being processed.
   uint access=0x80u | (deleting ? 0x10100u : 0u); // READ_ATTRIBUTES, DELETE, WRITE_ATTRIBUTES
   SafeFileHandle h=CreateFileW(Extended(p),access,share,IntPtr.Zero,3,0x02200000,IntPtr.Zero);
   if(h.IsInvalid) { var e=Error(); h.Dispose(); throw e; }
   TagInfo info;
   if(!GetFileInformationByHandleEx(h,9,out info,8)) { var e=Error(); h.Dispose(); throw e; }
   if((info.Attributes&0x400)!=0) { h.Dispose(); throw new IOException("Reparse point refused: "+p); }
   return h;
  }
  static List<SafeFileHandle> Parents(string p) {
   var handles=new List<SafeFileHandle>(); var paths=new Stack<string>();
   string parent=System.IO.Path.GetDirectoryName(p);
   while(!String.IsNullOrEmpty(parent)) { paths.Push(parent); parent=System.IO.Path.GetDirectoryName(parent); }
   try { while(paths.Count>0) { string d=paths.Pop(); if(Attributes(d)!=UInt32.MaxValue) handles.Add(OpenChecked(d,false)); } return handles; }
   catch { foreach(var h in handles) h.Dispose(); throw; }
  }
  public static void Validate(string p) {
   p=Full(p); var parents=Parents(p);
   try { if(Attributes(p)!=UInt32.MaxValue) using(var h=OpenChecked(p,false)) {} }
   finally { foreach(var h in parents) h.Dispose(); }
  }
  static List<string> Children(string p) {
   var names=new List<string>(); FindData data; IntPtr h=FindFirstFileW(Extended(p+"\\*"),out data);
   if(h==new IntPtr(-1)) { int e=Marshal.GetLastWin32Error(); if(e==2) return names; throw new Win32Exception(e); }
   try { do { if(data.Name!="." && data.Name!="..") names.Add(p+"\\"+data.Name);
     if(names.Count>100000) throw new IOException("Directory entry safety limit exceeded");
    } while(FindNextFileW(h,out data));
    int e=Marshal.GetLastWin32Error(); if(e!=18) throw new Win32Exception(e);
   } finally { FindClose(h); }
   return names;
  }
  static void Remove(string p,List<Failure> failures,int depth=0) {
   try {
    if(depth>128) throw new IOException("Directory depth safety limit exceeded");
    if(Attributes(p)==UInt32.MaxValue) return;
    using(var h=OpenChecked(p,true)) {
     TagInfo info; if(!GetFileInformationByHandleEx(h,9,out info,8)) throw Error();
     int before=failures.Count;
     if((info.Attributes&16)!=0) foreach(string child in Children(p)) Remove(child,failures,depth+1);
     if(before!=failures.Count) return;
     if((info.Attributes&1)!=0) {
      var basic=new BasicInfo(); basic.Attributes=info.Attributes&~1u;
      if(basic.Attributes==0) basic.Attributes=128;
      if(!SetFileInformationByHandle(h,0,ref basic,(uint)Marshal.SizeOf(typeof(BasicInfo)))) throw Error();
     }
     var disposition=new Disposition(); disposition.Delete=true;
     if(!SetFileInformationByHandle(h,4,ref disposition,4)) throw Error();
    }
   } catch(Win32Exception e) { if(e.NativeErrorCode!=2 && e.NativeErrorCode!=3) failures.Add(new Failure(p,e.NativeErrorCode,e.Message)); }
     catch(Exception e) { failures.Add(new Failure(p,-1,e.Message)); }
  }
  public static Failure[] DeleteTree(string p) {
   p=Full(p); var failures=new List<Failure>(); var parents=Parents(p);
   try { Remove(p,failures); } finally { foreach(var h in parents) h.Dispose(); }
   return failures.ToArray();
  }
  static ProcessIdentity ReadIdentity(IntPtr h,int id) {
   Stamp created,exited,kernel,user;
   if(!GetProcessTimes(h,out created,out exited,out kernel,out user)) throw Error();
   var image=new StringBuilder(32768); uint n=(uint)image.Capacity;
   if(!QueryFullProcessImageNameW(h,0,image,ref n)) throw Error();
   return new ProcessIdentity {Id=id,Started=created.Value,Image=Full(image.ToString())};
  }
  public static ProcessIdentity Identity(int id) {
   IntPtr h=OpenProcess(0x1000,false,id); if(h==IntPtr.Zero) throw Error();
   try { return ReadIdentity(h,id); } finally { CloseHandle(h); }
  }
  public static string Kill(ProcessIdentity expected,string[] roots,string windows,int[] protectedIds,bool fileBlocker) {
   foreach(int id in protectedIds) if(id==expected.Id) return "REFUSED cleanup/parent process "+id;
   IntPtr h=OpenProcess(0x101001,false,expected.Id);
   if(h==IntPtr.Zero) { int e=Marshal.GetLastWin32Error(); if(e==87) return "Already exited "+expected.Id; throw new Win32Exception(e); }
   try {
    var actual=ReadIdentity(h,expected.Id);
    if(actual.Started!=expected.Started || !actual.Image.Equals(expected.Image,StringComparison.OrdinalIgnoreCase)) return "PID identity changed; skipped "+expected.Id;
    bool critical; if(!IsProcessCritical(h,out critical)) throw Error();
    if(critical || expected.Id<=4) return "REFUSED critical process "+expected.Id;
    bool owned=false; foreach(string root in roots) if(Under(actual.Image,root)) owned=true;
    if(!owned && (!fileBlocker || Under(actual.Image,windows))) return "REFUSED system/non-owned process "+expected.Id;
    if(!TerminateProcess(h,1)) throw Error();
    if(WaitForSingleObject(h,10000)!=0) throw new IOException("Process did not exit in time: "+expected.Id);
    return "Stopped PID "+expected.Id+" ("+actual.Image+")";
   } finally { CloseHandle(h); }
  }
  public static Blocker[] Blockers(string path) {
   path=Full(path); var parents=Parents(path);
   try { using(var file=OpenChecked(path,false,3)) { return QueryBlockers(path); } }
   finally { foreach(var h in parents) h.Dispose(); }
  }
  static Blocker[] QueryBlockers(string path) {
   uint handle; int rc=RmStartSession(out handle,0,new StringBuilder(Guid.NewGuid().ToString("N"),33));
   if(rc!=0) throw new Win32Exception(rc);
   try {
    rc=RmRegisterResources(handle,1,new string[]{path},0,null,0,null); if(rc!=0) throw new Win32Exception(rc);
    uint needed=0,count=0,reasons=0;
    rc=RmGetList(handle,out needed,ref count,null,ref reasons);
    for(int attempt=0;attempt<5 && rc==234;attempt++) {
     if(needed>10000) throw new IOException("Unexpected Restart Manager result size");
     var list=new Blocker[needed]; count=needed;
     rc=RmGetList(handle,out needed,ref count,list,ref reasons);
     if(rc==0) { Array.Resize(ref list,(int)count); return list; }
    }
    if(rc!=0) throw new Win32Exception(rc);
    return new Blocker[0];
   } finally { RmEndSession(handle); }
  }
 }
}
'@

$writer = $null
$exitCode = 2
function Log([string]$Text) {
    $line = '[' + (Get-Date -Format 'HH:mm:ss') + '] ' + $Text
    Write-Host $line
    if ($null -ne $writer) { $writer.WriteLine($line); $writer.Flush() }
}
try {
    Add-Type -TypeDefinition $nativeSource -Language CSharp
    $targets = New-Object 'Collections.Generic.HashSet[string]' ([StringComparer]::OrdinalIgnoreCase)
    $runtimeRoots = New-Object 'Collections.Generic.HashSet[string]' ([StringComparer]::OrdinalIgnoreCase)
    $tempRoots = New-Object 'Collections.Generic.HashSet[string]' ([StringComparer]::OrdinalIgnoreCase)
    $startupRoots = New-Object 'Collections.Generic.HashSet[string]' ([StringComparer]::OrdinalIgnoreCase)
    $profiles = New-Object 'Collections.Generic.HashSet[string]' ([StringComparer]::OrdinalIgnoreCase)
    function Add-Target([string]$Path) { [void]$targets.Add([OpenWorldCleanup.Native]::Full($Path)) }
    function Is-Runtime([string]$Path) {
        if ([string]::IsNullOrWhiteSpace($Path)) { return $false }
        try { $Path = [OpenWorldCleanup.Native]::Full($Path) } catch { return $false }
        foreach ($root in $runtimeRoots) { if ([OpenWorldCleanup.Native]::Under($Path,$root)) { return $true } }
        return $false
    }
    foreach ($folder in @([Environment]::GetFolderPath('ProgramFiles'),[Environment]::GetFolderPath('ProgramFilesX86'))) {
        if (!$folder) { continue }
        $root = [OpenWorldCleanup.Native]::Full((Join-Path $folder 'OpenWorldPortable'))
        [void]$runtimeRoots.Add($root); Add-Target $root
    }
    $profileList = [Microsoft.Win32.Registry]::LocalMachine.OpenSubKey('SOFTWARE\Microsoft\Windows NT\CurrentVersion\ProfileList')
    if ($null -eq $profileList) { throw 'Windows profile registry is unavailable.' }
    try {
        foreach ($sid in $profileList.GetSubKeyNames()) {
            $key = $profileList.OpenSubKey($sid)
            try {
                $path = $key.GetValue('ProfileImagePath',$null,[Microsoft.Win32.RegistryValueOptions]::DoNotExpandEnvironmentNames)
                if ($path) {
                    $path = [regex]::Replace([string]$path,'%SystemRoot%',[Text.RegularExpressions.MatchEvaluator]{param($m) $windowsDirectory},'IgnoreCase')
                    if ($path.Contains('%')) { throw "Unresolved profile path for $sid" }
                    [void]$profiles.Add([OpenWorldCleanup.Native]::Full($path))
                }
            } finally { if ($key) { $key.Dispose() } }
        }
    } finally { $profileList.Dispose() }
    foreach ($suffix in @('System32\config\systemprofile','SysWOW64\config\systemprofile','ServiceProfiles\LocalService','ServiceProfiles\NetworkService')) {
        [void]$profiles.Add((Join-Path $windowsDirectory $suffix))
    }
    foreach ($profile in $profiles) {
        Add-Target (Join-Path $profile 'AppData\Roaming\OpenWorld')
        $legacy = Join-Path $profile 'AppData\Local\OpenWorld'
        Add-Target $legacy; [void]$runtimeRoots.Add($legacy)
        [void]$tempRoots.Add((Join-Path $profile 'AppData\Local\Temp'))
        [void]$startupRoots.Add((Join-Path $profile 'AppData\Roaming\Microsoft\Windows\Start Menu\Programs\Startup'))
    }
    Add-Target (Join-Path ([Environment]::GetFolderPath('CommonApplicationData')) 'OpenWorld')
    Add-Target (Join-Path $windowsDirectory 'Temp\OpenWorld')
    [void]$tempRoots.Add((Join-Path $windowsDirectory 'Temp'))
    [void]$startupRoots.Add([Environment]::GetFolderPath('CommonStartup'))
    # These exact legacy names are generated by OpenWorld. Never delete Temp itself.
    function Find-TemporaryTargets {
        foreach ($temp in $tempRoots) {
            [OpenWorldCleanup.Native]::Validate($temp)
            if (![OpenWorldCleanup.Native]::Exists($temp)) { continue }
            foreach ($item in Get-ChildItem -LiteralPath $temp -Force) {
                if ($item.Name -match '^openworld_printer_[A-Za-z0-9_-]+$' -or
                    $item.Name -match '^OpenWorld_(after_install|before_install|install|uninstall|mk_shortcut|uninstall_shortcut|tray_shortcuts)\.(bat|vbs)(\.undone)?$' -or
                    (!$item.PSIsContainer -and $item.Length -eq 0 -and $item.Name -match '^[A-Za-z0-9_-]+\.openworld$')) {
                    Add-Target $item.FullName
                }
            }
        }
    }
    function Find-StartupShortcuts {
        $shell = New-Object -ComObject WScript.Shell
        try {
            foreach ($folder in $startupRoots) {
                if (!$folder) { continue }
                [OpenWorldCleanup.Native]::Validate($folder)
                if (![OpenWorldCleanup.Native]::Exists($folder)) { continue }
                foreach ($link in Get-ChildItem -LiteralPath $folder -Filter '*.lnk' -Force) {
                    if ($link.PSIsContainer) { continue }
                    [OpenWorldCleanup.Native]::Validate($link.FullName)
                    $shortcut = $shell.CreateShortcut($link.FullName)
                    try {
                        # Reading a link does not run its target. Names alone never
                        # authorize deleting a shortcut owned by another application.
                        if (Is-Runtime $shortcut.TargetPath) { Add-Target $link.FullName }
                    } finally { [void][Runtime.InteropServices.Marshal]::FinalReleaseComObject($shortcut) }
                }
            }
        } finally { [void][Runtime.InteropServices.Marshal]::FinalReleaseComObject($shell) }
    }
    Find-TemporaryTargets
    Find-StartupShortcuts
    [OpenWorldCleanup.Native]::Validate($ScriptPath)
    foreach ($target in $targets) {
        [OpenWorldCleanup.Native]::Validate($target)
        if ([OpenWorldCleanup.Native]::Under($ScriptPath,$target)) { throw 'Move this CMD outside the cleanup directories (for example, onto your Desktop) before running it.' }
    }
    $protectedIds = New-Object 'Collections.Generic.List[int]'
    $ancestor = [int]$PID
    for ($n=0; $n -lt 8 -and $ancestor -gt 0; $n++) {
        if ($protectedIds.Contains($ancestor)) { break }
        $protectedIds.Add($ancestor)
        $parent = Get-CimInstance Win32_Process -Filter "ProcessId=$ancestor"
        if (!$parent) { break }
        $ancestor = [int]$parent.ParentProcessId
    }
    $serviceArguments = @{OpenWorld='--service'; OpenWorldWatchdog='--portable-watchdog-service'}
    function Get-OwnedServices {
        $services = @(Get-CimInstance Win32_Service -Filter "Name='OpenWorld' OR Name='OpenWorldWatchdog'")
        foreach ($service in $services) {
            $command = $service.PathName.Trim()
            if ($command -notmatch '^(?:"(?<exe>[^"]+\.exe)"|(?<exe>[^"\s]+\.exe))\s+(?<arg>--[a-z-]+)$') { throw "Unrecognized service command; refusing to change $($service.Name)" }
            $exe = $Matches.exe; $arg = $Matches.arg
            if (!(Is-Runtime $exe) -or [IO.Path]::GetFileName($exe) -ine 'openworld.exe' -or $arg -cne $serviceArguments[$service.Name]) {
                throw "Service ownership mismatch: $($service.Name)"
            }
            [OpenWorldCleanup.Native]::Validate($exe)
        }
        return $services
    }
    function Stop-OwnedProcesses {
        foreach ($process in Get-CimInstance Win32_Process) {
            if ($process.ExecutablePath -and (Is-Runtime $process.ExecutablePath)) {
                try {
                    $identity = [OpenWorldCleanup.Native]::Identity([int]$process.ProcessId)
                    if (!(Is-Runtime $identity.Image)) { continue }
                    Log ([OpenWorldCleanup.Native]::Kill($identity,[string[]]@($runtimeRoots),$windowsDirectory,$protectedIds.ToArray(),$false))
                } catch {
                    if (Get-Process -Id $process.ProcessId -ErrorAction SilentlyContinue) { throw }
                }
            }
        }
    }
    function Remove-StartupValues([bool]$Remove) {
        $remaining = 0
        foreach ($view in @([Microsoft.Win32.RegistryView]::Registry64,[Microsoft.Win32.RegistryView]::Registry32)) {
            foreach ($hive in @([Microsoft.Win32.RegistryHive]::LocalMachine,[Microsoft.Win32.RegistryHive]::Users)) {
                $base = [Microsoft.Win32.RegistryKey]::OpenBaseKey($hive,$view)
                try {
                    $prefixes = if ($hive -eq [Microsoft.Win32.RegistryHive]::LocalMachine) { @('') } else { @($base.GetSubKeyNames() | Where-Object { $_ -match '^S-1-5-(\d+-)*\d+$' } | ForEach-Object { $_+'\' }) }
                    foreach ($prefix in $prefixes) {
                        $run = $base.OpenSubKey(($prefix+'Software\Microsoft\Windows\CurrentVersion\Run'),$Remove)
                        if (!$run) { continue }
                        try {
                            foreach ($name in $run.GetValueNames()) {
                                $command = [string]$run.GetValue($name)
                                $owned = $false
                                if ($command -match '^(?:"(?<exe>[^"]+\.exe)"|(?<exe>[^"\s]+\.exe))(?:\s|$)') { $owned = Is-Runtime $Matches.exe }
                                if ($name -eq 'OpenWorldPortableTray' -and !$owned) { throw 'Legacy startup value points outside the known runtime; manual review required.' }
                                if ($owned) {
                                    if ($Remove) { $run.DeleteValue($name,$false); Log "Removed startup value: $hive/$view/$prefix$name" }
                                    else { $remaining++; Log "Startup value: $hive/$view/$prefix$name" }
                                }
                            }
                        } finally { $run.Dispose() }
                    }
                } finally { $base.Dispose() }
            }
        }
        return $remaining
    }
    $stateKey = 'Software\OpenWorld\PortableService'
    $uninstallKey = 'Software\Microsoft\Windows\CurrentVersion\Uninstall\OpenWorldPortableService'
    $registryViews = @([Microsoft.Win32.RegistryView]::Registry64,[Microsoft.Win32.RegistryView]::Registry32)
    foreach ($view in $registryViews) {
        $base = [Microsoft.Win32.RegistryKey]::OpenBaseKey([Microsoft.Win32.RegistryHive]::LocalMachine,$view)
        try {
            foreach ($name in @($stateKey,$uninstallKey)) {
                $key = $base.OpenSubKey($name)
                if (!$key) { continue }
                try {
                    $path = if ($name -eq $stateKey) { $key.GetValue('Executable') } else { $key.GetValue('InstallLocation') }
                    if ($path -and !(Is-Runtime ([string]$path))) { throw "Registry ownership mismatch: $view/$name" }
                } finally { $key.Dispose() }
            }
        } finally { $base.Dispose() }
    }
    $services = @(Get-OwnedServices)
    if ($Preview) {
        Log 'PREVIEW ONLY: no services, processes, registry entries or application files will be changed.'
        foreach ($service in $services) { Log "Service: $($service.Name) ($($service.State))" }
        foreach ($target in ($targets | Sort-Object)) { if ([OpenWorldCleanup.Native]::Exists($target)) { Log "Directory/file: $target" } }
        [void](Remove-StartupValues $false)
        exit 0
    }
    $logPath = Join-Path ([IO.Path]::GetDirectoryName($ScriptPath)) ('OpenWorld-cleanup-'+(Get-Date -Format 'yyyyMMdd-HHmmss')+'-'+[Guid]::NewGuid().ToString('N').Substring(0,8)+'.log')
    $logStream = [IO.File]::Open($logPath,[IO.FileMode]::CreateNew,[IO.FileAccess]::Write,[IO.FileShare]::Read)
    $writer = New-Object IO.StreamWriter($logStream,(New-Object Text.UTF8Encoding($false)))
    Log "OpenWorld cleanup started. Report: $logPath"
    Log 'Only application-owned directories are targeted. Downloaded packages outside them, exported files and Windows-managed key stores are not deleted.'
    $lastFailures = @()
    $verifiedPasses = 0
    for ($pass=1; $pass -le 30; $pass++) {
        Log "Cleanup pass $pass/30"
        $lastFailures = New-Object 'Collections.Generic.List[string]'
        try {
            $services = @(Get-OwnedServices) # Revalidate before every mutation.
            if ($services.Count -gt 0) {
                foreach ($view in $registryViews) {
                    $base = [Microsoft.Win32.RegistryKey]::OpenBaseKey([Microsoft.Win32.RegistryHive]::LocalMachine,$view)
                    try {
                        $state = $base.CreateSubKey($stateKey)
                        try {
                            $state.SetValue('Removed',1,[Microsoft.Win32.RegistryValueKind]::DWord)
                            $state.SetValue('RecoveryDisabled',1,[Microsoft.Win32.RegistryValueKind]::DWord)
                            $state.SetValue('RestartNotBefore',[long]0,[Microsoft.Win32.RegistryValueKind]::QWord)
                        } finally { $state.Dispose() }
                    } finally { $base.Dispose() }
                }
            }
            foreach ($service in $services) {
                $result = Invoke-CimMethod -InputObject $service -MethodName ChangeStartMode -Arguments @{StartMode='Disabled'}
                if ($result.ReturnValue -ne 0) { throw "Cannot disable $($service.Name): $($result.ReturnValue)" }
            }
            foreach ($service in @(Get-OwnedServices)) {
                if ($service.StartMode -ne 'Disabled') { throw "Service is not disabled: $($service.Name)" }
            }
            foreach ($service in ($services | Sort-Object Name -Descending)) {
                if ($service.State -ne 'Stopped') {
                    $result = Invoke-CimMethod -InputObject $service -MethodName StopService
                    if ($result.ReturnValue -notin @(0,5,6,10)) { Log "Normal stop returned $($result.ReturnValue) for $($service.Name); checking its process." }
                }
            }
            Start-Sleep -Milliseconds 700
            Stop-OwnedProcesses
            foreach ($service in @(Get-OwnedServices)) {
                $result = Invoke-CimMethod -InputObject $service -MethodName Delete
                if ($result.ReturnValue -notin @(0,16)) { throw "Cannot delete $($service.Name): $($result.ReturnValue)" }
            }
            [void](Remove-StartupValues $true)
            Find-TemporaryTargets
            Find-StartupShortcuts
            foreach ($target in @($targets)) {
                if ([OpenWorldCleanup.Native]::Under($ScriptPath,$target)) { throw 'Cleanup script overlaps a target.' }
                try {
                    foreach ($failure in [OpenWorldCleanup.Native]::DeleteTree($target)) {
                        $lastFailures.Add($failure.Path+' :: '+$failure.Message)
                        if ($failure.Code -notin @(5,32,33,145,1224)) { continue }
                        try {
                            # RM operates on files. Directory-only locks may not be resolvable;
                            # such residues remain errors, never a reason to kill by image name.
                            foreach ($blocker in [OpenWorldCleanup.Native]::Blockers($failure.Path)) {
                                if ($blocker.ApplicationType -eq 1000 -or $blocker.Process.Id -le 4) { Log "Refused critical blocker PID $($blocker.Process.Id)"; continue }
                                $identity = [OpenWorldCleanup.Native]::Identity([int]$blocker.Process.Id)
                                if ($identity.Started -ne $blocker.Process.Started.Value) { continue }
                                if (($blocker.ServiceName -or $blocker.Session -eq 0) -and !(Is-Runtime $identity.Image)) { Log "Refused non-OpenWorld service blocker PID $($identity.Id)"; continue }
                                Log ([OpenWorldCleanup.Native]::Kill($identity,[string[]]@($runtimeRoots),$windowsDirectory,$protectedIds.ToArray(),$true))
                            }
                        } catch { Log ('Cannot resolve this lock: '+$_.Exception.GetBaseException().Message) }
                    }
                } catch { $lastFailures.Add($target+' :: '+$_.Exception.GetBaseException().Message) }
            }
            foreach ($target in $targets) { if ([OpenWorldCleanup.Native]::Exists($target)) { $lastFailures.Add('Remaining: '+$target) } }
            foreach ($service in @(Get-OwnedServices)) { $lastFailures.Add('Remaining service: '+$service.Name) }
            foreach ($process in Get-CimInstance Win32_Process) { if ($process.ExecutablePath -and (Is-Runtime $process.ExecutablePath)) { $lastFailures.Add('Remaining program PID: '+$process.ProcessId) } }
            if ((Remove-StartupValues $false) -ne 0) { $lastFailures.Add('Remaining startup registration') }
            if ($lastFailures.Count -eq 0) {
                foreach ($view in $registryViews) {
                    $base = [Microsoft.Win32.RegistryKey]::OpenBaseKey([Microsoft.Win32.RegistryHive]::LocalMachine,$view)
                    try {
                        foreach ($name in @($uninstallKey,$stateKey)) { $base.DeleteSubKeyTree($name,$false) }
                        foreach ($name in @($uninstallKey,$stateKey)) {
                            $key = $base.OpenSubKey($name)
                            if ($key) { $key.Dispose(); $lastFailures.Add('Remaining registry key: '+$view+'/'+$name) }
                        }
                    } finally { $base.Dispose() }
                }
            }
        } catch { $lastFailures.Add($_.Exception.GetBaseException().Message) }
        if ($lastFailures.Count -eq 0) {
            $verifiedPasses++
            if ($verifiedPasses -ge 2) { $exitCode=0; break }
            Log 'No residue detected; checking again after the grace interval.'
        } else {
            $verifiedPasses=0
            foreach ($failure in ($lastFailures | Select-Object -Unique)) { Log ('Pending: '+$failure) }
        }
        Start-Sleep -Seconds 2
    }
    if ($exitCode -eq 0) { Log 'SUCCESS: targeted services, startup values and application directories are absent in two consecutive checks.' }
    else {
        Log 'INCOMPLETE: cleanup could not finish after 30 passes. No success is claimed.'
        Log 'Close the reported blockers or resolve the reported permission/reparse errors, then run this CMD again. Windows critical processes are never force-terminated.'
    }
    Log "Report saved: $logPath"
} catch {
    Log ('FAILED: '+$_.Exception.GetBaseException().Message)
    $exitCode=2
} finally {
    if ($null -ne $writer) { $writer.Dispose() }
}
if ($Elevated -and $exitCode -ne 0) {
    # Keep early preflight errors visible even when no report file could be opened.
    [void](Read-Host 'Cleanup incomplete. Press Enter to close this window')
}
exit $exitCode
