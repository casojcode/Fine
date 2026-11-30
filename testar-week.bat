@echo off
title Fine Week (teste local)
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0ferramentas\servidor.ps1" -Pasta week -Porta 8082
