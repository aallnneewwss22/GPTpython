$ErrorActionPreference = "Stop"

$installer = Join-Path $PSScriptRoot "..\..\Output\GPTpython-installer.exe"
$installDir = Join-Path $env:RUNNER_TEMP "GPTpython-installer-smoke-test"
$executable = Join-Path $installDir "GPTpython.exe"
$uninstaller = Join-Path $installDir "unins000.exe"
$appProcess = $null

if (!(Test-Path $installer)) {
    throw "Installer not found: $installer"
}

if (Test-Path $installDir) {
    Remove-Item -LiteralPath $installDir -Recurse -Force
}

try {
    Write-Host "Installing GPTpython into $installDir"
    $installArgs = @(
        "/VERYSILENT",
        "/SUPPRESSMSGBOXES",
        "/NORESTART",
        "/SP-",
        "/DIR=$installDir"
    )
    $installProcess = Start-Process -FilePath $installer -ArgumentList $installArgs -Wait -PassThru
    if ($installProcess.ExitCode -ne 0) {
        throw "Installer exited with code $($installProcess.ExitCode)."
    }

    if (!(Test-Path $executable)) {
        throw "Installed executable not found: $executable"
    }
    if (!(Test-Path $uninstaller)) {
        throw "Inno Setup uninstaller not found: $uninstaller"
    }

    Write-Host "Starting the installed application"
    $appProcess = Start-Process -FilePath $executable -PassThru
    Start-Sleep -Seconds 8
    $appProcess.Refresh()

    if ($appProcess.HasExited) {
        throw "GPTpython exited during startup with code $($appProcess.ExitCode)."
    }

    Write-Host "Application remained running after startup."
}
finally {
    if ($null -ne $appProcess) {
        $appProcess.Refresh()
        if (!$appProcess.HasExited) {
            Stop-Process -Id $appProcess.Id -Force
            Wait-Process -Id $appProcess.Id -ErrorAction SilentlyContinue
        }
    }

    if (Test-Path $uninstaller) {
        Write-Host "Uninstalling GPTpython"
        $uninstallProcess = Start-Process -FilePath $uninstaller -ArgumentList @(
            "/VERYSILENT",
            "/SUPPRESSMSGBOXES",
            "/NORESTART"
        ) -Wait -PassThru
        if ($uninstallProcess.ExitCode -ne 0) {
            throw "Uninstaller exited with code $($uninstallProcess.ExitCode)."
        }

        if (Test-Path $executable) {
            throw "GPTpython.exe still exists after uninstall."
        }
        if (Test-Path $uninstaller) {
            throw "The Inno Setup uninstaller still exists after uninstall."
        }
    }

    if (Test-Path $installDir) {
        Remove-Item -LiteralPath $installDir -Recurse -Force
    }
}

Write-Host "Installer smoke test passed: install, launch, and uninstall."
