az deployment group create \
  --resource-group my-resource-group \
  --name app-registrations \
  --template-file main.bicep \
  --parameters main.bicepparam