az bicep version

az bicep restore \
  --file main.bicep

az bicep build \
  --file main.bicep

az bicep build-params \
  --file main.bicepparam