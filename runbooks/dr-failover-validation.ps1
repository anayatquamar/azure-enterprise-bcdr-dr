param([string]$ResourceGroupName, [string]$VaultName)
az backup vault show --resource-group $ResourceGroupName --name $VaultName --query "{Name:name, Location:location, Redundancy:properties.redundancySettings.standardTierStorageRedundancy}" -o table
