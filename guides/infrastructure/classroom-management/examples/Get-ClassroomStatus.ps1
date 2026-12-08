#requires -Version 5.1
<#
.SYNOPSIS
Reads a CSV and probes a configured TCP service for selected student PCs.
No authentication or power commands are performed.
#>
[CmdletBinding()]
param(
    [Parameter(Mandatory = $true)]
    [ValidateScript({ Test-Path -LiteralPath $_ -PathType Leaf })]
    [string]$InventoryPath,

    [Parameter(Mandatory = $true)]
    [ValidateNotNullOrEmpty()]
    [string]$Room,

    [ValidateRange(1, 65535)]
    [int]$Port = 11100,

    [ValidateRange(100, 10000)]
    [int]$TimeoutMs = 1000
)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'
$rows = @(Import-Csv -LiteralPath $InventoryPath -Encoding UTF8)
if ($rows.Count -eq 0) { throw 'The inventory is empty.' }
foreach ($column in @('Room', 'ComputerName', 'Role')) {
    if ($column -notin $rows[0].PSObject.Properties.Name) {
        throw "Missing inventory column: $column"
    }
}
$targets = @($rows | Where-Object { $_.Room -eq $Room -and $_.Role -eq 'Student' })
if ($targets.Count -eq 0) { throw 'No student targets match the selected room.' }
if ($targets.Count -gt 100) { throw 'More than 100 targets: split the inventory into classroom groups.' }
foreach ($row in $targets) {
    if ([string]::IsNullOrWhiteSpace($row.ComputerName) -or
        $row.ComputerName -notmatch '^[A-Za-z0-9][A-Za-z0-9.-]{0,252}$') {
        throw "Invalid ComputerName in inventory: $($row.ComputerName)"
    }
}

foreach ($row in $targets) {
    $client = New-Object System.Net.Sockets.TcpClient
    $timer = [System.Diagnostics.Stopwatch]::StartNew()
    $result = 'Unavailable'
    $detail = ''
    try {
        $connectionTask = $client.ConnectAsync([string]$row.ComputerName, $Port)
        if ($connectionTask.Wait($TimeoutMs) -and $client.Connected) {
            $result = 'TcpReachable'
            $detail = 'TCP accepted; login, agent identity and lesson readiness are not verified'
        }
        else { $detail = 'Timed out; this does not prove that the PC is powered off' }
    }
    catch { $detail = $_.Exception.GetBaseException().Message }
    finally {
        $timer.Stop()
        $client.Dispose()
    }
    [pscustomobject]@{
        Room = $row.Room
        ComputerName = $row.ComputerName
        Port = $Port
        Status = $result
        DurationMs = $timer.ElapsedMilliseconds
        Detail = $detail
    }
}
