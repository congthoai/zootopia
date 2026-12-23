@echo off
cd /d "%~dp0"
echo Dang khoi dong Zootopia Sub Trainer tai http://127.0.0.1:8765/player.html ...
start "" "http://127.0.0.1:8765/player.html"
python -m http.server 8765 --bind 127.0.0.1
