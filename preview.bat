@echo off
chcp 65001 >nul
cd /d "%~dp0"
echo OVERRIDE ローカルプレビューを起動しています...
node preview.mjs
if errorlevel 1 (
  echo.
  echo 起動に失敗しました。Node.js がインストールされているか確認してください。
  pause
)
