@echo off
chcp 65001 > nul

xcopy "source\html" "bin\html" /E /I /Y /Q
start "" "bin\CubeD Editor.exe" --debugMode
