#!/usr/bin/env bash
# UTF-8 safe Windows clipboard (clip.exe decodes stdin as the OEM codepage and mangles symbols)
exec powershell.exe -NoProfile -NonInteractive -c '[Console]::InputEncoding=[Text.Encoding]::UTF8; Set-Clipboard -Value ([Console]::In.ReadToEnd())'
