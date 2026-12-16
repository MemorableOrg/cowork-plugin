@echo off
rem Windows twin of bin/memorable. Windows cannot run the #!/bin/sh wrapper without `sh` on PATH,
rem so ${CLAUDE_PLUGIN_ROOT}/bin/memorable resolves here through PATHEXT. Same order:
rem $MEMORABLE_BIN, then PATH, then npx; exits 0 with no output when none resolve.
if defined MEMORABLE_BIN if exist "%MEMORABLE_BIN%" (
  call "%MEMORABLE_BIN%" %*
  exit /b
)
for /f "delims=" %%c in ('where memorable.cmd 2^>nul') do (
  call "%%c" %*
  exit /b
)
where npx >nul 2>&1 && (
  call npx -y memorable-cli@latest %*
  exit /b
)
exit /b 0
