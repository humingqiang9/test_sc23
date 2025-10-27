#!/usr/bin/env python3
"""
生成一个随机命名的PowerShell脚本文件，用于获取当前用户信息
"""
import random
import string
import os

def generate_powershell_script():
    # 生成随机文件名
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=12))
    random_filename = f'/workspace/{random_name}.ps1'

    # PowerShell脚本内容
    script_content = '''# PowerShell脚本：获取当前用户信息
# 获取当前用户信息并显示

Write-Host "当前用户信息：" -ForegroundColor Green
$currentUser = [System.Security.Principal.WindowsIdentity]::GetCurrent()
$currentUserPrincipal = New-Object System.Security.Principal.WindowsPrincipal($currentUser)

Write-Host "用户名: $($currentUser.Name)"
Write-Host "用户类型: $($currentUser.User)"
Write-Host "是否为管理员: $($currentUserPrincipal.IsInRole([System.Security.Principal.WindowsBuiltInRole]::Administrator))"

# 获取环境变量中的用户相关信息
Write-Host "`n环境变量中的用户信息：" -ForegroundColor Green
Write-Host "USERNAME: $env:USERNAME"
Write-Host "USERDOMAIN: $env:USERDOMAIN"
Write-Host "COMPUTERNAME: $env:COMPUTERNAME"

# 获取当前进程信息
Write-Host "`n当前进程信息：" -ForegroundColor Green
$currentProcess = Get-Process -Id $PID
Write-Host "当前PowerShell进程ID: $($currentProcess.Id)"
Write-Host "启动时间: $($currentProcess.StartTime)"
'''

    # 写入文件
    with open(random_filename, 'w', encoding='utf-8') as f:
        f.write(script_content)

    print(f'PowerShell脚本已成功保存到: {os.path.basename(random_filename)}')
    return random_filename

if __name__ == "__main__":
    generate_powershell_script()