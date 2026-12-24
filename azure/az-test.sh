az deployment tenant validate \
  --location uksouth \
  --name entra-app-registrations \
  --template-file main.bicep \
  --parameters main.bicepparam


az deployment tenant create \
  --location uksouth \
  --name entra-app-registrations \
  --template-file main.bicep \
  --parameters main.bicepparam

az deployment tenant show \
  --name entra-app-registrations \
  --query properties.outputs.createdApplications.value \
  --output json