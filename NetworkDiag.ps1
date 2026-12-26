$report = @()
$report += "================="
$report += "NETWORK DIAGNOSIS"
$report += "================="	

$target = Read-Host "Enter IP address or domain"

if($target.trim() -eq "") {$target = "1.1.1.1"}

$report += "Domain/IP: $target"

$port = 0
while($port -le 0 -or $port -gt 65535){
	$inputport = Read-Host "Enter port"
	try {
		$port = [int]$inputport
	} catch {
		write-host "Invalid entry"
		continue
	}
	if ($port -le 0 -or $port -gt 65535) {
		write-host "Enter value greater than 0 and less than 65535"
	}
}

try {
	$result = Test-Connection -ComputerName $target -Count 1 -Quiet -ErrorAction Stop
} catch {
	$result = $false
}

$report += "Port: $port"

$timeoutchoice = ""
while($timeoutchoice -ne "y" -and $timeoutchoice -ne "n"){
	$timeoutchoice = read-host "Timeout? (Y/N)"
}

if($timeoutchoice -eq "Y" -or $timeoutchoice -eq "y"){
	$timeouts = 0
	while($timeouts -le 0 -or $timeouts -gt 60){
		$inputtimeout = read-host "Enter timeout value between 1 and 60"
		try {
			$timeouts = [int]$inputtimeout
		} catch {
			write-host "Invalid entry"
			continue
		}

		if($timeouts -le 0 -or $timeouts -gt 60) {
			write-host "Enter value between 1 and 60"
		}
	}
} else {
	$timeouts = 5
}

$timeoutms = $timeouts * 1000

$report += "Timeout: $timeoutms ms"

if($result){$report += "ICMP Connectivity: PASS"}
else{$report += "ICMP Connectivity: FAIL"}

$parsedip = $null
$isip = [System.Net.IPAddress]::TryParse($target, [ref]$parsedip)

if($isip -eq $false) {
	try{
		$addresses = [System.Net.Dns]::GetHostAddresses($target)
		$report += "DNS: PASS"
		$addresses | 
		ForEach-Object {
			$report += "Resolved IP: $_"
		}
	} catch {
	$report += "DNS: FAIL"
	}
} else {
	$report += "DNS: SKIPPED (IP supplied)"
	$report += "Target IP; $target"
}


$client = New-Object System.Net.Sockets.TcpClient
try {
	$connection = $client.BeginConnect($target, $port, $null, $null)
	$completed = $connection.AsyncWaitHandle.WaitOne($timeoutms)
	if(-not $completed) {
		$report += "TCP Connection: TIMEOUT"
	}
	else {
		$client.EndConnect($connection)
		$report += "TCP Connection: PASS"
	}
} catch {
	$report += "TCP Connection: FAIL"
	$report += "Error: $($_.Exception.Message)"
} finally {
	try {
		if($null -ne $connection) {
			$connection.AsyncWaitHandle.Close()
		}
	} finally {
		$client.close()
	}
}
clear-host
$report | ForEach-Object {write-host $_}

$savechoice = ""
while($savechoice -ne "y" -and $savechoice -ne "n"){
	$savechoice = read-host "Save report? (Y/N)"
}
if($savechoice -eq "y"){
	$defaultpath = join-path (Get-Location).Path "logs"
	$savepath = read-host "Enter folder path (Enter for default)"
	if($savepath.trim() -eq "") {
		$savepath = $defaultpath
	}

	$timestamp = Get-Date -Format "yyyy-MM-dd_HH-mm-ss"

	$filename = "NetworkReport_$timestamp.txt"

	$filepath = join-path $savepath $filename

	$index = 1

	while(test-path -LiteralPath $filepath) {
		$filename = "NetworkReport_$($timestamp)_$index.txt"
		$filepath = join-path $savepath $filename
		$index++
	}

	try{
		if(-not (test-path $savepath)) {
			new-item -ItemType Directory -Path $savepath -ErrorAction Stop | out-null
			}
		$report | set-content -Path $filepath -ErrorAction Stop
		clear-host
		write-host "Save success"
		write-host "Check $savepath"
	} catch {
		write-host "Save failed: $($_.Exception.Message)"
	}
} else {
	clear-host
	write-host "Report not saved"
}