targetScope = 'tenant'

import { ApplicationConfig } from './types.bicep'

@description('Applications to create or update.')
param applications ApplicationConfig[]

module appRegistrations './modules/application.bicep' = [
  for app in applications: {
    name: 'app-${uniqueString(app.name)}'
    params: {
      application: app
    }
  }
]

output createdApplications array = [
  for (app, i) in applications: {
    name: app.name
    applicationId: appRegistrations[i].outputs.applicationId
    applicationObjectId: appRegistrations[i].outputs.applicationObjectId
    servicePrincipalObjectId: appRegistrations[i].outputs.servicePrincipalObjectId
    identifierUri: appRegistrations[i].outputs.identifierUri
  }
]
