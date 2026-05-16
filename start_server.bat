@echo off
setlocal
cd /d "%~dp0"

if "%DEEPSEEK_MODEL%"=="" set "DEEPSEEK_MODEL=deepseek-v4-flash"

if "%DEEPSEEK_API_KEY%"=="" echo DEEPSEEK_API_KEY is not set; LLM advisor will be skipped.

python -m uvicorn agent_poker_helper.server:app --host 127.0.0.1 --port 8765
