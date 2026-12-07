param(
 [Parameter(Mandatory=$true)]
 [string]$Name
)




$Users =Import-Csv -Path $Name
$SecurePassword = ConvertTo-SecureString "P@$$w0rd" -AsPlainText -Force
  


foreach ($item in $Users) {
 $Parts = $item.name.Split(" ")
 $FirstName = $Parts[0]
 $LastName = $Parts[1]
 $FirstInitial = $FirstName.Substring(0,1)
 $AccountName = "$FirstInitial$LastName"
 New-ADUser -Name $item.name -SamAccountName $AccountName -UserPrincipalName "$($AccountName)@peytonlab.local" -DisplayName $item.name -Department $item.Department -AccountPassword $SecurePassword -ChangePasswordAtLogon $true -Enabled $true -Path "OU=Company Users,DC=peytonlab,DC=local" 


 Add-ADGroupMember -Identity $item.Department -Members $AccountName


}
