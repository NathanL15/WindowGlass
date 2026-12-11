@echo off
cd /d "%~dp0"
rem Native ARM64 build: the Framework csc only makes AnyCPU, which Windows on ARM runs under x64 emulation.
rem The .NET SDK's Roslyn csc targets arm64 against the same Framework reference assemblies.
set FW=%SystemRoot%\Microsoft.NET\Framework64\v4.0.30319
for /f "delims=" %%d in ('dir /b /ad /o-n "%ProgramFiles%\dotnet\sdk"') do if not defined SDK set SDK=%%d
dotnet "%ProgramFiles%\dotnet\sdk\%SDK%\Roslyn\bincore\csc.dll" -nologo -noconfig -nostdlib -platform:arm64 -optimize -unsafe -target:winexe -out:WindowGlass.exe -win32manifest:WindowGlass.manifest -win32icon:WindowGlass.ico -lib:"%FW%" -r:"%FW%\mscorlib.dll" -r:System.dll -r:System.Core.dll -r:System.Windows.Forms.dll -r:System.Drawing.dll -r:Microsoft.VisualBasic.dll -r:"%FW%\WPF\UIAutomationClient.dll" -r:"%FW%\WPF\UIAutomationTypes.dll" -r:"%FW%\WPF\WindowsBase.dll" -r:"C:\Program Files (x86)\Windows Kits\10\UnionMetadata\10.0.26100.0\Windows.winmd" -r:"%FW%\System.Runtime.WindowsRuntime.dll" -r:"%FW%\System.Runtime.InteropServices.WindowsRuntime.dll" -r:"%FW%\System.Runtime.dll" WindowGlass.cs
