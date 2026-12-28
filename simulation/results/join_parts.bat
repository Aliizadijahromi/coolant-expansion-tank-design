@echo off
cd /d "%~dp0"
copy /b fea_results_Pressure_proof.zip.part1+fea_results_Pressure_proof.zip.part2 fea_results_Pressure_proof.zip
if errorlevel 1 (echo Joining failed. Check that both parts are in this folder.) else (echo Done. Now unzip fea_results_Pressure_proof.zip)
pause
