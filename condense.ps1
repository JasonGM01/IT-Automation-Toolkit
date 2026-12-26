param
(
	[string]$Desktop = [Environment]::GetFolderPath("Desktop")
)

$userpath = read-host "Enter target folder"
$path = join-path $Desktop $userpath
$userchoice = 'y'

while($userchoice -eq 'y'){
	$fileext = read-host "enter file type to move (docx, etc)"
	try{ 
		if(-not (Test-Path $path -PathType Container)){
			New-Item -ItemType Directory -Path $path -ErrorAction Stop | Out-Null
		}
		Get-ChildItem -Path $Desktop |
		Where-Object {	(-not $PSIsContainer) -and 
				($_.Extension -eq ".$fileext")
		} |
		ForEach-Object{
			$File=$_ 
			$BaseName=$File.BaseName 
			$Extension=$File.Extension 
			$Counter=1 
			$Destination = Join-Path $path $File.Name
			while(Test-Path $Destination){
					$NewName = $BaseName + " (" + $Counter + ")" + $Extension 
					$Counter++ 
					$Destination = Join-Path $path $NewName
			}
			try{
				Move-Item -LiteralPath $File.FullName -Destination $Destination -ErrorAction Stop
				write-host "Move successful"
				}
			catch{Write-Error "Failed to move $File.Name: $_."}
		}	
	}catch{Write-Error "Unexpected error occured: $_."}
	$userchoice = read-host "move another file type? (y/n)"
	while(-not ($userchoice -eq 'y' -or $userchoice -eq "n")) {
		$userchoice = read-host "Invalid entry. Enter y or n"
	}	
}
write-host "exited"