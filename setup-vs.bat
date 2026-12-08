@echo off
rem ------------------------------------------------------------------------
rem setup-vs.bat - the Windows counterpart of setup-xcode.sh (VST3 only;
rem the Audio Unit is Mac-only).
rem
rem Configures a Visual Studio solution in build\ - the first run clones the
rem VST3 SDK into external\ (a few minutes). Then either open
rem build\R2Synth.sln, or build from this prompt:
rem
rem     cmake --build build --config Release
rem     ctest --test-dir build -C Release --output-on-failure
rem
rem The plug-in comes out at build\VST3\Release\R2Synth.vst3 (a folder).
rem Copy the whole folder to C:\Program Files\Common Files\VST3 to use it.
rem
rem No -G: CMake picks the newest Visual Studio installed, so this works
rem with 2022 and later alike. --no-open configures without opening it.
rem ------------------------------------------------------------------------
cd /d "%~dp0"
cmake -S . -B build -A x64
if errorlevel 1 exit /b 1
if /i "%~1"=="--no-open" exit /b 0
if exist build\R2Synth.slnx (start "" build\R2Synth.slnx) else if exist build\R2Synth.sln start "" build\R2Synth.sln
