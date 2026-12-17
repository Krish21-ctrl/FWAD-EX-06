@echo off
cd /d "%~dp0"
call code . || (echo Open VS Code and use File - Open Folder. & pause)
