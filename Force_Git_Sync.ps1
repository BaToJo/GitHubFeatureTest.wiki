function Call-CommandWithRetries {
  [CmdletBinding()]
  param(
    [Parameter(Mandatory = $True)]
    [string]$Command,
    [Array]$Arguments,
    [bool]$TrustExitCode = $True,
    [int]$RetrySleepSeconds = 0,
    [int]$MaxAttempts = 256,
    [bool]$PrintCommand = $True
  )

  Process {
    $attempt = 0
    while ($true) {
      Write-Host $(if ($PrintCommand) { "Executing: $Command $Arguments" } else { 'Executing command...' })
      & $Command $Arguments 2>&1 | Tee-Object -Variable output | Write-Host

      $stderr = $output | Where-Object { $_ -is [System.Management.Automation.ErrorRecord] }
      if ( ($LASTEXITCODE -eq 0) -and ($TrustExitCode -or !($stderr)) ) {
        Write-Host 'Command executed successfully'
        return $output
      }

      Write-Host "Command failed with exit code ($LASTEXITCODE) and stderr: $stderr" -ForegroundColor Yellow
      if ($attempt -eq $MaxAttempts) {
        $ex = New-Object System.Management.Automation.CmdletInvocationException 'All retry attempts exhausted'
        $category = [System.Management.Automation.ErrorCategory]::LimitsExceeded
        $errRecord = New-Object System.Management.Automation.ErrorRecord $ex, 'CommandFailed', $category, $Command
        $psCmdlet.WriteError($errRecord)
        return $output
      }

      $attempt++;
      Write-Host "Retrying test execution [#$attempt/$MaxAttempts] in $RetrySleepSeconds seconds..."
      Start-Sleep -s $RetrySleepSeconds
    }
  }
}

$scriptpath = $MyInvocation.MyCommand.Path
$dir = Split-Path $scriptpath
Set-Location $dir
Call-CommandWithRetries git fetch
Call-CommandWithRetries git pull
Call-CommandWithRetries git push
