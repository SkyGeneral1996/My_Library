#requires -Version 5.1
<#
.SYNOPSIS
Sends one IPv4 Wake-on-LAN Magic Packet. Does not verify power-on.
.EXAMPLE
.\Send-WakeOnLan.ps1 -MacAddress '02-00-00-00-00-01' -BroadcastAddress '192.168.50.255' -WhatIf
#>
[CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'Medium')]
param(
    [Parameter(Mandatory = $true)]
    [ValidatePattern('^(?:[0-9A-Fa-f]{12}|(?:[0-9A-Fa-f]{2}-){5}[0-9A-Fa-f]{2}|(?:[0-9A-Fa-f]{2}:){5}[0-9A-Fa-f]{2})$')]
    [string]$MacAddress,

    [Parameter(Mandatory = $true)]
    [System.Net.IPAddress]$BroadcastAddress,

    [ValidateRange(1, 65535)]
    [int]$Port = 9
)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

if ($BroadcastAddress.AddressFamily -ne [System.Net.Sockets.AddressFamily]::InterNetwork) {
    throw 'Only IPv4 broadcast destinations are supported.'
}
$destinationBytes = $BroadcastAddress.GetAddressBytes()
if ($destinationBytes[0] -eq 0 -or $destinationBytes[0] -eq 127 -or
    ($destinationBytes[0] -ge 224 -and $destinationBytes[0] -le 239)) {
    throw 'Specify a valid IPv4 broadcast destination for the classroom subnet.'
}

$macHex = $MacAddress -replace '[:-]', ''
[byte[]]$macBytes = for ($offset = 0; $offset -lt 12; $offset += 2) {
    [Convert]::ToByte($macHex.Substring($offset, 2), 16)
}
if (($macBytes[0] -band 1) -ne 0 -or @($macBytes | Where-Object { $_ -ne 0 }).Count -eq 0) {
    throw 'Specify an individual, nonzero Ethernet MAC address.'
}

[byte[]]$packet = New-Object byte[] 102
for ($index = 0; $index -lt 6; $index++) { $packet[$index] = 255 }
for ($repeat = 0; $repeat -lt 16; $repeat++) {
    [Array]::Copy($macBytes, 0, $packet, 6 + 6 * $repeat, 6)
}

if ($PSCmdlet.ShouldProcess("$MacAddress via ${BroadcastAddress}:$Port", 'Send Wake-on-LAN packet')) {
    $udp = New-Object System.Net.Sockets.UdpClient
    try {
        $udp.EnableBroadcast = $true
        $endpoint = New-Object System.Net.IPEndPoint($BroadcastAddress, $Port)
        $sentBytes = $udp.Send($packet, $packet.Length, $endpoint)
        [pscustomobject]@{
            MacAddress = $MacAddress
            Destination = $endpoint.ToString()
            BytesSent = $sentBytes
            Result = 'Sent; power-on is not verified'
        }
    }
    finally { $udp.Dispose() }
}
