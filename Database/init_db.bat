@echo off
echo ==========================================================
echo        Initializing MySQL DPIA Benchmark Database         
echo ==========================================================
python "%~dp0seed_data.py"
pause
